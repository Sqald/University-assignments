import pymysql
from flask import Flask, render_template, request, redirect, url_for, session, g, flash

app = Flask(__name__)

# セッション情報（ログイン状態など）を暗号化するための秘密鍵
app.secret_key = 'your_secret_key' # 必ず複雑な文字列に変更してください

# --- データベース接続設定 ---
DB_CONFIG = {
    'host': 'mysql',
    'user': 'root', # ご自身のMySQLユーザー名に変更してください
    'password': 'secret', # ご自身のMySQLパスワードに変更してください
    'database': 'flask_blog_db',
    'cursorclass': pymysql.cursors.DictCursor, # 結果を辞書形式で受け取る
    'charset': 'utf8mb4'
}

# --- データベース接続と切断のヘルパー関数 ---
def get_db():
    """リクエスト内でDB接続を確立し、gオブジェクトに格納する"""
    if 'db' not in g:
        g.db = pymysql.connect(**DB_CONFIG)
    return g.db

@app.teardown_appcontext
def close_db(e=None):
    """リクエストの終了時にDB接続を閉じる"""
    db = g.pop('db', None)
    if db is not None:
        db.close()

# --- 各ページのルーティング ---

@app.route('/')
def index():
    """トップページ: 投稿を最新10件表示"""
    db = get_db()
    with db.cursor() as cursor:
        # idの降順（新しい順）で10件取得
        cursor.execute("SELECT id, title, userid FROM posts ORDER BY id DESC LIMIT 10")
        posts = cursor.fetchall()
    return render_template('index.html', posts=posts)

@app.route('/post/<int:post_id>')
def post(post_id):
    """投稿詳細ページ"""
    db = get_db()
    with db.cursor() as cursor:
        cursor.execute("SELECT title, content, userid FROM posts WHERE id = %s", (post_id,))
        post = cursor.fetchone()
    
    if post is None:
        return "投稿が見つかりません", 404
        
    return render_template('post.html', post=post)

@app.route('/register', methods=['GET', 'POST'])
def register():
    """ユーザー登録"""
    if request.method == 'POST':
        userid = request.form['userid']
        password = request.form['password']
        
        db = get_db()
        with db.cursor() as cursor:
            # ユーザーIDが既に存在するかチェック
            cursor.execute("SELECT * FROM users WHERE userid = %s", (userid,))
            user = cursor.fetchone()
            if user:
                flash('このユーザーIDは既に使用されています。')
                return redirect(url_for('register'))
            
            # ユーザーを登録
            cursor.execute("INSERT INTO users (userid, password) VALUES (%s, %s)", (userid, password))
        db.commit()
        
        flash('ユーザー登録が完了しました。ログインしてください。')
        return redirect(url_for('login'))
        
    return render_template('register.html')

@app.route('/login', methods=['GET', 'POST'])
def login():
    """ログイン"""
    if request.method == 'POST':
        userid = request.form['userid']
        password = request.form['password']
        
        db = get_db()
        with db.cursor() as cursor:
            # ユーザーIDとパスワードでユーザーを検索
            cursor.execute("SELECT * FROM users WHERE userid = %s AND password = %s", (userid, password))
            user = cursor.fetchone()
        
        if user:
            session['userid'] = user['userid']
            flash('ログインしました。')
            return redirect(url_for('index'))
        else:
            flash('ユーザーIDまたはパスワードが正しくありません。')
            
    return render_template('login.html')

@app.route('/logout')
def logout():
    """ログアウト"""
    session.pop('userid', None)
    flash('ログアウトしました。')
    return redirect(url_for('index'))

@app.route('/new', methods=['GET', 'POST'])
def new_post():
    """新規投稿"""
    if 'userid' not in session:
        return redirect(url_for('login'))

    if request.method == 'POST':
        title = request.form['title']
        content = request.form['content']
        userid = session['userid']

        if not title or not content:
            flash('タイトルと本文の両方を入力してください。')
            return redirect(url_for('new_post'))
        
        db = get_db()
        with db.cursor() as cursor:
            cursor.execute("INSERT INTO posts (userid, title, content) VALUES (%s, %s, %s)",
                           (userid, title, content))
        db.commit()
        
        flash('投稿が完了しました。')
        return redirect(url_for('index'))

    return render_template('new_post.html')

@app.route('/omikuzi')
def omikuzi():
    out = """<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>おみくじ</title>
    <style>
        body {
            font-family: 'Hiragino Mincho ProN', 'MS PMincho', serif;
            text-align: center;
            background-color: #f3f3f3;
            color: #333;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .omikuji-container {
            background-color: #fff;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
            border: 2px solid #ccc;
            width: 320px;
        }

        h1 {
            font-size: 2.5em;
            color: #d32f2f;
            margin-bottom: 20px;
            font-weight: bold;
        }
        
        #result-display {
            font-size: 3em;
            font-weight: bold;
            height: 80px;
            line-height: 80px;
            margin: 20px 0;
            color: #d32f2f;
            transition: transform 0.3s ease-in-out;
        }
        
        #result-message {
            font-size: 1em;
            height: 60px;
            line-height: 1.5;
            color: #555;
        }

        #draw-button {
            background-color: #d32f2f;
            color: white;
            border: none;
            padding: 15px 40px;
            font-size: 1.2em;
            border-radius: 50px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
            margin-top: 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }

        #draw-button:hover {
            background-color: #b71c1c;
            transform: translateY(-2px);
        }
        
        #draw-button:active {
            transform: translateY(1px);
        }
        
        .shaking {
            animation: shake 0.82s cubic-bezier(.36,.07,.19,.97) both;
            transform: translate3d(0, 0, 0);
        }

        @keyframes shake {
            10%, 90% {
                transform: translate3d(-1px, 0, 0);
            }
            
            20%, 80% {
                transform: translate3d(2px, 0, 0);
            }

            30%, 50%, 70% {
                transform: translate3d(-4px, 0, 0);
            }

            40%, 60% {
                transform: translate3d(4px, 0, 0);
            }
        }

        a {
            text-decoration: none;
        }

        #return_top {
            background-color: #d32f2f;
            color: white;
            border: none;
            padding: 15px 40px;
            font-size: 1.2em;
            border-radius: 50px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.2s;
            margin-top: 20px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
        }
    </style>
</head>
<body>

    <div class="omikuji-container">
        <h1>今日の運勢</h1>
        <div id="result-display">？</div>
        <p id="result-message">ボタンを押してね</p>
        <button id="draw-button">おみくじを引く</button>
        <a href="/"><div id="return_top">トップへ</div></a>
    </div>
    

    <script>
        const drawButton = document.getElementById('draw-button');
        const resultDisplay = document.getElementById('result-display');
        const resultMessage = document.getElementById('result-message');
        const omikujiContainer = document.querySelector('.omikuji-container');

        drawButton.addEventListener('click', () => {
            // ボタンを無効化
            drawButton.disabled = true;
            omikujiContainer.classList.add('shaking');

            // 結果をリセット
            resultDisplay.textContent = '？';
            resultMessage.textContent = '運勢を占っています...';

            // アニメーションが終わるのを待つ
            setTimeout(() => {
                const fortunes = [
                    { result: '大吉', message: '最高の1日になるでしょう！何事も上手くいきます。' },
                    { result: '中吉', message: 'なかなか良い日です。努力が実を結びそう。' },
                    { result: '小吉', message: '少し良いことがあるかも。謙虚な姿勢を忘れずに。' },
                    { result: '吉',   message: '平穏な1日。周りの人に感謝しましょう。' },
                    { result: '末吉', message: '油断は禁物。慎重に行動すれば問題なし。' },
                    { result: '凶',   message: '少し注意が必要な日。落ち着いて行動を。' },
                    { result: '大凶', message: '今日は控えめに。明日に期待しましょう。' }
                ];

                const randomIndex = Math.floor(Math.random() * fortunes.length);
                const chosenFortune = fortunes[randomIndex];

                resultDisplay.textContent = chosenFortune.result;
                resultMessage.textContent = chosenFortune.message;
                
                // 色の変更
                if (['大吉', '中吉'].includes(chosenFortune.result)) {
                    resultDisplay.style.color = '#ff4081';
                } else if (['凶', '大凶'].includes(chosenFortune.result)) {
                    resultDisplay.style.color = '#444';
                } else {
                    resultDisplay.style.color = '#d32f2f';
                }

                omikujiContainer.classList.remove('shaking');
                // ボタンを再度有効化
                drawButton.disabled = false;
            }, 1000); // 1秒待つ
        });
    </script>

</body>
</html>
"""
    return out

if __name__ == '__main__':
    app.run(debug=True)