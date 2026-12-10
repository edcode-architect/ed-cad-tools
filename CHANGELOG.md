# ED CAD TOOLS 변경 이력

공식 공개 버전의 주요 변경사항을 기록합니다. 설치 파일 및 상세 배포 안내는 [GitHub Releases](https://github.com/edcode-architect/ed-cad-tools/releases)를 참고하세요.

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

이 문서는 v0.1.5·v0.1.6의 공개 릴리스 안내를 기준으로 작성했습니다. 확인되지 않은 이전 버전의 변경사항 및 개별 오류 수정 내역은 기재하지 않습니다.
