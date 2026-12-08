DROP POLICY IF EXISTS "Visitors can submit enquiries" ON public.project_enquiries;
CREATE POLICY "Visitors can submit valid enquiries" ON public.project_enquiries
FOR INSERT TO anon, authenticated
WITH CHECK (
  enquiry_type IN ('marine_lighting','marine_refit','experience_villa','experience_architecture','experience_hospitality')
  AND char_length(btrim(name)) BETWEEN 1 AND 120
  AND char_length(email) BETWEEN 3 AND 255
  AND email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$'
  AND char_length(btrim(message)) BETWEEN 1 AND 4000
  AND (company IS NULL OR char_length(company) <= 160)
  AND (location IS NULL OR char_length(location) <= 160)
  AND (timeframe IS NULL OR char_length(timeframe) <= 120)
  AND (source_page IS NULL OR char_length(source_page) <= 255)
);