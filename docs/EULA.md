# 使用許諾契約（EULA）の文案

App Store Connect の「App 情報」→「使用許諾契約」に設定する、独自の使用許諾契約の文案です。
このアプリは LGPL 2.1 以降の FFmpeg を静的にリンクしているため、App Store の使用許諾契約が LGPL の認める権利を制限しないことを明記します（README の「ライセンス」）。

- 下の ```` ```text ```` の中を、`Metadata/App Store` のワークフローが App Store Connect に設定します（`AppStore/app_info.json` の `eula`。配信する国と地域に登録します）。文を変えたら、ワークフローを流し直してください
- 問い合わせ先（4）は、App Store で誰でも読めます。変えるときは、日本語と英語の両方を直してください
- 日本語と英語を続けて 1 つの文として設定します（App Store Connect の使用許諾契約は、すべての国で同じ文が表示されます）
- 法律の助言を受けて作った文ではありません。商用で配るときは、法務に確認してください

## 設定する文

```text
Theater Player 使用許諾契約

1. 本アプリの利用には、Apple の標準使用許諾契約（Licensed Application End User License Agreement、https://www.apple.com/legal/internet-services/itunes/dev/stdeula/ ）が適用されます。ただし、次の 2・3 が優先します。

2. 本アプリには、次のオープンソースのソフトウェアが含まれ、それぞれのライセンスで提供されます。
   - FFmpeg：GNU Lesser General Public License 2.1 以降（LGPL）
   - dav1d：BSD 2-Clause License
   本契約（Apple の標準使用許諾契約を含む）のいずれの条項も、これらのライセンスが利用者に与える権利を制限しません。これには、これらのソフトウェアを複製・改変・再配布する権利と、改変した FFmpeg を本アプリで使うためにデバッグを目的として本アプリを解析（リバースエンジニアリング）する権利を含みます。これらのソフトウェアについて、本契約とそのライセンスが食い違うときは、そのライセンスが優先します。

3. 本アプリ自身の著作権は Takumi Muraishi が持ち、すべての権利を留保します（© 2026 Takumi Muraishi. All rights reserved.）。ただし、FFmpeg の LGPL に従い、利用者は、受け取った版のソースを使って本アプリを自分のために改変し、改変した FFmpeg で作り直すことと、その改変のデバッグを目的として本アプリを解析することができます（ほかの人への配布は含みません。詳しくはリポジトリの LICENSE）。各版のソース（本アプリ、FFmpeg を作るスクリプトとパッチ）と、FFmpeg・dav1d のソースの配布物は、次の場所から入手できます。本アプリの「ライセンス」の画面からも開けます。
   https://github.com/shilokuma-vision/theater-player-app-vision/releases

4. 本アプリについての問い合わせ：mrs1669.develop@gmail.com

---

Theater Player End User License Agreement

1. Your use of this app is governed by Apple's Licensed Application End User License Agreement (https://www.apple.com/legal/internet-services/itunes/dev/stdeula/), except that sections 2 and 3 below take precedence.

2. This app includes the following open-source software, each provided under its own license:
   - FFmpeg: GNU Lesser General Public License, version 2.1 or later (LGPL)
   - dav1d: BSD 2-Clause License
   Nothing in this agreement (including Apple's Licensed Application End User License Agreement) restricts the rights granted to you by these licenses, including the rights to copy, modify, and redistribute that software, and to reverse engineer this app for the purpose of debugging modifications that let it use a modified version of FFmpeg. Where this agreement conflicts with those licenses with respect to that software, those licenses prevail.

3. This app is Copyright (c) 2026 Takumi Muraishi. All rights reserved. However, as the LGPL of FFmpeg requires, you may use the source code of the version you received to modify this app for your own use and rebuild it with a modified version of FFmpeg, and you may reverse engineer this app for the purpose of debugging such modifications (this does not include distributing it to others; see LICENSE in the repository). The source code of each version (this app, and the scripts and patches used to build FFmpeg) and the source distributions of FFmpeg and dav1d are available at:
   https://github.com/shilokuma-vision/theater-player-app-vision/releases
   You can also open this location from the "ライセンス" (Licenses) screen in the app.

4. Contact: mrs1669.develop@gmail.com
```
