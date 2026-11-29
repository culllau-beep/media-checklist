# 미디어팀 체크리스트

일정별 담당자(정/부)와 진행 단계(기획 · 진행 · 수정 · 완성)를 체크박스로 관리하는 페이지입니다.
Supabase에 저장되어 모든 팀원 화면에 실시간으로 반영됩니다.

## 배포 순서

### 1. Supabase 설정
1. [supabase.com](https://supabase.com) 에서 새 프로젝트 생성
2. 왼쪽 메뉴 **SQL Editor** → `schema.sql` 내용 전체 붙여넣기 → **Run**
3. **Project Settings → API** 에서 `Project URL` 과 `anon public` 키 복사
4. `index.html` 상단의 두 값에 붙여넣기

```js
const SUPABASE_URL = 'https://xxxx.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOi...';
```

### 2. GitHub Pages 배포
1. GitHub에 새 저장소 생성 후 이 폴더를 push
2. 저장소 **Settings → Pages** → Source: `Deploy from a branch`, Branch: `main` / `(root)` → Save
3. 1~2분 뒤 `https://<아이디>.github.io/<저장소명>/` 에서 접속

## 참고
- 페이지 오른쪽 위에 **● 실시간 연결됨** 이 보이면 정상입니다.
- 키를 비워두면 **로컬 모드**로 동작합니다. 내용이 그 브라우저에만 저장되므로 테스트용으로만 쓰세요.
- 완전 공개 구조라서 링크를 아는 사람은 누구나 수정할 수 있습니다. 링크는 팀 안에서만 공유하세요.
- 진행 단계를 바꾸려면 `index.html` 의 `STAGES` 와 `schema.sql` 의 컬럼을 함께 수정하세요.
