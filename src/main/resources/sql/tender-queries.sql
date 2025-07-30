
-- searchByTitleAndStatus
SELECT t.*
FROM tenders t
JOIN tender_status s ON t.status_id = s.id
WHERE ('serveur' IS NULL OR LOWER(t.title) LIKE LOWER('%serveur%'))
  AND ('Publié' IS NULL OR LOWER(s.name) = LOWER('Publié'));

SELECT t.* 
FROM tenders t
JOIN tender_status s ON t.status_id = s.id
WHERE LOWER(t.title) LIKE '%serveur%' 
AND LOWER(s.name)= 'publié';


-- searchTendersByDateRange
SELECT *
FROM tenders
WHERE publication_date BETWEEN '2025-07-01' AND '2025-07-31';



