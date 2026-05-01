WITH users_parsed AS (
   --приведення до єдиного формату дати signup_datetime з таблиці cohort_users_raw
    SELECT 
        u.user_id,
       u.promo_signup_flag,
        CASE 
            --Позбуваємось зайвих пробілів, відокремлюємо лише дату, замінюємо делімітери, 
--            приводимо до шаблону YYYY-MM-DD за допомогою регулярного виразу
           WHEN regexp_replace(trim(u.signup_datetime), '[./]', '-', 'g') ~ '^\d{1,2}-\d{1,2}-\d{2}( |$)' 
            THEN 
                TO_TIMESTAMP(
                    regexp_replace(
                        regexp_replace(trim(u.signup_datetime), '[./]', '-', 'g'), 
                        '^(\d{1,2})-(\d{1,2})-(\d{2})( |$)', 
                        '\1-\2-20\3\4' 
                    ),
                    'DD-MM-YYYY HH24:MI' 
                )
            ELSE 
                TO_TIMESTAMP(
                    regexp_replace(trim(u.signup_datetime), '[./]', '-', 'g'), 
                    'DD-MM-YYYY HH24:MI' 
                )
        END AS signup_timestamp
    FROM cohort_users_raw u
),
events_parsed AS (
    --приведення до єдиного формату event_datetime з таблиці cohort_events_raw
    SELECT 
        e.user_id,
        e.event_type,
        CASE 
            -- Виконуємо аналогічну логіку очищення дати для подій
             WHEN regexp_replace(trim(e.event_datetime), '[./]', '-', 'g') ~ '^\d{1,2}-\d{1,2}-\d{2}( |$)' 
				THEN 
               	 TO_TIMESTAMP(
                    regexp_replace(
                        regexp_replace(trim(e.event_datetime), '[./]', '-', 'g'),
                        '^(\d{1,2})-(\d{1,2})-(\d{2})( |$)',
                        '\1-\2-20\3\4'
                    ),
                    'DD-MM-YYYY HH24:MI'
                )
           ELSE 
                TO_TIMESTAMP(
                    regexp_replace(trim(e.event_datetime), '[./]', '-', 'g'),
                    'DD-MM-YYYY HH24:MI'
                )
        END AS event_ts
    FROM cohort_events_raw e
),
user_activity AS (
    SELECT 
     	up.user_id,
     	ep.event_type,
        up.promo_signup_flag,
        -- Форматуємо дати у рік-місяць для визначення когорт
        DATE_TRUNC('month', up.signup_timestamp)::date AS cohort_month,
        DATE_TRUNC('month', ep.event_ts)::date AS activity_month_date,
        --Знаходимо різницю в місяцях (month_offset) для події та реєстрації, що вказує на стаж користувача в компанії
        ((EXTRACT(YEAR FROM ep.event_ts) - EXTRACT(YEAR FROM up.signup_timestamp)) * 12
		+ (EXTRACT(MONTH FROM ep.event_ts) - EXTRACT(MONTH FROM up.signup_timestamp))) AS month_offset
    FROM users_parsed up 
    JOIN events_parsed ep ON  up.user_id = ep.user_id
    WHERE 
        up.signup_timestamp IS NOT NULL    -- Прибраємо відсутню дату реєстрації  
        AND ep.event_ts IS NOT NULL 	-- Прибраємо події з відсутньою датою
        AND ep.event_type IS NOT NULL    -- Прибраємо event_type NULL        
        AND ep.event_type != 'test_event' -- Прибраємо тестові події
)
SELECT 
    promo_signup_flag,
    cohort_month,
    month_offset,
    COUNT(DISTINCT user_id) AS user_total
FROM user_activity
WHERE activity_month_date BETWEEN '2025-01-01' AND '2025-06-01' -- обмежуємо період спостереження
GROUP BY 1, 2, 3
ORDER BY 1, 2, 3;

