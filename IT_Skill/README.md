# ITスキル

インフラ技術（サーバーやクラウドの仕組み）を実践的に学ぶ授業です。  
IT1ではコンテナ技術、IT4ではクラウドサービスを使った環境構築に取り組みました。

---

## IT1：Docker によるコンテナ演習（[IT1/](./IT1/)）

Docker（ドッカー）は、アプリを「コンテナ」という小さな箱に入れて動かす技術です。  
複数のアプリを組み合わせたシステムを手軽に構築・起動できるのが特徴です。

**制作・演習したもの**

| フォルダ / ファイル | 内容 |
|---|---|
| `flask/` | PythonのWebフレームワーク「Flask」をコンテナで動かす |
| `flask-nginx/` | FlaskアプリをNginx（Webサーバー）と組み合わせて動かす |
| `nginx-flask-node/` | Flask・Node.js・Nginxを連携させた構成 |
| `Nginx/` / `nginx-full/` | Nginxの設定演習 |
| `composetest/` | Docker Composeの基礎演習 |
| `HeyWeath/` | 天気情報を返すアプリ |
| `Omikuzi/` / `shobomikuzi/` | おみくじアプリ |
| `rps/` | じゃんけんアプリ |
| `alpine-figlet/` | 軽量Linux（Alpine）上でFigletを動かす演習 |
| `final-prod/` | 最終課題の成果物 |
| `Test/` | 動作確認用の実験環境 |

---

## IT4：AWS クラウド演習（[IT4/](./IT4/)）

AWS（Amazon Web Services）というクラウドサービスを使い、実際のWebサービスで使われるようなインフラ環境を構築しました。

**主な演習内容**

| ファイル | 内容 |
|---|---|
| `template4-itskill.yaml` | AWSの環境をコードで定義するCloudFormationテンプレート |
| `itskill4-5day-template.yaml` | 5日間の演習で使ったCloudFormationテンプレート |
| `Rails4-itskill.yaml` | RailsアプリをAWSにデプロイするための定義ファイル |
| `RDB-itskill-4.yaml` | Amazon RDS（クラウドデータベース）の設定ファイル |
| `SamplePage.php` | Amazon RDS に接続して動作するPHPサンプルページ |
| `CreateThumbnail/` | サムネイル画像を自動生成する機能の演習 |

**学んだこと**
- インフラをコードで管理する「IaC（Infrastructure as Code）」の考え方
- クラウド上でWebアプリとデータベースを連携させる方法
- AWS の主要サービス（EC2・RDS・S3 など）の使い方

---

## 使用技術

| 技術 | 説明 |
|---|---|
| Docker / Docker Compose | コンテナ型の仮想化技術 |
| Nginx | 高性能なWebサーバー |
| Flask（Python） | PythonのシンプルなWebフレームワーク |
| AWS CloudFormation | AWSリソースをコードで管理するサービス |
| Amazon RDS | AWSのマネージドデータベースサービス |
| PHP | Webページのサーバーサイドスクリプト |
