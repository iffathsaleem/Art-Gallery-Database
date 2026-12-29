-- 1. Cubist paintings
SELECT painting_id, title FROM painting WHERE artistic_style = 'Cubism';

-- 2. Loans returned by the end of 2022
SELECT * FROM loaned_painting WHERE returned_date <= '2022-12-31';

-- 3. Artists born by the end of 1700
SELECT * FROM artist WHERE date_of_birth <= '1700-12-31';

-- 4. Permanent works in storage
SELECT * FROM permanent_painting WHERE lower(display_status) = 'storage';

-- 5. Renaissance paintings
SELECT * FROM painting WHERE artistic_style IN ('Renaissance', 'High Renaissance');

-- 6. Exhibitions starting in 2023
SELECT * FROM exhibition WHERE start_date >= '2023-01-01' AND start_date < '2024-01-01';

-- 7. Artists born in the Netherlands or Spain
SELECT * FROM artist WHERE country_of_birth IN ('Netherlands', 'Spain');

-- 8. Paintings listing oil as a material
SELECT * FROM painting WHERE material LIKE '%oil%';

-- 9. Exhibition links for the selected painting IDs
SELECT p.painting_id, p.title, pe.exhibition_id
FROM painting AS p
LEFT JOIN painting_exhibition AS pe ON p.painting_id = pe.painting_id
WHERE p.painting_id LIKE '%1000%' OR p.painting_id LIKE '%3000%';

-- 10. Paintings and their loan records, including works without a loan
SELECT p.painting_id, p.title, l.lender, l.lendee, l.borrowed_date, l.returned_date
FROM painting AS p
LEFT JOIN loaned_painting AS l ON p.painting_id = l.painting_id;
