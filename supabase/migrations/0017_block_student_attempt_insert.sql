-- [보안] 학생이 풀이 기록을 위조할 수 있던 문제를 막는다.
-- 0006의 quiz_attempts_insert 정책은 본인·수강 여부만 검사하고 is_correct는 검사하지 않아, 학생이 자기
-- 세션 + 공개 anon 키로 "정답" 풀이를 직접 INSERT할 수 있었다. 정오답은 서버만 판정하므로 학생 INSERT를
-- 없애고, /api/quiz/answer가 권한 검증 뒤 service-role로 기록한다.
--
-- [적용 순서] 반드시 service-role로 저장하는 코드를 먼저 배포한 뒤 이 마이그레이션을 적용한다.
-- 이전 코드는 학생 세션으로 INSERT하고 오류를 확인하지 않아, 순서가 바뀌면 풀이가 조용히 사라진다.
-- 같은 이유로, 적용 후 이전 코드로 롤백하려면 이 정책을 먼저 복구해야 한다.

drop policy if exists quiz_attempts_insert on public.quiz_attempts;
