# ED CAD TOOLS 변경 이력

공식 공개 버전의 주요 변경사항을 기록합니다. 설치 파일 및 상세 배포 안내는 [GitHub Releases](https://github.com/edcode-architect/ed-cad-tools/releases)를 참고하세요.

## v0.1.7 — 2026-12-11 (한국 시간)

### 새 기능

- PTD(사각 패턴): 닫힌 영역 안에 가로 × 세로 크기의 사각 패턴 선(바닥 타일·천장 텍스)을 그림. 영역 가운데 기준, 벽 타일 입면은 선택한 변에서 시작.
- PKS(주차 구획): 일반형·경형·장애인전용 주차 구획(주차장법 시행규칙 제3조 규격)을 두 점 사이 또는 연접 3~5대로 그리고 번호를 매김. 차로선 함께. 미리보기 중 F8 직교·F3 객체 스냅.
- WDR(창호 넣기): 벽에 문(외여닫이·양여닫이·외미닫이)·창(미서기·이중 미서기·고정)을 넣음. 벽 선을 개구부 폭만큼 끊어 끝을 막고 창호 모양을 그림.
- ELD(입면 레벨 표시): 단면도·입면도에 ▼ + 높이 글자, 층 표시 1F F.L · 2F F.L … 를 차례로.
- PLD(평면 레벨 표시): 평면도에 사분면 해치 원 + 레벨 글자(F.L±0 · S.L+50 등).
- SID(단면 지시 기호): 평면도의 단면 위치에 문자형(A … A')·원형 단면 지시 기호.
- 여섯 명령 모두 AutoCAD LT 2027 한글판·BricsCAD·ZWCAD·GstarCAD 에서 자동 시험·실행 확인. 리본·풀다운 메뉴와 단축키(명령과 같은 이름) 넣음.

### 고친 것

- 선종류 HID·CEN: 선종류 파일에 없는 컴퓨터에서도 같은 모양으로 그려지도록 필요할 때 직접 만듦 (ASE·CED·SCD·TRS·DTD·SWD). DTD 는 미터 선종류 파일(acadltiso.lin)을 먼저 읽음.
- BricsCAD: 판을 바꾼 뒤 메뉴가 옛것으로 남지 않도록 켤 때 메뉴를 다시 불러옴.

### 배포 현황

- 기능 150개(대안 CAD 149개), 단축키 167개.
- 공식 설치 파일: `ED_CAD_Tools_0.1.7.zip`.
- [v0.1.7 릴리스 및 설치 안내](https://github.com/edcode-architect/ed-cad-tools/releases/tag/v0.1.7)

## v0.1.6 — 2026-12-10 (한국 시간)

### 설치 및 호환성

- 설치 파일 하나로 AutoCAD LT·AutoCAD·BricsCAD·ZWCAD·GstarCAD 다섯 CAD 에 설치. 한 컴퓨터에 여러 CAD 가 있으면 찾은 CAD 모두에 넣음.
- BricsCAD·ZWCAD·GstarCAD: 사용자 Support 폴더의 자동 시작 파일(on_doc_load.lsp·zwcaddoc.lsp·gcaddoc.lsp)과 단축키 파일(default.pgp·ZWCAD.pgp·gcad.pgp)에 ED 구간을 넣고, 제거할 때 그 구간만 뺌. 레지스트리는 건드리지 않음.
- 대안 CAD 에서는 HK(한글 명령 해석)를 쓰지 않음 — 기능 143개. CAD 기본 단축키와 겹치는 단축키는 넣지 않고 알림.
- 시험 환경: AutoCAD LT 2027 한글판, AutoCAD, BricsCAD V27, ZWCAD 2026, GstarCAD 2027. 대안 CAD 에서 다른 점은 설치 설명서 8장.

### 새 기능

- RCL(구름 마크 그리기): CAD 의 구름형 리비전을 대화창으로 — 방식(직사각형·다각형·자유형·객체 변환)·호 길이(용지 mm × LTSCALE)·스타일·레이어. 레이어 RCL 은 없으면 색 81번·출력 안 함으로 만듦. 리본·풀다운 유틸리티, 단축키 RCL. 다섯 CAD 에서 자동 시험.

### 배포 현황

- 기능 144개(대안 CAD 143개), 단축키 161개.
- 공식 설치 파일: `ED_CAD_Tools_0.1.6.zip`.
- [v0.1.6 릴리스 및 설치 안내](https://github.com/edcode-architect/ed-cad-tools/releases/tag/v0.1.6)

## v0.1.5 — 2026-12-05 (한국 시간)

### 설치 및 호환성

- AutoCAD와 AutoCAD LT에 공용 설치 패키지를 제공하는 방식으로 통합.
- 시험 환경: AutoCAD LT 2027 한글판 및 AutoCAD(세부 버전은 릴리스 안내에 명시되지 않음).
- 설치 시 라이선스 동의, 도면 사본에서의 사전 시험, 책임 제한에 관한 확인 절차 안내.

### 배포 현황

- 기능 137개, 단축키 154개.
- 공식 설치 파일: `ED_CAD_Tools_0.1.5.zip`.
- [v0.1.5 릴리스 및 설치 안내](https://github.com/edcode-architect/ed-cad-tools/releases/tag/v0.1.5)

이 문서는 v0.1.5~v0.1.7의 공개 릴리스 안내를 기준으로 작성했습니다. 확인되지 않은 이전 버전의 변경사항 및 개별 오류 수정 내역은 기재하지 않습니다.
