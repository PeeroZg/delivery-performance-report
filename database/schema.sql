DROP TABLE IF EXISTS parcel_events CASCADE;
DROP TABLE IF EXISTS parcels CASCADE;
DROP TABLE IF EXISTS depots CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

CREATE TABLE customers (
    id BIGSERIAL PRIMARY KEY,
    customer_number VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE depots (
    id BIGSERIAL PRIMARY KEY,
    code VARCHAR(10) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE parcels (
    id BIGSERIAL PRIMARY KEY,

    parcel_number VARCHAR(20) NOT NULL UNIQUE,

    customer_id BIGINT NOT NULL
        REFERENCES customers(id),

    receiver_name VARCHAR(255) NOT NULL,
    receiver_country CHAR(3) NOT NULL DEFAULT 'HRV',
    receiver_zip VARCHAR(20) NOT NULL,
    receiver_city VARCHAR(100) NOT NULL,

    cod_amount NUMERIC(10, 2) NOT NULL DEFAULT 0
        CHECK (cod_amount >= 0),

    pickup_date DATE NOT NULL,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE parcel_events (
    id BIGSERIAL PRIMARY KEY,

    parcel_id BIGINT NOT NULL
        REFERENCES parcels(id)
        ON DELETE CASCADE,

    event_code VARCHAR(50) NOT NULL
        CHECK (
            event_code IN (
                'PICKED_UP',
                'DEPOT_IN',
                'OUT_FOR_DELIVERY',
                'DELIVERY_FAILED',
                'DELIVERED',
                'RETURNED'
            )
        ),

    depot_id BIGINT
        REFERENCES depots(id),

    tour VARCHAR(20),

    reason_code VARCHAR(50),

    event_time TIMESTAMP NOT NULL,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_parcels_pickup_date
    ON parcels(pickup_date);

CREATE INDEX idx_parcels_customer_id
    ON parcels(customer_id);

CREATE INDEX idx_parcel_events_parcel_id
    ON parcel_events(parcel_id);

CREATE INDEX idx_parcel_events_parcel_event_time
    ON parcel_events(parcel_id, event_time DESC);

CREATE INDEX idx_parcel_events_event_code
    ON parcel_events(event_code);
