-- Study Space · Year 2 Engineering — Supabase `course_folders` Setup
-- Run this once in your Supabase SQL Editor (same `course_folders` table used by Year 1).
-- Only authenticated & unlocked users can read these links when RLS matches Year 1.

INSERT INTO public.course_folders (course_id, folder_id, label)
VALUES
  ('che257', '1AjWcO0ttXZlDwvk--gwO7l2Chf_KhFBv', 'CHE 257 Course Resources & Past Papers (PDFs)'),
  ('che251', '1xIFky3twJss0FnUFyLCsn8W77aiWGZ78', 'CHE 251 Course Resources & Past Papers (PDFs)'),
  ('math251', '1H2kussb0WEQeAcUQOVjUQXVmBo7iuMMs', 'MATH 251 Course Resources & Past Papers (PDFs)'),
  ('che261', '1lUa3AUrc3xIF716WPOUgPat5vMyAwwK4', 'CHE 261 Course Resources & Past Papers (PDFs)'),
  ('che255', '10-QBfT0dn2ic6Itii-qqwxugeRhXluLB', 'CHE 255 Course Resources & Past Papers (PDFs)'),
  ('pce253', '1qBft6H6vLq7cP3qWiy_rI5EkHe4ibIFb', 'PCE 253 Course Resources & Past Papers (PDFs)'),
  ('che253', '19k_Mxg--a6p10lXE2zaFC-hC8GMnW6NC', 'CHE 253 Course Resources & Past Papers (PDFs)'),
  ('ceng291', '1dxOLrTcKIXk2TrH08jQeIv1hdMiGg3_3', 'CENG 291 Course Resources & Past Papers (PDFs)'),
  ('che256', '1USZGtiQYga2uxFAQtVY0qdUEv4rJbbBY', 'CHE 256 Course Resources & Past Papers (PDFs)'),
  ('che254', '1LhAOpCYU-I33pg5-rnGRDF2KZBCWVQwK', 'CHE 254 Course Resources & Past Papers (PDFs)'),
  ('che252', '17Cv_9eaVtU6juoAZHE9f5mJoDzO4FYRD', 'CHE 252 Course Resources & Past Papers (PDFs)'),
  ('math252', '1cEGQCoQ77DjGLReAs-2eMzjTnAb3dvUN', 'MATH 252 Course Resources & Past Papers (PDFs)'),
  ('che250', '1Yba_V62XRDle2sa-OJ-TxdnlEHivG-Zi', 'CHE 250 Course Resources & Past Papers (PDFs)'),
  ('che258', '1GvpeXM_QudQ_KO_vkymUm-yijtapS5Ou', 'CHE 258 Course Resources & Past Papers (PDFs)'),
  ('chem280', '1YIjANp1so-2JtVPHEhR8vzSZf4IuebzN', 'CHEM 280 Course Resources & Past Papers (PDFs)')
ON CONFLICT (course_id) DO UPDATE SET
  folder_id = EXCLUDED.folder_id,
  label = EXCLUDED.label;

-- Verify all 15 Year 2 folders loaded:
SELECT course_id, folder_id, label FROM public.course_folders
WHERE course_id IN ('che257', 'che251', 'math251', 'che261', 'che255', 'pce253', 'che253', 'ceng291', 'che256', 'che254', 'che252', 'math252', 'che250', 'che258', 'chem280')
ORDER BY course_id;
