#!/bin/bash

# Coeiroinkサーバー起動スクリプト（ローカル開発用）

echo "=========================================="
echo "Coeiroinkサーバー起動スクリプト"
echo "=========================================="

# 必要なパッケージをインストール
install_dependencies() {
    echo "依存関係をチェック中..."
    
    if ! command -v wget &> /dev/null; then
        echo "wgetをインストール中..."
        if [[ "$OSTYPE" == "darwin"* ]]; then
            # macOS
            if command -v brew &> /dev/null; then
                brew install wget
            else
                echo "エラー: Homebrewがインストールされていません"
                echo "Homebrewをインストールするか、手動でwgetをインストールしてください"
                exit 1
            fi
        elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
            # Linux
            if command -v apt-get &> /dev/null; then
                sudo apt-get update && sudo apt-get install -y wget unzip curl
            elif command -v yum &> /dev/null; then
                sudo yum install -y wget unzip curl
            else
                echo "エラー: パッケージマネージャーが見つかりません"
                exit 1
            fi
        else
            echo "エラー: サポートされていないOSです: $OSTYPE"
            exit 1
        fi
    fi
    
    if ! command -v unzip &> /dev/null; then
        echo "unzipをインストール中..."
        if [[ "$OSTYPE" == "darwin"* ]]; then
            brew install unzip
        elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
            if command -v apt-get &> /dev/null; then
                sudo apt-get install -y unzip
            elif command -v yum &> /dev/null; then
                sudo yum install -y unzip
            fi
        fi
    fi
}

# Coeiroinkをダウンロード
download_coeiroink() {
    if [ ! -d "COEIROINK-linux-x64" ]; then
        echo "Coeiroinkをダウンロード中..."
        wget -O COEIROINK-linux-x64.zip https://github.com/COEIROINK/COEIROINK/releases/latest/download/COEIROINK-linux-x64.zip
        
        if [ $? -ne 0 ]; then
            echo "エラー: Coeiroinkのダウンロードに失敗しました"
            exit 1
        fi
        
        echo "解凍中..."
        unzip COEIROINK-linux-x64.zip
        
        if [ $? -ne 0 ]; then
            echo "エラー: 解凍に失敗しました"
            exit 1
        fi
        
        echo "実行権限を設定中..."
        chmod +x COEIROINK-linux-x64/COEIROINK
        
        echo "ダウンロードファイルを削除中..."
        rm COEIROINK-linux-x64.zip
        
        echo "Coeiroinkのセットアップが完了しました"
    else
        echo "Coeiroinkは既にセットアップ済みです"
    fi
}

# サーバーの起動
start_server() {
    echo "Coeiroinkサーバーを起動中..."
    echo "ポート: 50032"
    echo "ホスト: 0.0.0.0"
    echo ""
    echo "サーバーを停止するには Ctrl+C を押してください"
    echo "=========================================="
    
    ./COEIROINK-linux-x64/COEIROINK --host 0.0.0.0 --port 50032
}

# メイン処理
main() {
    install_dependencies
    download_coeiroink
    start_server
}

# スクリプトの実行
main "$@"
