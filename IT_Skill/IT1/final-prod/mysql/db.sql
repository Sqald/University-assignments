-- データベースを作成 (存在しない場合のみ)
CREATE DATABASE IF NOT EXISTS flask_blog_db CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

-- 作成したデータベースを選択
USE flask_blog_db;

-- ユーザー情報を保存するテーブル
CREATE TABLE IF NOT EXISTS users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  userid VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL
);

-- 投稿内容を保存するテーブル
CREATE TABLE IF NOT EXISTS posts (
  id INT PRIMARY KEY AUTO_INCREMENT,
  userid VARCHAR(100) NOT NULL,
  title VARCHAR(200) NOT NULL,
  content TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);