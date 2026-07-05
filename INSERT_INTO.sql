INSERT INTO job_applied(
    job_id,
    application_sent_date,
    custom_resume,
    resume_file_name,
    cover_letter_sent,
    cover_letter_file_name,
    status
)
VALUES (
    1,
    '2026-06-20',
     FALSE,
     'Vijay_Resume.docx',
     TRUE,
        'Vijay_Cover_Letter.docx',
        'Applied'),
        (2,
        '2026-06-21',
        TRUE,
        'Ajay_Resume.docx',
        FALSE,
        NULL,
        'Applied'),
        (3,
        '2026-06-22',
        TRUE,
        'Priya_Resume.docx',
        TRUE,
        'Priya_Cover_Letter.docx',
        'Applied');

SELECT *
FROM job_applied;