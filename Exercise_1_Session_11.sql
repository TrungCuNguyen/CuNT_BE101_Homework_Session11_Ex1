CREATE TABLE flights
(
    flight_id       SERIAL PRIMARY KEY,
    flight_name     VARCHAR(100),
    available_seats INT
);

CREATE TABLE bookings
(
    booking_id    SERIAL PRIMARY KEY,
    flight_id     INT REFERENCES flights (flight_id),
    customer_name VARCHAR(100)
);

INSERT INTO flights (flight_name, available_seats)
VALUES ('VN123', 3),
       ('VN456', 2);

CREATE OR REPLACE PROCEDURE booking_flight(p_flight_id INT)
    LANGUAGE plpgsql
AS
$$
BEGIN
    BEGIN
        UPDATE flights
        SET available_seats = available_seats - 1
        WHERE flight_name = 'VN123';

        INSERT INTO bookings(flight_id, customer_name)
        VALUES (p_flight_id, 'Nguyen Van A');
    EXCEPTION
        WHEN OTHERS THEN
            ROLLBACK;
            RAISE;
    END;
END;
$$;

CALL booking_flight(1);
CALL booking_flight(3);
