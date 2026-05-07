SELECT s.student_id, s.full_name
FROM Students s
WHERE NOT EXISTS (
    SELECT 1 
    FROM Payments p 
    WHERE p.student_id = s.id 
      AND p.payment_year = 2024
);