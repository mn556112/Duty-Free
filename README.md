# 당직 메이커 (DUTY BALANCER)

<img src="docs/icon.png" width="120" align="right">

평당 · 금당 · 토당 · 일당 당직 근무표를 자동으로 공평하게 짜 주는 웹앱 + 안드로이드 앱입니다.

## 다운로드
- **안드로이드 앱:** [`release/DutyMaker-v1.0.apk`](release/DutyMaker-v1.0.apk) (Android 10 이상, “출처를 알 수 없는 앱 설치” 허용 필요)
- **웹 버전:** [`web/index.html`](web/index.html) 을 받아 브라우저로 열면 바로 사용

## 주요 기능
- 인원별 투입일수 · 기여도 · 열외일 · 고정 날짜 · 불가 요일 · 전입/전역일 반영
- 최소 간격, 주말 당직 후 휴무, 훈련 일정, 공휴일 처리
- 유형별 좋음 수치(평/금/토/일)와 기여도에 따른 혜택
- 400회 계산 후 상위 3개 안 비교 · 선택
- 달력에서 바로 수정 · 대타 추천 · 맞교환
- 최종본 등록 · 관리, 여러 달 누적 기록으로 기여도 계산
- 프리셋 저장/불러오기(근무표 포함), 프리셋 파일 · 전체 데이터 백업/복원
- 엑셀(달력) · 워드(판단 기록 전체) · 달력 이미지 · 텍스트 내보내기

## 구조
```
web/index.html        앱 본체(단일 HTML 파일)
android/app/          안드로이드 래퍼(WebView) — smali 소스, 매니페스트, 아이콘
android/build.sh      APK 빌드 스크립트
release/              빌드된 APK
```

## APK 다시 빌드하기
`web/index.html` 을 고친 뒤:
```bash
./android/build.sh
```
Java 11+, curl, npm 만 있으면 됩니다(Android SDK 불필요). 버전은 `android/app/apktool.yml` 의 `versionCode` / `versionName` 을 올리세요.
같은 디버그 서명으로 빌드되므로 기존 앱을 지우지 않고 덮어 설치할 수 있습니다.

## 데이터 저장
모든 데이터는 기기(브라우저/앱) 안에만 저장됩니다. 기기를 옮길 때는 **데이터 탭 → 전체 내보내기 / 전체 불러오기**를 사용하세요.
