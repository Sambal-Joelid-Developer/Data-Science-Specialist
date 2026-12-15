SELECT
    table_name,
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name IN (
      'daily_stock_reports',
      'daily_stock_items',
      'branches',
      'menus'
  )
ORDER BY table_name, ordinal_position;

SELECT status, COUNT(*) AS jumlah_laporan
FROM daily_stock_reports
GROUP BY status
ORDER BY status;

SELECT
    tc.table_name,
    kcu.column_name,
    ccu.table_name AS foreign_table_name,
    ccu.column_name AS foreign_column_name
FROM information_schema.table_constraints AS tc
JOIN information_schema.key_column_usage AS kcu
  ON tc.constraint_name = kcu.constraint_name
 AND tc.table_schema = kcu.table_schema
JOIN information_schema.constraint_column_usage AS ccu
  ON ccu.constraint_name = tc.constraint_name
 AND ccu.table_schema = tc.table_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
  AND tc.table_schema = 'public'
  AND tc.table_name IN ('daily_stock_reports', 'daily_stock_items')
ORDER BY tc.table_name, kcu.column_name;
