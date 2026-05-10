/*
Q1. Select Recyclable and Low Fat Products
*/
SELECT product_id
FROM Products
WHERE low_fats = 'Y' AND recyclable = 'Y';

/*
Q2. Find Customer Referee
*/
SELECT name
FROM Customer
WHERE referee_id IS NULL OR referee_id != 2;

/*
Q3. Big Countries
*/
SELECT name, population, area
FROM World
WHERE area >= 3000000 OR population >= 25000000;

/*
Q4. Article Views I
*/
SELECT DISTINCT author_id AS id
FROM Views
WHERE author_id = viewer_id
ORDER BY 1;

/*
Q5. Invalid Tweets
*/
SELECT tweet_id
FROM Tweets
WHERE CHAR_LENGTH(content) > 15;

/*
Q6. Replace Employee ID With The Unique Identifier
*/
SELECT
    EmployeeUNI.unique_id,
    Employees.name
FROM Employees
LEFT JOIN EmployeeUNI
USING (id);

/*
Q7. Product Sales Analysis I
*/
SELECT
    Product.product_name,
    Sales.year,
    Sales.price
FROM Sales
INNER JOIN Product
USING (product_id);

/*
Q8. Customer Who Visited but Did Not Make Any Transactions
*/
SELECT
    Visits.customer_id,
    COUNT(Visits.visit_id) AS count_no_trans
FROM Visits
LEFT JOIN Transactions
USING (visit_id)
WHERE Transactions.transaction_id IS NULL
GROUP BY 1;

/*
Q9. Rising Temperature
*/
SELECT Today.id
FROM Weather AS Today
INNER JOIN Weather AS Yesterday
ON DATE_SUB(Today.recordDate, INTERVAL 1 DAY) = Yesterday.recordDate
WHERE Today.temperature > Yesterday.temperature;

/*
Q10. Average Time of Process per Machine
*/
SELECT
    StartActivity.machine_id,
    ROUND(
        AVG(EndActivity.timestamp - StartActivity.timestamp),
        3
    ) AS processing_time
FROM Activity AS StartActivity
INNER JOIN Activity AS EndActivity
USING (machine_id, process_id)
WHERE
    StartActivity.activity_type = 'start'
    AND EndActivity.activity_type = 'end'
GROUP BY 1;

/*
Q11. Employee Bonus
*/
SELECT Employee.name, Bonus.bonus
FROM Employee
LEFT JOIN Bonus
USING (empId)
WHERE IFNULL(Bonus.bonus, 0) < 1000;

/*
Q12. Students and Examinations
*/
SELECT
    Students.student_id,
    Students.student_name,
    Subjects.subject_name,
    COUNT(Examinations.student_id) AS attended_exams
FROM Students
CROSS JOIN Subjects
LEFT JOIN Examinations
ON (
    Students.student_id = Examinations.student_id
    AND Subjects.subject_name = Examinations.subject_name
)
GROUP BY 1, 2, 3
ORDER BY Students.student_id, Subjects.subject_name;

/*
Q13. Managers with at Least 5 Direct Reports
*/
SELECT Manager.name
FROM Employee
INNER JOIN Employee AS Manager
ON Employee.managerId = Manager.id
GROUP BY Manager.id
HAVING COUNT(*) >= 5;

/*
Q14. Confirmation Rate
*/
SELECT
    Signups.user_id,
    IFNULL(
        ROUND(AVG(Confirmations.action = 'confirmed'), 2),
        0
    ) AS confirmation_rate
FROM Signups
LEFT JOIN Confirmations
USING (user_id)
GROUP BY 1;

/*
Q15. Not Boring Movies
*/
SELECT *
FROM Cinema
WHERE
    MOD(id, 2) = 1
    AND description != 'boring'
ORDER BY rating DESC;

/*
Q16. Average Selling Price
*/
SELECT
    Prices.product_id,
    IFNULL(
        ROUND(
            SUM(Prices.price * UnitsSold.units)
            / SUM(UnitsSold.units),
            2
        ),
        0
    ) AS average_price
FROM Prices
LEFT JOIN UnitsSold
ON (
    Prices.product_id = UnitsSold.product_id
    AND UnitsSold.purchase_date
    BETWEEN Prices.start_date AND Prices.end_date
)
GROUP BY 1;

/*
Q17. Project Employees I
*/
SELECT
    Project.project_id,
    ROUND(AVG(Employee.experience_years), 2)
    AS average_years
FROM Project
INNER JOIN Employee
USING (employee_id)
GROUP BY 1;

/*
Q18. Percentage of Users Attended a Contest
*/
SELECT
    contest_id,
    ROUND(
        COUNT(user_id) * 100 /
        (
            SELECT COUNT(*)
            FROM Users
        ),
        2
    ) AS percentage
FROM Register
GROUP BY 1
ORDER BY percentage DESC, contest_id;

/*
Q19. Queries Quality and Percentage
*/
SELECT
    query_name,
    ROUND(AVG(rating / position), 2) AS quality,
    ROUND(AVG(rating < 3) * 100, 2)
    AS poor_query_percentage
FROM Queries
GROUP BY 1;

/*
Q20. Monthly Transactions I
*/
SELECT
    DATE_FORMAT(trans_date, '%Y-%m') AS month,
    country,
    COUNT(*) AS trans_count,
    SUM(state = 'approved') AS approved_count,
    SUM(amount) AS trans_total_amount,
    SUM(
        IF(state = 'approved', amount, 0)
    ) AS approved_total_amount
FROM Transactions
GROUP BY 1, 2;

/*
Q21. Immediate Food Delivery II
*/
WITH CustomerToIsImmediate AS (
    SELECT DISTINCT
        customer_id,
        FIRST_VALUE(
            order_date = customer_pref_delivery_date
        ) OVER(
            PARTITION BY customer_id
            ORDER BY order_date
        ) AS is_immediate
    FROM Delivery
)
SELECT
    ROUND(AVG(is_immediate) * 100, 2)
    AS immediate_percentage
FROM CustomerToIsImmediate;

/*
Q22. Game Play Analysis IV
*/
SELECT
    ROUND(
        AVG(event_date = first_login),
        2
    ) AS fraction
FROM (
    SELECT
        player_id,
        event_date,
        MIN(event_date) OVER(
            PARTITION BY player_id
        ) AS first_login
    FROM Activity
) t
WHERE DATEDIFF(event_date, first_login) = 1;

/*
Q23. Number of Unique Subjects Taught by Each Teacher
*/
SELECT
    teacher_id,
    COUNT(DISTINCT subject_id) AS cnt
FROM Teacher
GROUP BY 1;

/*
Q24. User Activity for the Past 30 Days I
*/
SELECT
    activity_date AS day,
    COUNT(DISTINCT user_id)
    AS active_users
FROM Activity
WHERE activity_date
BETWEEN '2019-06-28' AND '2019-07-27'
GROUP BY 1;

/*
Q25. Product Sales Analysis III
*/
WITH ProductToYear AS (
    SELECT
        product_id,
        MIN(year) AS year
    FROM Sales
    GROUP BY 1
)
SELECT
    Sales.product_id,
    ProductToYear.year AS first_year,
    Sales.quantity,
    Sales.price
FROM Sales
INNER JOIN ProductToYear
USING (product_id, year);

/*
Q26. Classes With at Least 5 Students
*/
SELECT class
FROM Courses
GROUP BY 1
HAVING COUNT(*) >= 5;

/*
Q27. Find Followers Count
*/
SELECT
    user_id,
    COUNT(follower_id)
    AS followers_count
FROM Followers
GROUP BY 1
ORDER BY 1;

/*
Q28. Biggest Single Number
*/
WITH UniqueNumbers AS (
    SELECT num
    FROM MyNumbers
    GROUP BY 1
    HAVING COUNT(num) = 1
)
SELECT MAX(num) AS num
FROM UniqueNumbers;

/*
Q29. Customers Who Bought All Products
*/
SELECT customer_id
FROM Customer
GROUP BY 1
HAVING COUNT(DISTINCT product_key) = (
    SELECT COUNT(*)
    FROM Product
);

/*
Q30. The Number of Employees Which Report to Each Employee
*/
SELECT
    Manager.employee_id,
    Manager.name,
    COUNT(Employee.employee_id)
    AS reports_count,
    ROUND(AVG(Employee.age))
    AS average_age
FROM Employees AS Manager
INNER JOIN Employees AS Employee
ON Employee.reports_to =
Manager.employee_id
GROUP BY 1
ORDER BY 1;

/*
Q31. Primary Department for Each Employee
*/
SELECT
    employee_id,
    department_id
FROM Employee
WHERE primary_flag = 'Y'

UNION DISTINCT

SELECT
    employee_id,
    department_id
FROM Employee
GROUP BY 1
HAVING COUNT(*) = 1;

/*
Q32. Triangle Judgement
*/
SELECT
    *,
    IF(
        x + y > z
        AND x + z > y
        AND y + z > x,
        'Yes',
        'No'
    ) AS triangle
FROM Triangle;

/*
Q33. Consecutive Numbers
*/
WITH LogsNeighbors AS (
    SELECT
        *,
        LAG(num)
        OVER(ORDER BY id) AS prev_num,
        LEAD(num)
        OVER(ORDER BY id) AS next_num
    FROM Logs
)
SELECT DISTINCT
    num AS ConsecutiveNums
FROM LogsNeighbors
WHERE
    num = prev_num
    AND num = next_num;

/*
Q34. Product Price at a Given Date
*/
WITH RankedProducts AS (
    SELECT
        product_id,
        new_price,
        RANK() OVER(
            PARTITION BY product_id
            ORDER BY change_date DESC
        ) AS rank_num
    FROM Products
    WHERE change_date <= '2019-08-16'
),
ProductToLatestPrice AS (
    SELECT
        product_id,
        new_price
    FROM RankedProducts
    WHERE rank_num = 1
)

SELECT
    Products.product_id,
    IFNULL(
        ProductToLatestPrice.new_price,
        10
    ) AS price
FROM Products
LEFT JOIN ProductToLatestPrice
USING (product_id)
GROUP BY 1;

/*
Q35. Last Person to Fit in the Bus
*/
WITH AccumulatedQueue AS (
    SELECT
        person_name,
        SUM(weight)
        OVER(ORDER BY turn)
        AS accumulated_weight
    FROM Queue
)

SELECT person_name
FROM AccumulatedQueue
WHERE accumulated_weight <= 1000
ORDER BY accumulated_weight DESC
LIMIT 1;

/*
Q36. Count Salary Categories
*/
SELECT
    'Low Salary' AS category,
    SUM(income < 20000)
    AS accounts_count
FROM Accounts

UNION ALL

SELECT
    'Average Salary' AS category,
    SUM(
        income >= 20000
        AND income <= 50000
    ) AS accounts_count
FROM Accounts

UNION ALL

SELECT
    'High Salary' AS category,
    SUM(income > 50000)
    AS accounts_count
FROM Accounts;

/*
Q37. Employees Whose Manager Left the Company
*/
SELECT Employee.employee_id
FROM Employees AS Employee
LEFT JOIN Employees AS Manager
ON Employee.manager_id =
Manager.employee_id
WHERE
    Employee.salary < 30000
    AND Employee.manager_id
    IS NOT NULL
    AND Manager.employee_id
    IS NULL
ORDER BY 1;

/*
Q38. Exchange Seats
*/
SELECT
    ROW_NUMBER() OVER(
        ORDER BY IF(
            MOD(id, 2) = 0,
            id - 1,
            id + 1
        )
    ) AS id,
    student
FROM Seat;

/*
Q39. Movie Rating
*/
(
    SELECT Users.name AS results
    FROM MovieRating
    INNER JOIN Users
    USING (user_id)
    GROUP BY user_id
    ORDER BY
    COUNT(MovieRating.movie_id)
    DESC,
    Users.name
    LIMIT 1
)

UNION ALL

(
    SELECT Movies.title AS results
    FROM MovieRating
    INNER JOIN Movies
    USING (movie_id)
    WHERE DATE_FORMAT(
        created_at,
        '%Y-%m'
    ) = '2020-02'
    GROUP BY movie_id
    ORDER BY
    AVG(MovieRating.rating)
    DESC,
    Movies.title
    LIMIT 1
);

/*
Q40. Restaurant Growth
*/
WITH Dates AS (
    SELECT DISTINCT visited_on
    FROM Customer
    WHERE visited_on >= (
        SELECT DATE_ADD(
            MIN(visited_on),
            INTERVAL 6 DAY
        )
        FROM Customer
    )
)

SELECT
    Dates.visited_on,
    SUM(Customer.amount)
    AS amount,
    ROUND(
        SUM(Customer.amount) / 7,
        2
    ) AS average_amount
FROM Dates
LEFT JOIN Customer
ON DATEDIFF(
    Dates.visited_on,
    Customer.visited_on
) BETWEEN 0 AND 6
GROUP BY 1;

/*
Q41. Friend Requests II: Who Has the Most Friends
*/
WITH AllIds AS (
    SELECT requester_id AS id
    FROM RequestAccepted

    UNION ALL

    SELECT accepter_id
    FROM RequestAccepted
)

SELECT
    id,
    COUNT(*) AS num
FROM AllIds
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;

/*
Q42. Investments in 2016
*/
WITH InsuranceWithCounts AS (
    SELECT
        tiv_2016,
        COUNT(*) OVER(
            PARTITION BY tiv_2015
        ) AS tiv_2015_count,
        COUNT(*) OVER(
            PARTITION BY lat, lon
        ) AS city_count
    FROM Insurance
)

SELECT
    ROUND(SUM(tiv_2016), 2)
    AS tiv_2016
FROM InsuranceWithCounts
WHERE
    tiv_2015_count > 1
    AND city_count = 1;

/*
Q43. Department Top Three Salaries
*/
WITH EmployeesWithRankInDepartment AS (
    SELECT
        Department.name
        AS department,
        Employee.name
        AS employee,
        Employee.salary,
        DENSE_RANK() OVER(
            PARTITION BY
            Employee.departmentId
            ORDER BY
            Employee.salary DESC
        ) AS rank_num
    FROM Department
    INNER JOIN Employee
    ON Department.id =
    Employee.departmentId
)

SELECT
    department AS Department,
    employee AS Employee,
    salary AS Salary
FROM EmployeesWithRankInDepartment
WHERE rank_num <= 3;

/*
Q44. Fix Names in a Table
*/
SELECT
    user_id,
    CONCAT(
        UPPER(
            SUBSTRING(name, 1, 1)
        ),
        LOWER(
            SUBSTRING(name, 2)
        )
    ) AS name
FROM Users
ORDER BY 1;

/*
Q45. Patients With a Condition
*/
SELECT *
FROM Patients
WHERE
    conditions LIKE 'DIAB1%'
    OR conditions
    LIKE '% DIAB1%';

/*
Q46. Delete Duplicate Emails
*/
DELETE P2
FROM Person AS P1
INNER JOIN Person AS P2
ON P1.email = P2.email
WHERE P1.id < P2.id;

/*
Q47. Second Highest Salary
*/
WITH RankedEmployees AS (
    SELECT
        *,
        DENSE_RANK() OVER(
            ORDER BY salary DESC
        ) AS rank_num
    FROM Employee
)

SELECT
    MAX(salary)
    AS SecondHighestSalary
FROM RankedEmployees
WHERE rank_num = 2;

/*
Q48. Group Sold Products By The Date
*/
SELECT
    sell_date,
    COUNT(DISTINCT product)
    AS num_sold,
    GROUP_CONCAT(
        DISTINCT product
        ORDER BY product
    ) AS products
FROM Activities
GROUP BY 1;

/*
Q49. List the Products Ordered in a Period
*/
SELECT
    Products.product_name,
    SUM(Orders.unit) AS unit
FROM Products
INNER JOIN Orders
USING (product_id)
WHERE DATE_FORMAT(
    Orders.order_date,
    '%Y-%m'
) = '2020-02'
GROUP BY product_id
HAVING SUM(Orders.unit) >= 100;

/*
Q50. Find Users With Valid E-Mails
*/
SELECT *
FROM Users
WHERE mail REGEXP
'^[A-Za-z][A-Za-z0-9_.-]*@leetcode\\.com$';
