# ED CAD TOOLS

ED CAD TOOLS는 건축사가 직접 개발한 무료 건축설계 리습(LISP)으로, AutoCAD(오토캐드)·AutoCAD LT·BricsCAD·ZWCAD·GstarCAD에서 사용하는 건축 도면 작업 및 CAD 자동화 도구 모음입니다.
도면 일괄 출력, 도면번호 자동 입력, 도곽 배치, 건축 도면 작성과 검토 등 반복적인 작업을 지원합니다.
**Free to Use · Source Available** — 무료로 쓰고, LISP 원본 소스를 보고 고칠 수 있습니다.

- 판: **0.1.10** · 기능 160개 · 단축키 177개
- 운영: ED CODE · <https://www.edcode.kr> · [무료 건축설계 리습 다운로드 및 기능 안내](https://www.edcode.kr/ed-cad-tools)
- 라이선스: ED CAD TOOLS License 1.0 — 전문 [LICENSE.txt](LICENSE.txt)

## 지원 CAD

| CAD | 상태 |
| --- | --- |
| AutoCAD LT 2027 한글판 | 시험을 마친 CAD (이 배포판의 기준) |
| AutoCAD | 시험을 마친 CAD — 같은 설치 파일로 설치 |
| BricsCAD V27 · ZWCAD 2026 · GstarCAD 2027 | 시험을 마친 CAD — 같은 설치 파일로 설치 (0.1.6 부터). HK(한글 명령 해석)는 빼고 기능 159개, 다른 점은 [설치 설명서](ED_CAD_Tools/Docs/설치_설명서.md) 8장 |
| CADian | 준비 중 |

설치 파일 하나로 다섯 CAD 에 모두 설치됩니다. 다른 판·다른 CAD 에서는 시험하지 않았습니다.

## 내려받기와 설치

1. [Releases](https://github.com/edcode-architect/ed-cad-tools/releases) 에서 `ED_CAD_Tools_<판>.zip` 을 받습니다. 공식 배포판은 Releases 에서만 받으세요.
2. 받은 압축 파일을 마우스 오른쪽 단추 → [모두 압축 풀기] 로 풉니다.
3. CAD 를 모두 닫고, 푼 폴더의 `설치.bat` 을 두 번 누릅니다.
4. 설치 창이 사용 조건 세 가지(라이선스 동의 · 도면 사본으로 먼저 시험 · 책임 제한)를 묻습니다. 세 가지 모두 Y 를 직접 입력해야 설치가 진행됩니다.

자세한 순서와 제거 방법은 [설치 설명서](ED_CAD_Tools/Docs/설치_설명서.md), 명령은 [명령 한눈에 보기](ED_CAD_Tools/Docs/명령_한눈에_보기.md)·[사용설명서 (그림 있는 PDF)](사용설명서.pdf) 를 보세요. 사용설명서는 [글만 든 것](ED_CAD_Tools/Docs/사용설명서.md)도 있습니다.

## 폴더 구성

이 저장소는 설치 묶음(Releases 의 zip)과 같은 구성입니다.

```
설치.bat                  설치 시작 (두 번 눌러 실행)
LICENSE.txt               라이선스 전문
설치_설명서.pdf           설치하는 순서
명령_한눈에_보기.pdf      명령 목록 표
사용설명서.pdf            명령별 자세한 사용법 (그림)
ED_CAD_Tools/
  ED_BOOTSTRAP.lsp        CAD 가 시작할 때 읽는 파일
  Core/                   공통 부분
  Modules/Official/       기능 파일 ED_<ID>.lsp (LISP 원본)
  Modules/Community/      직접 고치거나 받은 기능 파일을 넣는 곳
  Menu/                   메뉴 (CUIx)
  PGP/                    단축키 목록
  Setup/                  설치 파일 (PowerShell)
  Docs/                   설치 설명서 · 사용설명서 · 명령 한눈에 보기 · AI 개발 지침
  Registry/  Templates/   기능 등록 · 새 기능 파일 틀
```

기능 파일을 고치거나 새로 만들 때의 규칙은 [AI 개발 지침](ED_CAD_Tools/Docs/AI_개발지침.md) 에 있습니다.

## 사용 조건 (요지 — 전문은 LICENSE.txt)

- 개인·교육·사무소 업무(상업적 업무 포함)에 무료로 쓸 수 있습니다.
- LISP 소스를 보고 고칠 수 있습니다.
- 원본이나 고친 판을 무료로 나눌 때는 저작권 표시와 라이선스를 그대로 두고, 고친 판은 고쳤다고 밝힙니다.
- 프로그램이나 고친 판을 허락 없이 돈을 받고 팔 수 없습니다. 프로그램 판매와 구분되는 유료 교육·설치 지원은 할 수 있습니다.
- ED CODE·ED CAD TOOLS 이름과 로고로 공식 배포판이나 공식 운영 주체처럼 보이게 하지 않습니다.
- 상업적 재배포까지 허용하는 표준 오픈소스 라이선스가 아닙니다.

## 쓰기 전에

- 처음 쓰는 기능은 원본 도면이 아니라 **도면 사본으로 먼저 시험**하세요.
- 프로그램이 만든 결과와 도면의 정확성은 사용자가 직접 확인합니다. 이 프로그램은 건축사의 전문적 판단과 도면 검토를 대신하지 않습니다.
- 프로그램을 쓰다가 도면·파일이 손상되거나 내용이 잘못되거나 사라져도 권리자와 배포자는 책임지지 않습니다 (라이선스 제8조·제9조).
- 프로그램은 회원가입·사용자 인증을 하지 않고, 개인정보를 모으지 않습니다.
- 설치할 때 '새 판 알림' 에 동의한 경우에만 하루 한 번 GitHub 배포 페이지에 연결해 최신 판 번호를 확인합니다. 사용자 이름·PC 정보·도면은 보내지 않으며, 접속에 필요한 IP 주소는 GitHub 에 전달됩니다. 언제든 끌 수 있고, 자동으로 내려받거나 설치하지 않습니다.
- 설치·제거에 쓰는 기록 `install_record.json` 은 이 PC 의 `%APPDATA%\ED_CAD_Tools\setup` 에만 남고 밖으로 보내지 않습니다. 설치 판·시각·설치 위치, 사용 조건 확인 여부, 제거할 때 되돌릴 CAD 설정 값이 들어 있으며 사용자 이름은 적지 않습니다. 제거.bat 은 이 기록으로 CAD 설정을 원래대로 되돌립니다.

## 오류 신고와 문의

| 구분 | 창구 |
| --- | --- |
| 오류 신고 | [GitHub Issues](https://github.com/edcode-architect/ed-cad-tools/issues) — CAD 이름·판, ED 판, 명령, 증상을 적어 주세요 |
| 의견·문의 | [ED CODE 문의 양식(Google Forms)](https://docs.google.com/forms/d/e/1FAIpQLSdnx6GbvOFtMajNljm4m6G6whrj4xpiLFd15IVplu8HL_5ptA/viewform) — 설치·사용 질문, 개선 의견, 새 기능 제안 |
| 공식 안내 | <https://www.edcode.kr> |

- 오류 신고와 의견은 검토하지만, 모든 문의에 대한 답변·수정·처리 기간을 보장하지는 않습니다.
- 다른 사람이 고친 판이나 비공식 배포판은 공식 지원 대상이 아닙니다.
- GitHub Issues 에는 GitHub 의 계정 정책과 공개 범위가 적용됩니다.

## 저작권

Copyright (c) 2026 강진호 (ED CODE) · ED CAD TOOLS License 1.0

AutoCAD·AutoCAD LT 는 Autodesk, Inc. 의, BricsCAD 는 Bricsys NV 의, ZWCAD 는 ZWSOFT 의, GstarCAD 는 Gstarsoft 의, Windows·PowerShell 은 Microsoft Corporation 의 상표입니다. ED CAD TOOLS 는 이들 회사와 관계없는 무료 보조 도구입니다.
