use salesdb;
/* Answer 1 */
SELECT
    paymentDate,
    SUM(amount) AS total_payment_amount
FROM
    payments
GROUP BY
    paymentDate
ORDER BY
    paymentDate desc
    limit 5;
    
/* Answer 2 */

SELECT
    AVG(creditLimit) AS AvgCreditLimit,
    country
FROM
    customers
GROUP BY
    customerName,country;

/* Answer 3 */

SELECT
    productCode,
    quantityOrdered,
    SUM(quantityOrdered * priceEach) AS TotalPrice
FROM
    orderdetails
GROUP BY
    productCode,
    quantityOrdered;

/* Answer 4 */

SELECT
    checkNumber,
    MAX(amount) AS highest_payment_amount
FROM
    payments
GROUP BY
    checkNumber;
    
    