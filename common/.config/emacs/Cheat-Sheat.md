基本とヘルプ
キー	動作
C-g	中断・キャンセル(詰まったら押す)
M-x / SPC SPC	コマンド実行(SPC SPC はleaderに割り当てた場合)
C-x C-f / C-x C-s	ファイルを開く / 保存
C-x C-c	Emacsを終了
C-h k / C-h f / C-h v	キー / 関数 / 変数を引く
C-h m	今のモードのキー一覧
C-h e	*Messages* を見る(エラーの確認)
C-h t / C-h i	チュートリアル / Infoマニュアル
C-q SPC	ミニバッファで空白を直接入力
Metaキー(変更あり)
操作	内容
右Command	Meta(M-)として使う
Option	Emacsでは使わない(yabai用に空ける)
確認	C-h k を押して右Command+x を打つと M-x と出る
evil と ウィンドウ
キー	動作
hjkl dd ciw u C-r / q記録	Vimと同じ(マクロ記録を Q に移した場合は Q)
:w :q :e	保存 / ウィンドウを閉じる / 開く
C-w h/j/k/l	ウィンドウ移動(C-h はヘルプなので使わない)
C-w s / C-w v	横 / 縦に分割
C-w c / C-w o	閉じる / 他を閉じる

C-w は挿入ステートでは「単語削除」になるので、ノーマルステートで使います。

leader(SPC)
キー	動作
SPC ff / SPC fr	ファイルを開く / 最近のファイル
SPC bb / SPC bk	バッファ選択 / 閉じる
SPC /	ripgrepで検索
SPC hf / SPC hv / SPC hk	関数 / 変数 / キーのヘルプ
SPC oa / SPC oc	Org agenda / capture
SPC :	コマンド履歴(割り当てた場合)

which-key が入っているので、SPC を押して少し待つと、続きの候補が出ます。

Org
キー	動作
TAB / S-TAB	見出しの折りたたみ / 全体の切り替え
M-RET	同じ階層の見出しを追加(右Command+Return)
C-c C-t	TODO状態の切り替え
C-c C-s / C-c C-d	予定日 / 締め切り
C-c C-c	文脈操作(コード実行、タグ、表の整形、captureの保存)
C-c C-o	リンクを開く
C-c C-,	ブロックの挿入(src など)
C-c C-e	export(h h でHTML)

capture は SPC oc → t で入力し、C-c C-c で保存、C-c C-k で破棄します。

evil-org(右Command+hjkl は Meta として働きます)

キー	動作
M-h / M-l	見出しの昇格 / 降格
M-j / M-k	見出し(サブツリー)を下 / 上へ移動
gh gj gk gl	見出し間の移動(親 / 次 / 前 / 子)
設定の反映
変更内容	やること
init.el を編集	init.el のバッファで M-x eval-buffer(開いているOrgは M-x org-mode-restart)
パッケージ追加	emacs.nix の extraPackages に追記 → 再ビルド → Emacsを再起動
起動	emacs ファイル &! または emacsclient -c -n -a ""
困ったとき
症状	確認
設定が反映されない	M-x check-parens → M-x eval-buffer → C-h e
エラーの場所が知りたい	M-x toggle-debug-on-error → 再実行(戻すときも同じコマンド)
キーが何に結びついているか	C-h k でそのキーを押す
lexical-binding の警告	init.el 以外のバッファで eval-buffer した。init.el に戻って実行
