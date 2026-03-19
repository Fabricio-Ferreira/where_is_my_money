ALTER TABLE public.uploads
  DROP CONSTRAINT uploads_file_type_check,
  ADD CONSTRAINT uploads_file_type_check
    CHECK (file_type IN ('csv', 'pdf', 'ofx'));
