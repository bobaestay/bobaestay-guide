# 보배스테이 · 가전제품 안내 페이지 (2F · 3F 공용)

**라이브 주소: https://bobaestay.github.io/bobaestay-guide/** (GitHub Pages · 공개)

숙소 게스트용 **가전 3종 다국어 안내 웹페이지**입니다. QR코드로 바로 열도록 만들었습니다.
2층 보배하우스와 3층 보배스테이의 가전이 동일해 **공용 안내**로 표기했습니다.

- 전자레인지 — 쿠쿠 CUCKOO
- 세탁건조기 — LG 트롬 F9VWTB
- 인덕션 — 보랄 boral 2구

## 파일

```
bobaestay-guide/
├─ index.html                     ← 페이지 한 장 (CSS·JS 모두 포함)
├─ images/
│   ├─ microwave.jpg              ← 전자레인지 전체 사진
│   ├─ washer.jpg                 ← 세탁건조기 전체 사진
│   ├─ induction.jpg              ← 인덕션 전체 사진
│   ├─ microwave-panel.jpg        ← 전자레인지 조작부 확대 (912×1200)
│   ├─ washer-panel.jpg           ← 세탁건조기 조작부 확대 (1200×688)
│   └─ induction-panel.jpg        ← 인덕션 조작부 확대 (1200×609)
└─ README.md
```

(`preview/` 는 로컬 확인용 스크린샷이라 저장소에는 올리지 않습니다. `.gitignore` 처리)

## 사진 위 버튼 라벨 (조작부 확대)

카드마다 **전체 사진(위) → 조작부 확대 사진 + 번호 라벨(아래)** 순서로 나옵니다.
확대 사진 위에 짧은 행동 문구 말풍선(`1 전원`, `2 표준` …)을 얹고, 얇은 지시선으로
그 버튼의 실제 위치에 점(●)을 찍습니다. 라벨 글씨는 5개 국어로 자동 전환됩니다.

- 기기당 **핵심 3~4개**만 표시합니다(모바일 390px에서 겹치지 않게).
- 문구·좌표는 `index.html` 의 각 기기 `panel` 값에서 고칩니다.

```js
panel: {
  img: "images/washer-panel.jpg",
  size: [1200, 688],            // 확대 사진 실제 픽셀 (비율 유지용)
  pins: [
    { n: 1, dots: [[93.3, 55.5]], lab: [87, 12], anch: "c",
      t: { ko: "전원", en: "Power", ... } }
  ]
}
```

- `dots` — 점을 찍을 위치 (`[x%, y%]`, 사진 기준. 여러 개 가능)
- `lab` — 말풍선 중심 위치 (`anch:"r"` 이면 말풍선 **오른쪽 끝**이 이 좌표)
- `ring` — 점 대신 버튼을 감싸는 타원 (`[중심x, 중심y, 너비%, 높이%]`)
- `hot: true` — 강조 색(주황) 말풍선. 세탁건조기의 `표준`·`세탁+건조` 에 적용
- 좌표를 잡을 때는 확대 사진에 5% 격자를 그려 눈으로 확인하고 넣습니다.

## 이미지 교체

`images/` 안의 **세 파일 이름 그대로** 덮어쓰면 됩니다. 코드는 손대지 않아도 됩니다.

- `images/microwave.jpg` · `images/washer.jpg` · `images/induction.jpg`
- 권장: 긴 변 1000~1400px, JPEG 품질 80~85, 파일 300KB 이하 (모바일 로딩)
- 현재 상태: `washer.jpg` 는 반사가 지운 새 사진으로 교체되어 있고,
  `microwave.jpg` · `induction.jpg` 는 원본 사진을 리사이즈한 임시본입니다.
- 사진의 초점 위치는 `index.html` 안 각 기기의 `imgPos` 값으로 조정합니다
  (예: `imgPos: "50% 26%"` — 세탁기 패널이 위쪽에 오게).
- 기기를 바꾸면 **조작부 확대 사진**(`*-panel.jpg`)도 같이 교체해야 합니다.
  사진 비율이 달라지면 `size` 값과 각 라벨의 `dots`·`lab` 좌표도 다시 잡습니다.

## 언어

한국어 · English · 简体中文 · 繁體中文 · 日本語 — 상단 고정 버튼으로 전환합니다.
처음 열면 **브라우저 언어를 자동 감지**하고(중국어는 번체/간체 구분), 고른 언어는 기기에 저장됩니다.

## QR 링크

배포 주소가 `https://<도메인>/bobaestay-guide/` 라면, 기기별 QR은 이렇게 만듭니다.

| 기기 | 링크 |
|---|---|
| 전자레인지 | `.../bobaestay-guide/?item=microwave` 또는 `.../#microwave` |
| 세탁건조기 | `.../bobaestay-guide/?item=washer` 또는 `.../#washer` |
| 인덕션 | `.../bobaestay-guide/?item=induction` 또는 `.../#induction` |
| 전체 보기 | `.../bobaestay-guide/` |

해당 기기 카드만 열리고, 상단 탭으로 다른 기기·전체 보기로 넘어갈 수 있습니다.

## 미리보기

```bash
cd work/bobaestay-guide
python3 -m http.server 8080
# 브라우저에서 http://localhost:8080 접속 (휴대폰 크기로 보려면 개발자도구 390px)
```

## 문구 수정

`index.html` 안의 두 곳만 고치면 됩니다.

- `var UI = {...}` — 화면 문구(층 안내, 탭 이름, "사용 순서" 같은 제목, 하단 문의 문구)
- `var ITEMS = [...]` — 기기별 제목·설명·사용 순서(steps)·버튼표(groups)·주의사항(warns)
  - 버튼표의 `k` 는 기기에 인쇄된 **한국어 원문**, `t` 는 언어별 번역, `n` 은 언어별 설명입니다.
  - 본문에서 `\`전원\`` 처럼 백틱으로 감싸면 버튼 모양 칩으로 표시됩니다.

## 배포

- 저장소: https://github.com/bobaestay/bobaestay-guide (public)
- 호스팅: GitHub Pages — `main` 브랜치 `/` 루트 (legacy build)
- 라이브: https://bobaestay.github.io/bobaestay-guide/
- 수정 반영: `main` 에 푸시하면 1분 안에 자동 반영됩니다.

## QR 스티커 (인쇄물)

가전 3종 전용 QR 스티커 A4 PDF는 `downloads/가전제품-QR-안내스티커-2026-12-09.pdf`
(제작 스크립트: `work/qr-stickers/`, 400dpi → A4 1페이지, 점선 재단 3장)입니다.
QR은 위 라이브 주소의 `?item=` 링크를 담고 있습니다.
