-- Study Space · Year 4 Engineering — Supabase `course_folders` Setup
-- Run this in your Supabase SQL Editor (same `course_folders` table used by Years 1–3).

INSERT INTO public.course_folders (course_id, folder_id, label)
VALUES
  -- Semester 1
  ('che451', '1-gBG74l7ziSaEfiFZOZsgrLHZpg5UjYi', 'CHE 451 Course Resources & Past Papers (PDFs)'),
  ('pce451', '1q9Cebj4I6WBEHUDDQ-5nIQd1giMog_uT', 'PCE 451 Course Resources & Past Papers (PDFs)'),
  ('pce457', '1Kbv1j1AiZjmtaXKut1K8Ld4BcKtFMgyu', 'PCE 457 Course Resources & Past Papers (PDFs)'),
  ('che455', '13YvbhErvsvtQVB_xcvvcyMawg3inmTF_', 'CHE 455 Course Resources & Past Papers (PDFs)'),
  ('pce455', '1K1DhRI3G7cPW1oMXY3_D6gxOon-YK3Tp', 'PCE 455 Course Resources & Past Papers (PDFs)'),
  ('pce461', '1Jh-xF13ntHrwGlXCOCP0ktYLkzqOZ-DC', 'PCE 461 Course Resources & Past Papers (PDFs)'),
  ('che463', '1o4oi0zQ4RF395buzq-G5LM7RbKp4sXXf', 'CHE 463 Course Resources & Past Papers (PDFs)'),
  ('che471', '1ylzHa7BM9ctZ6GDkWTIHpgnuT-WwHmFM', 'CHE 471 Course Resources & Past Papers (PDFs)'),
  ('che461', '1SlOUT7Yi_UAAVi9GeaaXVYMupGlBE_rv', 'CHE 461 Course Resources & Past Papers (PDFs)'),
  -- Semester 2
  ('pce450', '12ShraiWgwN-xzGc6l4uPwevVywAeQP8j', 'PCE 450 Course Resources & Past Papers (PDFs)'),
  ('che470', '16XAputT-3PvsTBuFWUVVLo8vCv8HnIHj', 'CHE 470 Course Resources & Past Papers (PDFs)')
ON CONFLICT (course_id) DO UPDATE SET
  folder_id = EXCLUDED.folder_id,
  label = EXCLUDED.label;
