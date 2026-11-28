-- Trips by company, November 15–16
SELECT
    cabs.company_name,
    COUNT(trips.trip_id) AS trips_amount
FROM
    trips

INNER JOIN
    cabs ON trips.cab_id = cabs.cab_id

WHERE
    trips.start_ts >= '2017-11-15'
    AND trips.start_ts < '2017-11-17'

GROUP BY
    cabs.company_name

ORDER BY
    trips_amount DESC;

-- Yellow and Blue companies, November 1–7
SELECT
    cabs.company_name,
    COUNT(trips.trip_id) AS trips_amount
FROM
    trips

INNER JOIN
    cabs ON trips.cab_id = cabs.cab_id

WHERE
    (cabs.company_name LIKE '%Yellow%'
    OR cabs.company_name LIKE '%Blue%')
    AND trips.start_ts >= '2017-11-01'
    AND trips.start_ts < '2017-11-08'

GROUP BY
    cabs.company_name;

-- Flash Cab, Taxi Affiliation Services and other companies, November 2017
SELECT
    CASE
        WHEN cabs.company_name = 'Flash Cab'
            THEN 'Flash Cab'
        WHEN cabs.company_name = 'Taxi Affiliation Services'
            THEN 'Taxi Affiliation Services'
        ELSE 'Other'
    END AS company,

    COUNT(trips.trip_id) AS trips_amount
FROM
    trips

INNER JOIN
    cabs ON trips.cab_id = cabs.cab_id

WHERE
    trips.start_ts >= '2017-11-01'
    AND trips.start_ts < '2017-12-01'

GROUP BY
    company

ORDER BY
    trips_amount DESC;

-- Loop and O'Hare neighborhood IDs
SELECT
    name,
    neighborhood_id
FROM
    neighborhoods

WHERE
    name IN ('O''Hare', 'Loop');

-- Hourly weather classification
SELECT
    ts,
    CASE
        WHEN description LIKE '%rain%'
            OR description LIKE '%storm%'
        THEN 'Bad'

        ELSE 'Good'
    END AS weather_conditions
FROM
    weather_records;

-- Saturday trips from Loop to O'Hare
SELECT
    trips.start_ts,

    CASE
        WHEN weather_records.description LIKE '%rain%'
            OR weather_records.description LIKE '%storm%'
        THEN 'Bad'
        ELSE 'Good'
    END AS weather_conditions,

    trips.duration_seconds
FROM
    trips

INNER JOIN
    weather_records
    ON trips.start_ts = weather_records.ts

WHERE
    trips.pickup_location_id = 50
    AND trips.dropoff_location_id = 63

    AND EXTRACT(DOW FROM trips.start_ts) = 6

ORDER BY
    trips.trip_id;
