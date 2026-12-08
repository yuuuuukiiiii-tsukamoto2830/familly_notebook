-- 追加の権限設定：SQL Editorで実行してください
grant usage on schema public to anon;
grant select, insert, update, delete on public.workouts to anon;
grant select, insert, update, delete on public.wishes to anon;
grant select, insert, update, delete on public.monthly_goals to anon;
grant select, insert, update, delete on public.monthly_reflections to anon;
grant select, insert, update, delete on public.todos to anon;
grant select, insert, update, delete on public.settings to anon;
grant usage, select on all sequences in schema public to anon;
