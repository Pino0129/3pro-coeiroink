# Coeiroink Render Server

Render環境でCoeiroinkサーバーを動かすためのDockerコンテナ

## 概要

このリポジトリは、Render環境でCoeiroink音声合成サーバーを動かすためのDockerコンテナです。Coeiroinkは高品質な日本語音声合成エンジンで、VTuberやアニメキャラクターの音声生成に使用されます。

## 機能

- Coeiroinkサーバーの自動ダウンロードとセットアップ
- Render環境での安定した動作
- ポート50032でHTTP APIを提供
- ヘルスチェック機能付き
- 複数のスピーカーとスタイルに対応

## 使用方法

### 1. Renderでデプロイ

1. このリポジトリをGitHubにプッシュ
2. Renderダッシュボードで新しいWebサービスを作成
3. 以下の設定を使用：
   - **Environment**: Docker
   - **Dockerfile Path**: `Dockerfile`
   - **Start Command**: 自動設定（Dockerfileで指定済み）

### 2. 環境変数

以下の環境変数を設定（オプション）：

```
PORT=50032
HOST=0.0.0.0
```

### 3. メインアプリケーションの設定

デプロイ完了後、生成されたURLをメインアプリケーションの環境変数に設定：

```
COEIROINK_BASE_URL=https://your-coeiroink-server.onrender.com
```

## API エンドポイント

### スピーカー一覧取得
```
GET /v1/speakers
```

### 音声合成
```
POST /v1/synthesis
Content-Type: application/json

{
  "text": "こんにちは、世界！",
  "speakerUuid": "d312d0fb-d38d-434e-825d-cbcbfd105ad0",
  "styleId": 0,
  "speedScale": 1.0,
  "pitchScale": 0.0,
  "intonationScale": 1.0,
  "volumeScale": 1.0,
  "prePhonemeLength": 0.0,
  "postPhonemeLength": 0.0,
  "outputSamplingRate": 44100
}
```

## ローカル開発

### Docker Composeを使用

```bash
# リポジトリをクローン
git clone <your-repo-url>
cd coeiroink-server

# Docker Composeで起動
docker-compose up
```

### 直接Dockerを使用

```bash
# イメージをビルド
docker build -t coeiroink-server .

# コンテナを起動
docker run -p 50032:50032 coeiroink-server
```

## トラブルシューティング

### よくある問題

1. **デプロイが失敗する場合**
   - ログを確認してエラーを特定
   - Dockerfileの構文をチェック
   - ネットワーク接続を確認

2. **Coeiroinkが起動しない場合**
   - バイナリファイルの権限を確認
   - ポート設定を確認
   - メモリ不足の可能性を確認

3. **接続できない場合**
   - ファイアウォール設定を確認
   - URLが正しいか確認
   - ヘルスチェックの結果を確認

### ログの確認

Renderダッシュボードの「Logs」タブでログを確認できます。

### ヘルスチェック

サーバーの状態を確認するには：

```bash
curl https://your-coeiroink-server.onrender.com/v1/speakers
```

## 料金

- **無料プラン**: 月750時間まで
- **有料プラン**: $7/月から（無制限）

## 注意事項

- 無料プランでは30分でスリープする場合があります
- 初回アクセス時に起動時間がかかります（約1-2分）
- 定期的にアクセスしてスリープを防ぐ必要があります
- 音声合成には時間がかかる場合があります

## ライセンス

このプロジェクトはMITライセンスの下で公開されています。

Coeiroink自体のライセンスについては、[公式リポジトリ](https://github.com/COEIROINK/COEIROINK)を確認してください。

## サポート

問題が発生した場合は、以下の手順でサポートを求めてください：

1. ログを確認
2. ヘルスチェックを実行
3. GitHubのIssuesで問題を報告
