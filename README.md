# 해피해피 펫샵 시작 안내

다크그린·로열그린 그라데이션과 강아지·고양이 그림을 사용한 연습용 펫샵입니다.
설치, 빌드 도구, 프레임워크, 별도 서버가 필요하지 않습니다. 브라우저에서 GitHub와 Supabase만 사용합니다.
실제 결제·배송은 하지 않습니다. 연습할 때는 가상의 이름과 연락처를 입력하세요.

## 파일 구성

| 파일·폴더 | 용도 |
| --- | --- |
| index.html | 화면·디자인·장바구니·주문 기능이 모두 들어 있는 파일 |
| schema.sql | Supabase에 표 2개, 권한, 예시 상품 6개를 만드는 SQL |
| img/ | SVG 10개, PNG 11개와 이미지 설명서 |
| README.md | 이 시작 안내 |
| VERIFICATION.md | 점검 결과와 실제 연결 후 확인할 내용 |

이미지가 없어도 상품명 대체 표시와 장바구니 기능은 동작합니다. 제공한 디자인 그대로 사용하려면 index.html과 img 폴더를 함께 올리세요.
연결 값을 입력하기 전에는 상품 미리보기와 장바구니를 사용할 수 있고, 주문 저장 버튼은 꺼져 있습니다. 미리보기 장바구니와 실제 프로젝트 장바구니는 별도로 저장됩니다.

## 내가 할 일 — 5단계

1. Supabase에서 새 연습용 프로젝트를 만듭니다. 프로젝트의 `SQL Editor → New Query`에서 schema.sql 전체를 붙여 넣고 `Run`을 누릅니다. 이미 이번 파일로 만든 표에는 다시 실행해도 됩니다. 다른 작업에서 같은 이름의 표를 사용 중이라면 새 연습용 프로젝트에서 시작하세요.
2. 프로젝트의 `Connect`에서 프로젝트 URL과 Publishable 키를 복사합니다. 키를 따로 찾을 때는 `Settings → API Keys`를 확인합니다. Publishable 키를 권장하며 기존 anon 키도 지원합니다. secret 또는 service_role 키는 사용하지 마세요.
3. GitHub에서 `pet-shop`이라는 공개(`Public`) 저장소를 만듭니다. 압축파일을 푼 뒤 저장소의 `Add file → Upload files`에서 `index.html`과 `img` 폴더를 올립니다. 압축파일 자체를 올리지 마세요. index.html은 저장소 첫 화면에 보여야 하며 상위 폴더 안에 한 번 더 들어가면 안 됩니다. schema.sql과 안내 파일은 보관용으로 함께 올려도 됩니다.
4. GitHub에서 index.html을 열어 파일 편집으로 들어간 후, 맨 위 `SUPABASE_URL`과 `SUPABASE_KEY`의 따옴표 안만 2단계 값으로 바꾸고 변경 사항을 저장합니다. 편집·저장 버튼이 안내와 다르게 보이면 해당 화면 명칭은 확인 필요입니다. 두 값 외에는 바꾸지 않아도 됩니다.
5. 저장소의 `Settings → Pages`를 엽니다. `Build and deployment`의 `Source`는 `Deploy from a branch`, 브랜치는 `main`, 폴더는 `/(root)`로 정하고 `Save`를 누릅니다. 배포가 끝나면 이 화면에 표시되는 실제 주소로 접속합니다. 일반적인 주소 형식은 `https://사용자이름.github.io/pet-shop/`입니다. 예시 형식을 실제 배포 주소로 오해하지 마세요.

## 잘 되었는지 확인하는 방법 — 3가지

1. 공개 주소를 휴대폰에서 열어 상품 6개와 그림이 보이는지 확인합니다. Supabase의 `Table Editor`에서 상품 하나의 image_url을 빈 값으로 바꾸고 새로고침하면 색 배경에 상품명이 표시되어야 합니다. 원래 이미지 주소를 다시 넣으면 그림이 돌아옵니다.
2. 초록 세라믹 식기 2개와 말랑 삑삑이 장난감 1개를 담으면 합계는 44,500원입니다. 수량·삭제가 동작하고 같은 브라우저에서 새로고침한 뒤 장바구니가 남아 있는지 확인합니다.
3. 이름 `연습손님`, 연락처 `010-0000-0000`으로 한 번 주문합니다. 완료 안내 후 Supabase `Table Editor`에서 orders 표에 주문 한 행이 생겼는지 프로젝트 관리자로 확인합니다. 이름·숫자 연락처·items·total·created_at을 확인합니다. SQL을 다시 실행해도 상품 6개가 중복되지 않고 기존 주문이 남아 있어야 합니다. 관리자가 대시보드에서 주문을 보는 것은 방문자에게 주문 조회 권한을 주는 것과 다릅니다.

## 나중에 수정할 곳

| 바꾸고 싶은 것 | 수정 위치 |
| --- | --- |
| 프로젝트 연결 | index.html 맨 위 두 줄 |
| 가게 색상 | index.html의 `[수정 1]`과 `:root` 색상 값 |
| 가게 이름·로고 | `[수정 2]`, 문서 제목·바닥글, img/logo-mark.svg |
| 첫 화면 문구·그림 | `[수정 3]`, img/hero-pets.png |
| 실제 상품명·가격·설명 | Supabase Table Editor의 products 표 |
| 상품 판매 여부 | products.is_active: true=표시, false=판매 중단 |
| 상품 그림 | products.image_url 또는 img의 해당 그림 파일 |
| 연결 전 미리보기 상품 | `[수정 4]`의 PREVIEW_PRODUCTS |
| 장바구니·주문 처리 | 파일 아래 script의 renderCart / submit 처리 |
| SVG 그림 색·도형 | 각 SVG 파일 안의 한글 주석 |

상품을 새로 추가할 때 id는 겹치지 않는 짧은 영문 이름으로 정합니다. dog-로 시작하면 강아지, cat-로 시작하면 고양이, 그 외는 함께 써요로 분류됩니다. 예: dog-bed. 이름·가격·설명·이미지는 표에서 직접 수정합니다. SQL 재실행은 이미 있는 상품을 덮어쓰지 않으므로, 실제 상품을 수정하려면 표에서 수정하세요.

이미지 주소에는 `./img/파일명.svg`, `./img/파일명.png` 같은 상대 주소 또는 `https://`로 시작하는 공개 이미지 주소를 쓸 수 있습니다. 이미지 주소를 비워 두거나 파일이 열리지 않으면 상품명으로 대체합니다. 상품명과 설명은 HTML로 실행되지 않도록 처리했습니다.

## 주문 저장 방식과 권한

- products: 방문자는 조회만 가능합니다. is_active=true인 상품만 화면에 표시합니다.
- orders: 방문자는 추가만 가능합니다. 주문 조회·수정·삭제 정책은 없습니다.
- 두 표 모두 RLS가 켜져 있습니다. 표 접근 권한도 함께 제한합니다.
- 공개 Publishable/anon 키만 사용하며, 브라우저에서는 관리자 키를 쓰지 않습니다.
- 주문은 insert만 합니다. 뒤에 select를 붙이지 않습니다. 성공 안내는 전송한 내용을 이용합니다.
- 주문 직전에는 products만 다시 읽어 가격과 판매 여부 변경을 확인합니다.
- 브라우저 저장에는 상품 id와 수량만 들어갑니다. 이름·연락처는 브라우저 저장에 넣지 않고 주문할 때 전송합니다.
- 주문 시각은 데이터베이스에서 기록됩니다. 대시보드 시간대 표시 설정에 따라 표시 시간이 달라질 수 있습니다.
- 전송 중에는 중복 클릭을 막습니다. 통신이 끊기면 저장 여부가 불명확할 수 있으므로, 관리자 화면에서 확인한 뒤 다시 보내세요.

## 오류가 나면

| 화면·현상 | 확인할 것 |
| --- | --- |
| 미리보기 안내가 계속 나옴 | 맨 위 두 값 모두 바꿨는지, 저장·배포가 끝났는지 확인 |
| 상품을 불러오지 못함 | 같은 프로젝트의 URL·공개 키인지, SQL 실행 성공 여부, 프로젝트가 사용 가능한 상태인지 확인 |
| 표를 찾을 수 없음 | SQL을 실행한 프로젝트와 연결한 프로젝트가 같은지 확인. Data API에서 public 표 접근이 켜져 있는지도 확인. 세부 메뉴 배치는 계정 화면에 따라 확인 필요 |
| 주문 저장 권한 오류 | schema.sql 전체를 실행했는지 확인. orders 조회 정책을 추가하지 말 것 |
| 그림이 모두 상품명으로 표시됨 | img 폴더 위치, 파일명 대소문자, image_url 주소를 확인 |
| GitHub 공개 주소가 404 | index.html이 저장소 첫 화면에 있는지, Pages 브랜치·폴더 설정과 배포 상태 확인 |
| 새로고침 후 장바구니가 비어 있음 | 다른 브라우저·시크릿 모드·사이트 저장 차단 여부 확인. 프로젝트 URL을 바꾸면 별도 장바구니 사용 |

## 연습용 범위

이번 구조는 누구나 연습 주문을 추가할 수 있습니다. 최종 가격을 서버에서 다시 계산하는 기능, 스팸 주문 차단, 주문 관리자 화면은 포함하지 않았습니다. 실제 판매를 시작하려면 이 부분과 적합한 호스팅을 추가해야 합니다.

GitHub 공식 안내는 Pages를 온라인 사업·전자상거래 운영용 무료 호스팅으로 허용하지 않습니다. 이 예제는 실제 판매 없는 학습용으로 사용하세요.

## 공식 문서 — 2026년 12월 9일 확인

- Supabase 공개 키와 찾는 위치: https://supabase.com/docs/guides/getting-started/api-keys
- Supabase SQL Editor: https://supabase.com/docs/guides/database/functions
- Supabase v2 CDN: https://supabase.com/docs/reference/javascript/installing
- Supabase insert 응답: https://supabase.com/docs/reference/javascript/insert
- Supabase RLS: https://supabase.com/docs/guides/database/postgres/row-level-security
- GitHub 브라우저 파일 업로드: https://docs.github.com/en/repositories/working-with-files/managing-files/adding-a-file-to-a-repository
- GitHub Pages 배포 설정: https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site
- GitHub Pages 이용 제한: https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits
