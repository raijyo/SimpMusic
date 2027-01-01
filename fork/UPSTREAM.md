# 本家 SimpMusic の更新の取り込み

方針（raijyo、2027-01-01）: 本家の新機能は **すべて入れる**。Raijyo Music で **すでに省いた機能だけ**、更新した後も省いたままにする。

- 取り込み済みの本家コミット: `dd9dc71134`
- 取り込んだ日: 2027-01-01（2.9.0 の後の開発版。core は `430a412a`）

## 省いている機能

`ForkFlags.kt` のフラグを `true` にすると戻る。

| 機能 | フラグ、または場所 |
|---|---|
| SimpMusic チャート | `SHOW_SIMPMUSIC_CHART` |
| 分析タブ | `SHOW_ANALYTICS` |
| Wrapped（1年のまとめ） | `SHOW_WRAPPED` |
| Listen Together | `SHOW_LISTEN_TOGETHER` |
| PC・時計との同期、ログインの転送 | `SHOW_DEVICE_SYNC` |
| プロキシ | `SHOW_PROXY` |
| Spotify 連携（歌詞、Canvas） | `SHOW_SPOTIFY` |
| 動くアートワーク | `SHOW_ANIMATED_ARTWORK` |
| Discord 連携 | `SHOW_DISCORD` |
| Last.fm | `SHOW_LASTFM` |
| プレイリストの取り込み | `SHOW_PLAYLIST_IMPORT` |
| アプリアイコンの切り替え | `SHOW_APP_ICON_SWITCH` |
| 歌詞の動く背景 | `SHOW_LYRICS_BACKGROUND_ANIMATION` |
| 歌詞のローマ字表示 | `SHOW_ROMANIZATION` |
| 歌詞の画像共有 | `SHOW_LYRICS_IMAGE_SHARE` |
| AI の好み診断の共有 | `SHOW_TASTE_SHARE` |
| Google への再生履歴の送信 | `SHOW_SEND_BACK_TO_GOOGLE` |
| 本家の歌詞データベースへの投稿 | `SHOW_COMMUNITY_LYRICS` |
| 本家の Discord、ブログ、寄付などのリンク、更新元の選択 | `SHOW_UPSTREAM_LINKS` |
| 歌詞への投票 | `LYRICS_VOTING_DISABLED` |
| お知らせバナー、レビューや星の依頼 | `HomeScreen.kt` と `SharedViewModel.cachedPromos` |
| 共有画像に入る本家の名前とロゴ | `SHARE_SIGNATURE_DISABLED` |
| 非公式ビルドのロック画面 | `OFFICIAL_BUILD_CHECK_DISABLED` |

core 側でも `DataStoreManagerImpl` が関係する設定を常にオフで返し、AI の道具（`ViewTools`）は分析と Listen Together のページを出さない。

## 取り込みかた（毎週）

1. `fork/upstream-changes.sh` で、上のコミットより後の変更を見る。なければ終わり。
2. raijyo/core の作業ブランチに、本家の `dev` が指す core コミットを merge する。元は `multiplatform`。
3. このリポジトリの作業ブランチに本家の `dev` を merge し、`core` を 2 のコミットに合わせる。本家が足した
   リリース用の workflow は入れない（名前やリリース先が本家のもの）。
4. 衝突は「本家の新しいコード + 省く処理」で解く。次に、**省いた機能への新しい入口**（設定、メニュー、リンク、AI、
   共有、お知らせ）がないか差分で調べ、同じフラグで隠す。
5. 上のコミットと日付を更新し、PR にする。PR では APK のビルドだけが走る。merge は本人がする
   （core、アプリの順）。`dev` に入ると APK のリリースが自動で出る。
6. DB の版は戻せない。版が上がるときは、更新の前に端末のバックアップを案内する。

## ライセンス

本家は 01c3d6b9（2026-12-21）で GPL 第7条の追加条件を LICENSE に足した。

- `Based on SimpMusic by maxrave-dev` を表示する（設定 › このアプリについて に表示済み。消さない）
- 名前、アプリID、アイコンを SimpMusic と別にする。今のアプリID `com.maxrave.simpmusic.dev` は本家の開発版と
  同じ。変えると別アプリ扱いになり、入れ直しが要る
- 変更したファイルに変更した旨を書く（`Fork:` のコメント）。ファイル冒頭の著作権表示は消さない
