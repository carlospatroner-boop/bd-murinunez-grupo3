-- Cantidad de claves y restricciones de cada tabla
SELECT conrelid::regclass AS tabla,
       COUNT(*) FILTER (WHERE contype = 'p') AS claves_primarias,
       COUNT(*) FILTER (WHERE contype = 'f') AS claves_foraneas,
       COUNT(*) FILTER (WHERE contype = 'u') AS restricciones_unique,
       COUNT(*) FILTER (WHERE contype = 'c') AS restricciones_check
FROM pg_constraint
WHERE connamespace = 'public'::regnamespace
GROUP BY conrelid
ORDER BY conrelid::regclass::text;
