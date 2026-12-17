-- 미디어팀 체크리스트 테이블
-- Supabase 대시보드 > SQL Editor 에 전체를 붙여넣고 Run 하세요. (한 번만 실행)

create table if not exists public.tasks (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  main text not null default '',      -- 정 (주담당)
  sub text not null default '',       -- 부 (보조)
  due date,                           -- 날짜 / 마감
  due_note text not null default '',  -- 날짜 메모
  plan boolean not null default false,      -- 기획
  progress boolean not null default false,  -- 진행
  revise boolean not null default false,    -- 수정
  done boolean not null default false,      -- 완성
  created_at timestamptz not null default now()
);

-- 완전 공개: 링크를 아는 누구나 조회/추가/수정/삭제 가능
alter table public.tasks enable row level security;

create policy "public select" on public.tasks for select to anon using (true);
create policy "public insert" on public.tasks for insert to anon with check (true);
create policy "public update" on public.tasks for update to anon using (true) with check (true);
create policy "public delete" on public.tasks for delete to anon using (true);

grant select, insert, update, delete on public.tasks to anon;

-- 실시간 동기화 켜기
alter publication supabase_realtime add table public.tasks;

-- 초기 일정 (2026-12-18 백업 기준, created_at 을 1초씩 늘려 등록 순서 유지)
insert into public.tasks (title, main, sub, due, due_note, plan, progress, revise, done, created_at) values
  ('찬양의 밤 오프닝 영상', '이정훈b', '김해성b', '2026-12-05', '', true, true, true, true, now() + interval '1 second'),
  ('찬양의 밤 중간영상', '심희현s', '남은솔s', '2026-12-05', '', true, true, true, true, now() + interval '2 seconds'),
  ('연간계획표', '박시은s', '', '2026-12-31', '12월 내 마무리', false, false, false, false, now() + interval '3 seconds'),
  ('임원수첩 사진 (주소록 사진 · 요청자)', '심희현s', '촬영 : 김해성b', null, '', true, true, true, false, now() + interval '4 seconds'),
  ('성도교제밤 오프닝 영상', '박민빛s', '김문기b', '2026-12-20', '토요일까지 (기획)', true, true, true, false, now() + interval '5 seconds'),
  ('성도교제밤 중간영상', '남은솔s', '김해성b', '2026-12-20', '', true, true, true, false, now() + interval '6 seconds'),
  ('성도교제밤 포토존 운영 계획안 (디자인)', '심희현s', '', '2026-12-24', '', true, true, true, false, now() + interval '7 seconds'),
  ('전체임원수련회 사진 촬영', '김해성b', '김문기b', '2026-12-26', '', false, false, false, false, now() + interval '8 seconds'),
  ('모두회 기사 작성', '남은솔s', '박수인b', '2026-12-27', '', false, false, false, false, now() + interval '9 seconds'),
  ('갈릴리 학교 졸업식 사진 촬영 및 기사', '박수인b', '김문기b', '2026-12-27', '', false, false, false, false, now() + interval '10 seconds'),
  ('1월 대전도집회 홍보영상', '김문기b', '박수인b', '2026-12-31', '12월 내 마무리', false, false, false, false, now() + interval '11 seconds'),
  ('1월 대전도집회 포스터', '', '', '2026-12-31', '12월 내 마무리', true, true, true, false, now() + interval '12 seconds'),
  ('찬양의밤 출력물', '박시은', '', '2026-11-29', '', true, true, true, true, now() + interval '13 seconds'),
  ('11,25구역 구역집회 포스터', '', '', '2026-12-26', '', true, true, true, false, now() + interval '14 seconds'),
  ('찬양의밤 포토존 운영', '남은솔s', '박시은s', '2026-12-06', '', true, true, true, true, now() + interval '15 seconds'),
  ('2027 연간계획표 작성', '박시은', '', null, '12월 내 마무리', true, true, false, false, now() + interval '16 seconds');
