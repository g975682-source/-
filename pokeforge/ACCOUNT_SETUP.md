# 아이디·비밀번호 로그인 서버 설정 (Supabase, 무료)

PokeForge는 정적 사이트(GitHub Pages)라서 계정을 저장할 서버가 따로 필요합니다.
**Supabase**(무료 플랜)를 쓰면 서버를 직접 만들지 않아도 회원가입·로그인·기록 저장이 됩니다.
비밀번호는 Supabase가 안전하게 해시해서 보관하고, 게임에는 저장되지 않습니다.

## 1. 프로젝트 만들기
1. https://supabase.com 에서 가입(GitHub 로그인 가능) → **New project**
2. 이름은 아무거나, Region은 가까운 곳(예: Northeast Asia / Seoul), 데이터베이스 비밀번호는 아무거나 설정
3. **Data access**: `Enable Data API`는 켜 두고(필수), 나머지 두 개(`Grant API access…`, `Enable RLS…`)는 켜도 되고 꺼도 됩니다. `schema.sql`이 필요한 권한과 보안을 직접 설정합니다.
4. **Create new project**

## 2. 이메일 확인 끄기 (중요)
아이디를 가짜 이메일(`아이디@pokeforge-game.app`)로 바꿔서 쓰기 때문에 이메일 확인을 꺼야 합니다.

**Authentication → Providers → Email** (또는 Sign In / Providers)에서
- **Confirm email** 을 **끄기(OFF)** 후 Save

## 3. 테이블 만들기
**SQL Editor → New query** 에 `schema.sql` 내용을 붙여넣고 **Run**

## 4. 값 두 개 복사하기
**Project Settings → API** (또는 Data API)에서
- **Project URL**
- **anon public** 키 (`service_role` 키가 아닙니다!)

## 5. 게임에 넣기
`pokeforge/config.js`의 `supabaseUrl`, `supabaseAnonKey`에 붙여넣고 커밋·푸시하면 끝입니다.
(채팅으로 두 값을 알려 주면 대신 넣어 드릴 수도 있어요. anon 키는 공개되어도 되는 키입니다.)

## 동작 방식
- 가입: 아이디(영문 소문자·숫자·`_` 4~20자) + 비밀번호(8자 이상)
- 기록은 행동 후 약 4초 뒤 자동 저장되고, 다른 기기에서 같은 아이디로 로그인하면 이어집니다.
- 충돌하면 더 최근 기록을 쓰고, 덮어쓰기 전에 이 기기의 기록을 한 번 백업합니다.
- 보안: `saves` 테이블은 행 단위 보안(RLS)으로 본인 기록만 읽고 쓸 수 있습니다.

## 알아둘 점
- 이메일이 없어서 **비밀번호 찾기는 불가능**합니다. 게임 안의 "백업 코드"를 따로 보관하면 안전합니다.
- 가입 때 "이메일이 올바르지 않다"는 오류가 나면 `index.html`의 `MAIL_DOMAIN` 값을 다른 도메인으로 바꾸세요.
- 무료 플랜은 7일간 접속이 없으면 프로젝트가 일시 중지될 수 있습니다(대시보드에서 다시 켤 수 있어요).
