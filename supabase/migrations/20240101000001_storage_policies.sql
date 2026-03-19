-- Run this AFTER creating the "extracts" bucket in Dashboard > Storage.
-- Dashboard > Storage > New Bucket > name: "extracts", public: OFF

CREATE POLICY "Users can upload own extracts"
  ON storage.objects FOR INSERT
  WITH CHECK (
    bucket_id = 'extracts'
    AND auth.uid()::text = (string_to_array(name, '/'))[1]
  );

CREATE POLICY "Users can view own extracts"
  ON storage.objects FOR SELECT
  USING (
    bucket_id = 'extracts'
    AND auth.uid()::text = (string_to_array(name, '/'))[1]
  );

CREATE POLICY "Users can delete own extracts"
  ON storage.objects FOR DELETE
  USING (
    bucket_id = 'extracts'
    AND auth.uid()::text = (string_to_array(name, '/'))[1]
  );
