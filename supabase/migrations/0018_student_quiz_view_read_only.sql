-- [보안] 학생이 student_quiz_questions 뷰를 통해 문항을 수정·삭제할 수 있던 문제를 막는다.
-- 0014의 뷰는 단일 테이블 뷰라 Postgres가 자동으로 쓰기를 허용하고, 정의자 권한이라 quiz_questions의
-- RLS(교사 전용)도 적용되지 않는다. Supabase는 public 스키마의 새 뷰에 anon/authenticated 쓰기 권한까지
-- 기본으로 주므로, SELECT만 grant한 것으로는 부족하다. 권한을 모두 회수하고 조회만 다시 허용한다.
--
-- 뷰를 drop 후 다시 만들면 기본 권한이 되살아나므로 이 두 문장을 함께 다시 실행해야 한다.

revoke all on public.student_quiz_questions from anon, authenticated;
grant select on public.student_quiz_questions to authenticated;
