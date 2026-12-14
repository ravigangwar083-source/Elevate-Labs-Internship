-- WARNING: This setup script drops and recreates its four dataset tables.
-- Run on a fresh practice schema, or execute analysis statements individually.

CREATE DATABASE IF NOT EXISTS restaurant_analysis;
USE restaurant_analysis;

DROP TABLE IF EXISTS restaurant_bills;
DROP TABLE IF EXISTS guest_profiles;
DROP TABLE IF EXISTS meal_times;
DROP TABLE IF EXISTS weekdays;

CREATE TABLE weekdays (
    day_id INT PRIMARY KEY,
    day_name VARCHAR(12)
);
INSERT INTO weekdays (day_id, day_name) VALUES
(1, 'Thur'),
(2, 'Fri'),
(3, 'Sat'),
(4, 'Sun'),
(5, 'Mon'),
(6, 'Tue'),
(7, 'Wed');

CREATE TABLE meal_times (
    meal_id INT PRIMARY KEY,
    meal_name VARCHAR(12)
);
INSERT INTO meal_times (meal_id, meal_name) VALUES
(1, 'Lunch'),
(2, 'Dinner');

CREATE TABLE guest_profiles (
    profile_id INT PRIMARY KEY,
    sex VARCHAR(10),
    smoker VARCHAR(10)
);
INSERT INTO guest_profiles (profile_id, sex, smoker) VALUES
(1, 'Female', 'No'),
(2, 'Female', 'Yes'),
(3, 'Male', 'No'),
(4, 'Male', 'Yes');

CREATE TABLE restaurant_bills (
    bill_id INT PRIMARY KEY,
    day_id INT NOT NULL,
    meal_id INT NOT NULL,
    profile_id INT NOT NULL,
    total_bill DECIMAL(8,2),
    tip DECIMAL(8,2),
    party_size INT,
    FOREIGN KEY (day_id) REFERENCES weekdays(day_id),
    FOREIGN KEY (meal_id) REFERENCES meal_times(meal_id),
    FOREIGN KEY (profile_id) REFERENCES guest_profiles(profile_id)
);
INSERT INTO restaurant_bills (bill_id, day_id, meal_id, profile_id, total_bill, tip, party_size) VALUES
(1, 4, 2, 1, 16.99, 1.01, 2),
(2, 4, 2, 3, 10.34, 1.66, 3),
(3, 4, 2, 3, 21.01, 3.5, 3),
(4, 4, 2, 3, 23.68, 3.31, 2),
(5, 4, 2, 1, 24.59, 3.61, 4),
(6, 4, 2, 3, 25.29, 4.71, 4),
(7, 4, 2, 3, 8.77, 2.0, 2),
(8, 4, 2, 3, 26.88, 3.12, 4),
(9, 4, 2, 3, 15.04, 1.96, 2),
(10, 4, 2, 3, 14.78, 3.23, 2),
(11, 4, 2, 3, 10.27, 1.71, 2),
(12, 4, 2, 1, 35.26, 5.0, 4),
(13, 4, 2, 3, 15.42, 1.57, 2),
(14, 4, 2, 3, 18.43, 3.0, 4),
(15, 4, 2, 1, 14.83, 3.02, 2),
(16, 4, 2, 3, 21.58, 3.92, 2),
(17, 4, 2, 1, 10.33, 1.67, 3),
(18, 4, 2, 3, 16.29, 3.71, 3),
(19, 4, 2, 1, 16.97, 3.5, 3),
(20, 3, 2, 3, 20.65, 3.35, 3),
(21, 3, 2, 3, 17.92, 4.08, 2),
(22, 3, 2, 1, 20.29, 2.75, 2),
(23, 3, 2, 1, 15.77, 2.23, 2),
(24, 3, 2, 3, 39.42, 7.58, 4),
(25, 3, 2, 3, 19.82, 3.18, 2),
(26, 3, 2, 3, 17.81, 2.34, 4),
(27, 3, 2, 3, 13.37, 2.0, 2),
(28, 3, 2, 3, 12.69, 2.0, 2),
(29, 3, 2, 3, 21.7, 4.3, 2),
(30, 3, 2, 1, 19.65, 3.0, 2),
(31, 3, 2, 3, 9.55, 1.45, 2),
(32, 3, 2, 3, 18.35, 2.5, 4),
(33, 3, 2, 1, 15.06, 3.0, 2),
(34, 3, 2, 1, 20.69, 2.45, 4),
(35, 3, 2, 3, 17.78, 3.27, 2),
(36, 3, 2, 3, 24.06, 3.6, 3),
(37, 3, 2, 3, 16.31, 2.0, 3),
(38, 3, 2, 1, 16.93, 3.07, 3),
(39, 3, 2, 3, 18.69, 2.31, 3),
(40, 3, 2, 3, 31.27, 5.0, 3),
(41, 3, 2, 3, 16.04, 2.24, 3),
(42, 4, 2, 3, 17.46, 2.54, 2),
(43, 4, 2, 3, 13.94, 3.06, 2),
(44, 4, 2, 3, 9.68, 1.32, 2),
(45, 4, 2, 3, 30.4, 5.6, 4),
(46, 4, 2, 3, 18.29, 3.0, 2),
(47, 4, 2, 3, 22.23, 5.0, 2),
(48, 4, 2, 3, 32.4, 6.0, 4),
(49, 4, 2, 3, 28.55, 2.05, 3),
(50, 4, 2, 3, 18.04, 3.0, 2),
(51, 4, 2, 3, 12.54, 2.5, 2),
(52, 4, 2, 1, 10.29, 2.6, 2),
(53, 4, 2, 1, 34.81, 5.2, 4),
(54, 4, 2, 3, 9.94, 1.56, 2),
(55, 4, 2, 3, 25.56, 4.34, 4),
(56, 4, 2, 3, 19.49, 3.51, 2),
(57, 3, 2, 4, 38.01, 3.0, 4),
(58, 3, 2, 1, 26.41, 1.5, 2),
(59, 3, 2, 4, 11.24, 1.76, 2),
(60, 3, 2, 3, 48.27, 6.73, 4),
(61, 3, 2, 4, 20.29, 3.21, 2),
(62, 3, 2, 4, 13.81, 2.0, 2),
(63, 3, 2, 4, 11.02, 1.98, 2),
(64, 3, 2, 4, 18.29, 3.76, 4),
(65, 3, 2, 3, 17.59, 2.64, 3),
(66, 3, 2, 3, 20.08, 3.15, 3),
(67, 3, 2, 1, 16.45, 2.47, 2),
(68, 3, 2, 2, 3.07, 1.0, 1),
(69, 3, 2, 3, 20.23, 2.01, 2),
(70, 3, 2, 4, 15.01, 2.09, 2),
(71, 3, 2, 3, 12.02, 1.97, 2),
(72, 3, 2, 1, 17.07, 3.0, 3),
(73, 3, 2, 2, 26.86, 3.14, 2),
(74, 3, 2, 2, 25.28, 5.0, 2),
(75, 3, 2, 1, 14.73, 2.2, 2),
(76, 3, 2, 3, 10.51, 1.25, 2),
(77, 3, 2, 4, 17.92, 3.08, 2),
(78, 1, 1, 3, 27.2, 4.0, 4),
(79, 1, 1, 3, 22.76, 3.0, 2),
(80, 1, 1, 3, 17.29, 2.71, 2),
(81, 1, 1, 4, 19.44, 3.0, 2),
(82, 1, 1, 3, 16.66, 3.4, 2),
(83, 1, 1, 1, 10.07, 1.83, 1),
(84, 1, 1, 4, 32.68, 5.0, 2),
(85, 1, 1, 3, 15.98, 2.03, 2),
(86, 1, 1, 1, 34.83, 5.17, 4),
(87, 1, 1, 3, 13.03, 2.0, 2),
(88, 1, 1, 3, 18.28, 4.0, 2),
(89, 1, 1, 3, 24.71, 5.85, 2),
(90, 1, 1, 3, 21.16, 3.0, 2),
(91, 2, 2, 4, 28.97, 3.0, 2),
(92, 2, 2, 3, 22.49, 3.5, 2),
(93, 2, 2, 2, 5.75, 1.0, 2),
(94, 2, 2, 2, 16.32, 4.3, 2),
(95, 2, 2, 1, 22.75, 3.25, 2),
(96, 2, 2, 4, 40.17, 4.73, 4),
(97, 2, 2, 4, 27.28, 4.0, 2),
(98, 2, 2, 4, 12.03, 1.5, 2),
(99, 2, 2, 4, 21.01, 3.0, 2),
(100, 2, 2, 3, 12.46, 1.5, 2),
(101, 2, 2, 2, 11.35, 2.5, 2),
(102, 2, 2, 2, 15.38, 3.0, 2),
(103, 3, 2, 2, 44.3, 2.5, 3),
(104, 3, 2, 2, 22.42, 3.48, 2),
(105, 3, 2, 1, 20.92, 4.08, 2),
(106, 3, 2, 4, 15.36, 1.64, 2),
(107, 3, 2, 4, 20.49, 4.06, 2),
(108, 3, 2, 4, 25.21, 4.29, 2),
(109, 3, 2, 3, 18.24, 3.76, 2),
(110, 3, 2, 2, 14.31, 4.0, 2),
(111, 3, 2, 3, 14.0, 3.0, 2),
(112, 3, 2, 1, 7.25, 1.0, 1),
(113, 4, 2, 3, 38.07, 4.0, 3),
(114, 4, 2, 3, 23.95, 2.55, 2),
(115, 4, 2, 1, 25.71, 4.0, 3),
(116, 4, 2, 1, 17.31, 3.5, 2),
(117, 4, 2, 3, 29.93, 5.07, 4),
(118, 1, 1, 1, 10.65, 1.5, 2),
(119, 1, 1, 1, 12.43, 1.8, 2),
(120, 1, 1, 1, 24.08, 2.92, 4),
(121, 1, 1, 3, 11.69, 2.31, 2),
(122, 1, 1, 1, 13.42, 1.68, 2),
(123, 1, 1, 3, 14.26, 2.5, 2),
(124, 1, 1, 3, 15.95, 2.0, 2),
(125, 1, 1, 1, 12.48, 2.52, 2),
(126, 1, 1, 1, 29.8, 4.2, 6),
(127, 1, 1, 3, 8.52, 1.48, 2),
(128, 1, 1, 1, 14.52, 2.0, 2),
(129, 1, 1, 1, 11.38, 2.0, 2),
(130, 1, 1, 3, 22.82, 2.18, 3),
(131, 1, 1, 3, 19.08, 1.5, 2),
(132, 1, 1, 1, 20.27, 2.83, 2),
(133, 1, 1, 1, 11.17, 1.5, 2),
(134, 1, 1, 1, 12.26, 2.0, 2),
(135, 1, 1, 1, 18.26, 3.25, 2),
(136, 1, 1, 1, 8.51, 1.25, 2),
(137, 1, 1, 1, 10.33, 2.0, 2),
(138, 1, 1, 1, 14.15, 2.0, 2),
(139, 1, 1, 4, 16.0, 2.0, 2),
(140, 1, 1, 1, 13.16, 2.75, 2),
(141, 1, 1, 1, 17.47, 3.5, 2),
(142, 1, 1, 3, 34.3, 6.7, 6),
(143, 1, 1, 3, 41.19, 5.0, 5),
(144, 1, 1, 1, 27.05, 5.0, 6),
(145, 1, 1, 1, 16.43, 2.3, 2),
(146, 1, 1, 1, 8.35, 1.5, 2),
(147, 1, 1, 1, 18.64, 1.36, 3),
(148, 1, 1, 1, 11.87, 1.63, 2),
(149, 1, 1, 3, 9.78, 1.73, 2),
(150, 1, 1, 3, 7.51, 2.0, 2),
(151, 4, 2, 3, 14.07, 2.5, 2),
(152, 4, 2, 3, 13.13, 2.0, 2),
(153, 4, 2, 3, 17.26, 2.74, 3),
(154, 4, 2, 3, 24.55, 2.0, 4),
(155, 4, 2, 3, 19.77, 2.0, 4),
(156, 4, 2, 1, 29.85, 5.14, 5),
(157, 4, 2, 3, 48.17, 5.0, 6),
(158, 4, 2, 1, 25.0, 3.75, 4),
(159, 4, 2, 1, 13.39, 2.61, 2),
(160, 4, 2, 3, 16.49, 2.0, 4),
(161, 4, 2, 3, 21.5, 3.5, 4),
(162, 4, 2, 3, 12.66, 2.5, 2),
(163, 4, 2, 1, 16.21, 2.0, 3),
(164, 4, 2, 3, 13.81, 2.0, 2),
(165, 4, 2, 2, 17.51, 3.0, 2),
(166, 4, 2, 3, 24.52, 3.48, 3),
(167, 4, 2, 3, 20.76, 2.24, 2),
(168, 4, 2, 3, 31.71, 4.5, 4),
(169, 3, 2, 2, 10.59, 1.61, 2),
(170, 3, 2, 2, 10.63, 2.0, 2),
(171, 3, 2, 4, 50.81, 10.0, 3),
(172, 3, 2, 4, 15.81, 3.16, 2),
(173, 4, 2, 4, 7.25, 5.15, 2),
(174, 4, 2, 4, 31.85, 3.18, 2),
(175, 4, 2, 4, 16.82, 4.0, 2),
(176, 4, 2, 4, 32.9, 3.11, 2),
(177, 4, 2, 4, 17.89, 2.0, 2),
(178, 4, 2, 4, 14.48, 2.0, 2),
(179, 4, 2, 2, 9.6, 4.0, 2),
(180, 4, 2, 4, 34.63, 3.55, 2),
(181, 4, 2, 4, 34.65, 3.68, 4),
(182, 4, 2, 4, 23.33, 5.65, 2),
(183, 4, 2, 4, 45.35, 3.5, 3),
(184, 4, 2, 4, 23.17, 6.5, 4),
(185, 4, 2, 4, 40.55, 3.0, 2),
(186, 4, 2, 3, 20.69, 5.0, 5),
(187, 4, 2, 2, 20.9, 3.5, 3),
(188, 4, 2, 4, 30.46, 2.0, 5),
(189, 4, 2, 2, 18.15, 3.5, 3),
(190, 4, 2, 4, 23.1, 4.0, 3),
(191, 4, 2, 4, 15.69, 1.5, 2),
(192, 1, 1, 2, 19.81, 4.19, 2),
(193, 1, 1, 4, 28.44, 2.56, 2),
(194, 1, 1, 4, 15.48, 2.02, 2),
(195, 1, 1, 4, 16.58, 4.0, 2),
(196, 1, 1, 3, 7.56, 1.44, 2),
(197, 1, 1, 4, 10.34, 2.0, 2),
(198, 1, 1, 2, 43.11, 5.0, 4),
(199, 1, 1, 2, 13.0, 2.0, 2),
(200, 1, 1, 4, 13.51, 2.0, 2),
(201, 1, 1, 4, 18.71, 4.0, 3),
(202, 1, 1, 2, 12.74, 2.01, 2),
(203, 1, 1, 2, 13.0, 2.0, 2),
(204, 1, 1, 2, 16.4, 2.5, 2),
(205, 1, 1, 4, 20.53, 4.0, 4),
(206, 1, 1, 2, 16.47, 3.23, 3),
(207, 3, 2, 4, 26.59, 3.41, 3),
(208, 3, 2, 4, 38.73, 3.0, 4),
(209, 3, 2, 4, 24.27, 2.03, 2),
(210, 3, 2, 2, 12.76, 2.23, 2),
(211, 3, 2, 4, 30.06, 2.0, 3),
(212, 3, 2, 4, 25.89, 5.16, 4),
(213, 3, 2, 3, 48.33, 9.0, 4),
(214, 3, 2, 2, 13.27, 2.5, 2),
(215, 3, 2, 2, 28.17, 6.5, 3),
(216, 3, 2, 2, 12.9, 1.1, 2),
(217, 3, 2, 4, 28.15, 3.0, 5),
(218, 3, 2, 4, 11.59, 1.5, 2),
(219, 3, 2, 4, 7.74, 1.44, 2),
(220, 3, 2, 2, 30.14, 3.09, 4),
(221, 2, 1, 4, 12.16, 2.2, 2),
(222, 2, 1, 2, 13.42, 3.48, 2),
(223, 2, 1, 4, 8.58, 1.92, 1),
(224, 2, 1, 1, 15.98, 3.0, 3),
(225, 2, 1, 4, 13.42, 1.58, 2),
(226, 2, 1, 2, 16.27, 2.5, 2),
(227, 2, 1, 2, 10.09, 2.0, 2),
(228, 3, 2, 3, 20.45, 3.0, 4),
(229, 3, 2, 3, 13.28, 2.72, 2),
(230, 3, 2, 2, 22.12, 2.88, 2),
(231, 3, 2, 4, 24.01, 2.0, 4),
(232, 3, 2, 4, 15.69, 3.0, 3),
(233, 3, 2, 3, 11.61, 3.39, 2),
(234, 3, 2, 3, 10.77, 1.47, 2),
(235, 3, 2, 4, 15.53, 3.0, 2),
(236, 3, 2, 3, 10.07, 1.25, 2),
(237, 3, 2, 4, 12.6, 1.0, 2),
(238, 3, 2, 4, 32.83, 1.17, 2),
(239, 3, 2, 1, 35.83, 4.67, 3),
(240, 3, 2, 3, 29.03, 5.92, 3),
(241, 3, 2, 2, 27.18, 2.0, 2),
(242, 3, 2, 4, 22.67, 2.0, 2),
(243, 3, 2, 3, 17.82, 1.75, 2),
(244, 1, 2, 1, 18.78, 3.0, 2);

-- Check imported tables:
SHOW TABLES;
SELECT total_bill, tip, party_size
FROM restaurant_bills;
SELECT *
FROM restaurant_bills
WHERE total_bill > 30;
SELECT *
FROM restaurant_bills
WHERE total_bill > 20 AND tip > 3;
SELECT *
FROM restaurant_bills
ORDER BY total_bill DESC;
SELECT *
FROM restaurant_bills
ORDER BY total_bill DESC
LIMIT 5;
SELECT SUM(total_bill) AS total_revenue
FROM restaurant_bills;
SELECT
    ROUND(AVG(total_bill), 2) AS average_bill,
    ROUND(AVG(tip), 2) AS average_tip
FROM restaurant_bills;
SELECT
    MAX(total_bill) AS highest_bill,
    MIN(total_bill) AS lowest_bill
FROM restaurant_bills;
SELECT party_size,
       COUNT(*) AS total_bills
FROM restaurant_bills
GROUP BY party_size;
select party_size,
count(*) as total_bills,
sum(total_bill) as total_revenue,
ROUND(AVG(total_bill), 2) AS average_bill
from restaurant_bills
group by party_size
order by total_revenue desc;
select party_size,
	count(*) as total_bills
    from restaurant_bills
    group by party_size
    having count(*) >10;
    
    
    
select restaurant_bills.bill_id,
	restaurant_bills.total_bill,
    weekdays.day_name
from restaurant_bills
inner join weekdays
on restaurant_bills.day_id=weekdays.day_id;

select rb.bill_id,
rb.total_bill,
w.day_name
from restaurant_bills as rb
Inner join weekdays as w
on rb.day_id = w.day_id;


select w.day_name,
	rb.bill_id,
    rb.total_bill
from weekdays as w
left join restaurant_bills as rb
on w.day_id = rb.day_id;

SELECT w.day_name,
       COUNT(rb.bill_id) AS total_bills
FROM weekdays AS w
LEFT JOIN restaurant_bills AS rb
ON w.day_id = rb.day_id
GROUP BY w.day_name
ORDER BY total_bills DESC;


SELECT rb.bill_id,
       rb.total_bill,
       w.day_name
FROM restaurant_bills AS rb
RIGHT JOIN weekdays AS w
ON rb.day_id = w.day_id;

SELECT w.day_name,
       COUNT(rb.bill_id) AS total_bills,
       SUM(rb.total_bill) AS total_revenue,
       ROUND(AVG(rb.total_bill), 2) AS average_bill
FROM restaurant_bills AS rb
RIGHT JOIN weekdays AS w
ON rb.day_id = w.day_id
GROUP BY w.day_name
ORDER BY total_revenue DESC;



SELECT bill_id, total_bill, tip
FROM restaurant_bills
WHERE total_bill > (
    SELECT AVG(total_bill)
    FROM restaurant_bills
);


SELECT *
FROM restaurant_bills
WHERE total_bill = (
    SELECT MAX(total_bill)
    FROM restaurant_bills
);


SELECT *
FROM restaurant_bills
WHERE day_id IN (
    SELECT day_id
    FROM weekdays
    WHERE day_name IN ('Sat', 'Sun')
);



CREATE OR REPLACE VIEW restaurant_bill_details AS
SELECT rb.bill_id, rb.total_bill, rb.tip, rb.party_size, w.day_name
FROM restaurant_bills AS rb
INNER JOIN weekdays AS w ON rb.day_id = w.day_id;

SELECT * FROM restaurant_bill_details;

CREATE OR REPLACE VIEW daily_revenue_analysis AS
SELECT w.day_name,
       COUNT(rb.bill_id) AS total_bills,
       SUM(rb.total_bill) AS total_revenue,
       ROUND(AVG(rb.total_bill), 2) AS average_bill
FROM weekdays AS w
LEFT JOIN restaurant_bills AS rb
ON w.day_id = rb.day_id
GROUP BY w.day_name;

SELECT * FROM daily_revenue_analysis
ORDER BY total_revenue DESC;

SELECT *
FROM daily_revenue_analysis
WHERE total_revenue > 1000;

SHOW FULL TABLES
WHERE Table_type = 'VIEW';

SHOW INDEX FROM restaurant_bills;


EXPLAIN
SELECT *
FROM restaurant_bills
WHERE total_bill > 40;

CREATE INDEX idx_total_bill
ON restaurant_bills(total_bill);


SHOW INDEX FROM restaurant_bills;


EXPLAIN
SELECT *
FROM restaurant_bills
WHERE total_bill > 40;