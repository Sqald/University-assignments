import getPref
import requests
import json

def getWeather(zip):
    response = requests.get("http://play.cabocha.net/pref.json")
    jsonData = response.json()

    out = getPref.getPrefs(zip)

    if (out == "error"):
        print("郵便番号が見つかりませんでした")
    else:
        id = jsonData[getPref.getPrefs(zip)]['id']
        url = "https://weather.tsukumijima.net/api/forecast/city/" + id
        response = requests.get(url)
        jsonData = response.json()
        if "雨" in jsonData['forecasts'][0]['telop']:
            anb = "なので傘あったほうがいいかもぉ〜〜"
        else:
            anb = "だから傘なくてもいいかもぉ〜〜"
        
        strings = jsonData['forecasts'][0]['date'] + " " + jsonData['title'] + "は" + jsonData['forecasts'][0]['telop'] + anb
        return strings
    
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
    </style>
</head>
<body>

    <div class="omikuji-container">
        <h1>今日の運勢</h1>
        <div id="result-display">？</div>
        <p id="result-message">ボタンを押してね</p>
        <button id="draw-button">おみくじを引く</button>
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