USE hotel_data;

SELECT users.user_id, bookings.room_no
FROM users INNER JOIN bookings 
ON users.user_id=bookings.user_id
ORDER BY bookings.booking_DATE DESC 
LIMIT 1;

SELECT bookings.booking_id,SUM(booking_commercials.item_quantity*items.item_rate) AS total_bill 
FROM bookings JOIN booking_commercials ON bookings.booking_id=booking_commercials.booking_id 
JOIN items ON booking_commercials.item_id=items.item_id
WHERE MONTH(bookings.booking_date)=11  AND YEAR(bookings.booking_date)=2021
GROUP BY bookings.booking_id;

SELECT booking_commercials.bill_id,SUM(booking_commercials.item_quantity*items.item_rate) AS total_bill 
FROM bookings JOIN booking_commercials ON bookings.booking_id=booking_commercials.booking_id 
JOIN items ON booking_commercials.item_id=items.item_id
WHERE MONTH(bookings.booking_date)=10  AND YEAR(bookings.booking_date)=2021
GROUP BY booking_commercials.bill_id
HAVING total_bill>1000;



SELECT MONTH(bookings.booking_date) AS month_name,MAX(booking_commercials.item_quantity) AS most_ordered_item,MIN(booking_commercials.item_quantity) AS least_ordered_item 
FROM booking_commercials JOIN bookings
ON booking_commercials.booking_id=bookings.booking_id
GROUP BY MONTH(bookings.booking_date),YEAR(bookings.booking_date);

SELECT 
    month_name,
    total_bill
FROM (
    -- Calculate total bill per booking per month
    SELECT 
        MONTH(b.booking_date) AS month_name,
        b.booking_id,
        SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM bookings b
    JOIN booking_commercials bc ON b.booking_id = bc.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(b.booking_date) = 2021
    GROUP BY MONTH(b.booking_date), b.booking_id
) AS monthly_bills
WHERE total_bill < (
    -- Get the highest total bill of that month
    SELECT MAX(total_bill)
    FROM (
        SELECT 
            SUM(bc.item_quantity * i.item_rate) AS total_bill
        FROM bookings b
        JOIN booking_commercials bc ON b.booking_id = bc.booking_id
        JOIN items i ON bc.item_id = i.item_id
        WHERE YEAR(b.booking_date) = 2021
          AND MONTH(b.booking_date) = monthly_bills.month_name
        GROUP BY b.booking_id
    ) AS inner_max
)
ORDER BY month_name, total_bill DESC;