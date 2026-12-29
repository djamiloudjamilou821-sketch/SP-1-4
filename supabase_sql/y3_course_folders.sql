-- Study Space · Year 3 Engineering — Supabase `course_folders` Setup
-- Run this in your Supabase SQL Editor (same `course_folders` table used by Years 1 & 2).
-- Uses your own personal Google Drive folder IDs under PAST QUESTIONS Y3.

INSERT INTO public.course_folders (course_id, folder_id, label)
VALUES
  ('pce351', '17dkmYbmzNYokYyn3urQIhkv4SNYdv2do', 'PCE 351 Course Resources & Past Papers (PDFs)'),
  ('pce357', '16BvJVeac9JrN9GD4O8bq5Rneh2zkiom8', 'PCE 357 Course Resources & Past Papers (PDFs)'),
  ('pce359', '1MVVrFeT_y6SZN6c_647Lui_7SGeJWBlC', 'PCE 359 Course Resources & Past Papers (PDFs)'),
  ('pce355', '1btMf5y4DmfXATL__3J7YsQAvdpMeUIE8', 'PCE 355 Course Resources & Past Papers (PDFs)'),
  ('che357', '1kn-ZSa1URrnFvgH4dLkIojr4dXHvVtl1', 'CHE 357 Course Resources & Past Papers (PDFs)'),
  ('che363', '1XoihBJ51xpTUA2YTQMUiLAfkcJJSuJt4', 'CHE 363 Course Resources & Past Papers (PDFs)'),
  ('econ183', '1qQnMQAMQGVf35V0akkMzCS4V6qw85uD5', 'ECON 183 Course Resources & Past Papers (PDFs)'),
  ('fc181', '1JP_mpzSIikNI7Twhzu29bslRFuH7Idth', 'FC 181 Course Resources & Past Papers (PDFs)'),
  ('pce352', '1A9Qpv9eiCgPgkgyzK36Y6eFBd7U1-eKb', 'PCE 352 Course Resources & Past Papers (PDFs)'),
  ('che352', '1gAbcxebvMsFioyoNfckdqQVFR3hEUOGY', 'CHE 352 Course Resources & Past Papers (PDFs)'),
  ('che354', '1VAw9UhMZ-vxjeJidMHk62U_Xxq-1wCcP', 'CHE 354 Course Resources & Past Papers (PDFs)'),
  ('che358', '1v6V0aTyt12qpLf7EIlAEOlAfHV3f5Gwk', 'CHE 358 Course Resources & Past Papers (PDFs)'),
  ('pete354', '1KFRPV7bsFFRL-4LgNYMLSBX3gxPtuBXI', 'PETE 354 Course Resources & Past Papers (PDFs)'),
  ('pete450', '1mwfzSS6OzQEvDokFYpMHHIXRgoa6QZgF', 'PETE 450 Course Resources & Past Papers (PDFs)'),
  ('che370', '1bEFfaV3I4g9fnNH5rtn7xEu55TfKIXwl', 'CHE 370 Course Resources & Past Papers (PDFs)'),
  ('pce362', '17aA0OjlA3OX4egmh3f6GJ4Cjzt89jLpJ', 'PCE 362 Course Resources & Past Papers (PDFs)'),
  ('che366', '1clZwW_0lTKFskEYcc-9TsVNGbNa22bJA', 'CHE 366 Course Resources & Past Papers (PDFs)')
ON CONFLICT (course_id) DO UPDATE SET
  folder_id = EXCLUDED.folder_id,
  label = EXCLUDED.label;
