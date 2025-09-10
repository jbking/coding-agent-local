ローカルで各種コーディングエージェントを「誤書き込み」から守りつつ実行するラッパーコマンド群。`bubblewrap (bwrap)` で軽量サンドボックス化します。

**対象コマンド**
- `claude-local`, `codex-local`, `gh-copilot-local`（およびこのディレクトリ内の実行可能な `*-local` スクリプト）

**前提条件**
- Linux 環境、`bubblewrap (bwrap)` と `make` がインストール済み
- `~/bin` が PATH に含まれていること（未設定なら下記参照）

**セットアップ**
- 実行: `make setup`
- 動作: カレントディレクトリの実行可能な `*-local` だけを `~/bin` にシンボリックリンク作成（既存は上書き）
- PATH 追加例: `echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc`

**使い方**
- セットアップ後、通常のコマンドとして実行: `claude-local`, `codex-local`, `gh-copilot-local`
- 各コマンドは bwrap サンドボックス内で動作し、作業ディレクトリと必要最小限のディレクトリにのみ書き込み可能

**アンインストール**
- このディレクトリで実行: `for f in *-local; do rm -f "$HOME/bin/$f"; done`

**bwrap の要点**
- 目的: ホストへの「誤書き込み」を防止
- 設定: ルート `/` は読み取り専用（`--ro-bind / /`）、作業ディレクトリなど必要箇所のみ書き込み可でバインド
- 注意: 読み取りは可能なため、情報漏えい対策にはなりません
- 厳格化: 必要なパスだけ ro-bind するホワイトリスト方式に変更、`--setenv HOME /tmp` 併用など
- 対応 OS: Linux のみ

**カスタマイズ**
- 必要なファイルやディレクトリが見えない場合は、各 `*-local` スクリプトに `--bind`（または `--ro-bind`）を追加
- 例: `--bind $HOME/.config/app $HOME/.config/app` を追記して設定ディレクトリを露出
