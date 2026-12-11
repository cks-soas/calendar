# CKS Events Calendar: GitHub Pages 설정 안내

이 폴더에는 파일이 두 개 있어요.

- `index.html`: 캘린더 웹페이지 (GitHub Pages에 올릴 파일)
- `setup.sql`: 행사를 저장할 데이터베이스 설정 (Supabase에서 한 번 실행)

**작동 방식**
- **보기:** 링크가 있는 누구나 달력을 볼 수 있어요.
- **입력·수정·삭제:** **Staff sign in**에서 스탭 공용 비밀번호를 넣은 사람만 할 수 있어요.

총 15~20분 정도 걸려요.

---

## 1단계: Supabase 만들기 (행사 저장소)

1. https://supabase.com 에 가입해요. GitHub 계정으로 로그인해도 돼요.
2. **New project**를 눌러요.
   - Name: `cks-calendar`
   - Database Password: 아무거나 정하고 따로 적어 두세요. 스탭 비밀번호와는 다른 거예요.
   - Region: **London (eu-west-2)**
3. 프로젝트가 만들어질 때까지 1~2분 기다려요.

## 2단계: 테이블 만들기

1. 왼쪽 메뉴에서 **SQL Editor**를 열어요.
2. `setup.sql` 내용을 전부 복사해서 붙여 넣고 **Run**을 눌러요.
3. "Success"가 나오면 끝이에요.

## 3단계: 스탭 공용 계정 만들기

1. 왼쪽 메뉴 **Authentication → Users → Add user → Create new user**로 가요.
2. 다음처럼 입력해요.
   - Email: `cks-staff@example.com`
     - 다른 주소를 써도 돼요. 이메일 형식이기만 하면 실제로 메일을 받는 주소일 필요는 없어요.
     - 다른 주소를 썼다면 5단계에서 `index.html`의 `staffEmail`도 똑같이 바꿔야 해요.
   - Password: **스탭들에게 알려 줄 공용 비밀번호** (12자 이상 권장)
   - **Auto Confirm User**를 반드시 체크해요.
3. **Create user**를 눌러요.

## 4단계: 아무나 가입하지 못하게 막기

1. **Authentication → Sign In / Providers**(또는 Settings)로 가요.
2. **Allow new users to sign up**을 **끄세요**.

이걸 끄지 않으면 외부 사람이 계정을 만들어 행사를 입력할 수 있어요.

## 5단계: index.html에 연결 정보 넣기

1. Supabase에서 **Project Settings → API**(또는 **API Keys**)로 가요.
2. 아래 두 가지를 복사해요.
   - **Project URL**: `https://xxxx.supabase.co` 형태
   - **anon public** 키, 또는 **Publishable key** (`sb_publishable_...`)
3. `index.html`을 메모장으로 열고, 스크립트 맨 위의 이 부분을 채워요.

```js
const CONFIG={
  supabaseUrl:'https://xxxx.supabase.co',
  supabaseKey:'여기에 anon 또는 publishable 키',
  staffEmail:'cks-staff@example.com'
};
```

> anon / publishable 키는 웹페이지에 공개돼도 괜찮게 설계된 키예요. 실제 권한은 `setup.sql`의 규칙이 지켜요.
> 하지만 **`service_role` 키나 `secret` 키는 절대 넣지 마세요.** 이 키가 공개되면 누구나 모든 데이터를 고칠 수 있어요.

## 6단계: GitHub Pages에 올리기

1. https://github.com 에 로그인하고, 오른쪽 위 **+ → New repository**를 눌러요.
   - Repository name: `cks-calendar`
   - **Public**을 선택해요. 무료 계정에서 Pages를 쓰려면 Public이어야 해요.
   - **Create repository**를 눌러요.
2. **uploading an existing file** 링크를 눌러 `index.html`을 끌어다 놓고, **Commit changes**를 눌러요.
   - `setup.sql`과 `README.md`는 올리지 않아도 돼요.
3. 저장소의 **Settings → Pages**로 가요.
   - Source: **Deploy from a branch**
   - Branch: **main**, 폴더 **/(root)** → **Save**
4. 1~2분 뒤 `https://<깃허브아이디>.github.io/cks-calendar/` 주소가 생겨요.

## 7단계: 확인하고 공유하기

1. 주소를 열고 **Staff sign in**에 공용 비밀번호를 넣어요.
2. **+ Add an event**로 테스트 행사를 하나 입력해요.
3. 다른 브라우저나 휴대폰에서도 그 행사가 보이는지 확인해요.
4. 스탭에게는 **주소와 비밀번호**를 따로 보내요. 비밀번호는 메일보다 Teams 메시지나 직접 전달하는 편이 좋아요.

---

## 알아 두면 좋은 것

- **저장소가 Public인 건 괜찮아요.** 소스 코드가 보여도 비밀번호는 코드에 들어 있지 않아서 안전해요.
- **달력을 스탭만 보게 하고 싶으면:** `setup.sql`의 `to anon, authenticated`를 `to authenticated`로 바꿔서 다시 실행하세요. 그러면 로그인하지 않은 사람에게는 빈 달력이 보여요.
- **비밀번호를 바꾸려면:** Supabase → Authentication → Users에서 그 계정을 선택하고 비밀번호를 재설정해요.
- **Supabase 무료 프로젝트는 일주일 동안 아무도 쓰지 않으면 일시정지돼요.** 그럴 때는 Supabase 대시보드에서 **Restore**를 누르면 다시 켜져요. 데이터는 그대로 남아 있어요.
- **행사 목록 백업:** Supabase → Table Editor → events → **Export to CSV**
- **학기·방학 기간 바꾸기:** Supabase → Table Editor → **periods** 표에서 직접 고치거나 줄을 추가해요. `kind`가 `term`이면 시작일과 종료일에 표시가 붙고, `break`이면 그 기간이 회색으로 칠해져요. 처음 설정은 `term-2027.sql`로 했어요.
