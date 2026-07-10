# Lens Social Platform 日本語版

> AI翻訳のため、正確でない場合があります。

Lens Social Platform は、人気カメラレンズ TOP50 を題材にした Flask 製のレンズランキング・レビュー Web アプリです。ランキング閲覧、レンズ詳細、データ可視化、表形式データ、ユーザー登録・ログイン、プロフィール、レビュー投稿などをまとめた学習用プロジェクトです。

## スクリーンショット

### ランキングページ

人気レンズ TOP50 の一覧、検索フォーム、簡易ダッシュボード、価格・人気度・評価を表示します。

![ランキングページ](docs/screenshots/01-home-ranking.png)

### データダッシュボード

ECharts を使い、マウント種別、焦点距離、価格分布、フィルター径、最大絞り、画幅・分類、キーワードを可視化します。

![データダッシュボード](docs/screenshots/02-dashboard-chart.png)

### 全データテーブル

ランキング、モデル名、価格、重量、用途、画幅、分類、マウント、フィルター径、最大絞り、最短撮影距離を表形式で確認できます。

![全データテーブル](docs/screenshots/03-data-table.png)

### レンズ詳細ページ

各レンズの画像、価格、仕様、レビュー、関連リンク、人気レンズ排行を表示します。

![レンズ詳細ページ](docs/screenshots/04-lens-detail.png)

### ログインページ

既存ユーザーがアカウント名とパスワードでログインできます。

![ログインページ](docs/screenshots/05-login.png)

### 登録ページ

新規ユーザー登録を行うページです。

![登録ページ](docs/screenshots/06-register.png)

### ユーザーホーム

ユーザーのプロフィール、自己紹介、基本情報を表示します。

![ユーザーホーム](docs/screenshots/07-user-home.png)

### ユーザー投稿一覧

ユーザーが投稿したレビューを一覧表示します。

![ユーザー投稿一覧](docs/screenshots/08-user-posts.png)

## 主な機能

### レンズランキング

- 人気レンズ TOP50 を一覧表示
- レンズ名、画像、価格、人気度、評価を表示
- レンズ詳細ページへの遷移
- キーワード検索
- サイドバーに主要統計チャートを表示

### レンズ詳細

- レンズ画像と基本仕様を表示
- 価格、分類、重量、マウント、画幅、焦点距離、最短撮影距離、最大絞り、フィルター径を表示
- 関連リンク風のナビゲーションを表示
- 未ログイン時はログイン案内を表示
- ログイン済みユーザーはレビュー投稿が可能
- 右側に人気レンズランキングを表示

### データ可視化

- レンズマウント種別の円グラフ
- 焦点距離カテゴリの棒グラフ
- 価格分布の箱ひげ図
- フィルター径と最大絞りの折れ線グラフ
- レンズ画幅と分類の二重円グラフ
- 人気キーワードのワードクラウド

### ユーザー機能

- ユーザー登録
- ログイン / ログアウト
- Flask Session によるログイン状態管理
- ユーザープロフィール表示
- ユーザー名と自己紹介の更新
- パスワード変更
- 自分の投稿レビュー一覧

### レビュー機能

- ログイン済みユーザーによるレビュー投稿
- レビュー本文、評価点、投稿者、投稿日時、対象レンズを保存
- レンズ詳細ページに対象レンズのレビュー一覧を表示
- ユーザー投稿ページに投稿済みレビューを表示

## 実装構成

```text
.
├── app.py                 # Flask アプリのエントリーポイント
├── config.py              # Flask / SQLAlchemy 設定
├── db_init.py             # SQLite 初期化と seed データ投入
├── models.py              # SQLAlchemy モデル定義
├── lens.sql               # レンズ・ユーザー・レビューの初期データ
├── requirements.txt       # Python 依存パッケージ
├── blueprints/
│   ├── auth.py            # ログイン・登録
│   ├── lens.py            # レンズ詳細・チャート・テーブル・レビュー投稿
│   └── users.py           # ユーザーページ・プロフィール・投稿一覧
├── templates/             # Jinja2 テンプレート
├── static/                # CSS / JavaScript / 画像 / ECharts
└── docs/screenshots/      # README 用スクリーンショット
```

## 技術スタック

- Python
- Flask
- Flask-SQLAlchemy
- SQLAlchemy ORM
- SQLite
- PyMySQL 対応
- Jinja2
- HTML / CSS / JavaScript
- Bootstrap 系 UI
- ECharts
- ECharts WordCloud

## データベース

デフォルトでは SQLite を使用します。アプリ起動時に `lens.sqlite3` が存在しない場合、`db_init.py` が `lens.sql` を読み込み、初期データを自動投入します。

MySQL を使う場合は、環境変数 `DATABASE_URL` で接続先を指定できます。

```powershell
$env:DATABASE_URL="mysql+pymysql://user:password@localhost/database_name"
```

指定しない場合は SQLite にフォールバックします。

## セットアップ

```bash
pip install -r requirements.txt
python app.py
```

起動後、ブラウザで以下にアクセスします。

```text
http://127.0.0.1:5000/
```

別ポートで起動する場合の例:

```bash
flask run --host 127.0.0.1 --port 5002
```

## デモアカウント

```text
ユーザー名: admin
パスワード: 123
```

```text
ユーザー名: xkh
パスワード: 666
```

## 主要ルート

| ルート | 内容 |
| --- | --- |
| `/` | レンズランキング |
| `/search` | レンズ検索 |
| `/auth/login` | ログイン |
| `/auth/register` | ユーザー登録 |
| `/users/<UID>` | ユーザーホーム |
| `/users/<UID>/post` | ユーザー投稿一覧 |
| `/users/update_profile` | プロフィール更新 |
| `/users/reset` | パスワード変更 |
| `/users/logout` | ログアウト |
| `/lens/<ranking>` | レンズ詳細 |
| `/lens/<ranking>/upload` | レビュー投稿 |
| `/lens/chart` | データダッシュボード |
| `/lens/table` | 全データテーブル |

## 最近の修正点

- MySQL が未起動でもアプリを表示できるよう、SQLite 自動初期化に対応
- 表格ページの `undefined` 表示を修正
- レンズ詳細ページ右側ランキングの `undefined` 表示を修正
- 円グラフの凡例がグラフに重なる問題を修正
- UI と README を日本語化
- 全ページに「AI翻訳のため、正確でない場合があります。」の注記を追加

## 注意事項

- 本プロジェクトは学習・デモ用途の実装です。
- 日本語 UI は AI 翻訳を含むため、不自然または不正確な表現が残る可能性があります。
- デモ用パスワードは平文保存です。実運用では必ずハッシュ化してください。
- 画像リンクや一部データは外部サイトの素材・サンプルデータに依存しています。
- `lens.sqlite3` はローカル実行時に生成されるため、環境によって内容が変わる場合があります。
