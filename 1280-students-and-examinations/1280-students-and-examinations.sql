SELECT 
    s.student_id,
    s.student_name,
    sd.subject_name,
    COUNT(e.student_id) AS attended_exams 
FROM Students s
CROSS JOIN Subjects sd
LEFT JOIN Examinations e
    ON e.student_id = s.student_id 
    AND sd.subject_name = e.subject_name
GROUP BY 
    s.student_id,
    s.student_name,
    sd.subject_name
ORDER BY 
    s.student_id, 
    s.student_name;