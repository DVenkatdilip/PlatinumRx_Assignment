-- Q1: Last booked room per user
SELECT user_id, room_no
FROM bookings
WHERE (user_id, booking_date) IN (
    SELECT user_id, MAX(booking_date)
    FROM bookings
    GROUP BY user_id
);

-- Q2: Total billing in Nov 2021
SELECT booking_id,
SUM(item_quantity * item_rate) AS total_bill
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(bill_date)=11 AND YEAR(bill_date)=2021
GROUP BY booking_id;

-- Q3: Bills > 1000 (Oct 2021)
SELECT bill_id,
SUM(item_quantity * item_rate) AS total
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE MONTH(bill_date)=10 AND YEAR(bill_date)=2021
GROUP BY bill_id
HAVING total > 1000;