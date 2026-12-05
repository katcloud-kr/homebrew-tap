# katcloud-kr/homebrew-tap

한국에이아이통신(주) KAT Cloud 의 Homebrew 탭입니다.

```bash
brew install katcloud-kr/tap/kat
kat login
kat numbers list
```

- `kat`: KAT Cloud 를 터미널에서 쓰는 명령입니다. npm 의 [`@katcloud/cli`](https://www.npmjs.com/package/@katcloud/cli) 를 Homebrew 의 Node 로 설치합니다.
- 업데이트: `brew update && brew upgrade kat`
- 사용법·소스: https://github.com/katcloud-kr/kat-sdk (cli 폴더), API 문서: https://katcloud.kr/docs/api

새 CLI 버전을 낼 때마다 `Formula/kat.rb` 의 `url`(npm 레지스트리 tarball)과 `sha256` 을 그 버전 것으로 바꿉니다.

```bash
VERSION=0.14.0
curl -sL "https://registry.npmjs.org/@katcloud/cli/-/cli-$VERSION.tgz" | shasum -a 256
```
