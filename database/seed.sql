BEGIN;

TRUNCATE TABLE
    parcel_events,
    parcels,
    depots,
    customers
RESTART IDENTITY CASCADE;


-- ============================================================
-- CUSTOMERS
-- ============================================================

INSERT INTO customers (
    customer_number,
    name,
    email
)
VALUES
    ('100001', 'Adria Webshop d.o.o.', 'logistics@adria-webshop.test'),
    ('100002', 'TechStore d.o.o.', 'warehouse@techstore.test'),
    ('100003', 'Fashion Point d.o.o.', 'dispatch@fashion-point.test'),
    ('100004', 'Home Market d.o.o.', 'orders@home-market.test'),
    ('100005', 'Office Supply d.o.o.', 'logistics@office-supply.test');


-- ============================================================
-- DEPOTS
-- ============================================================

INSERT INTO depots (
    code,
    name
)
VALUES
    ('ZAG', 'Zagreb Depot'),
    ('ST', 'Split Depot'),
    ('RI', 'Rijeka Depot');


-- ============================================================
-- CURATED PARCELS
-- ============================================================

INSERT INTO parcels (
    parcel_number,
    customer_id,
    receiver_name,
    receiver_country,
    receiver_zip,
    receiver_city,
    cod_amount,
    pickup_date,
    created_at
)
VALUES

    (
        '10000000000001',
        1,
        'Ivan Horvat',
        'HRV',
        '10000',
        'Zagreb',
        0.00,
        '2026-08-10',
        '2026-08-10 07:30:00'
    ),

    (
        '10000000000002',
        1,
        'Petra Novak',
        'HRV',
        '10000',
        'Zagreb',
        49.90,
        '2026-08-10',
        '2026-08-10 07:31:00'
    ),

    (
        '10000000000003',
        2,
        'Marko Marić',
        'HRV',
        '21000',
        'Split',
        0.00,
        '2026-08-10',
        '2026-08-10 07:32:00'
    ),

    (
        '10000000000004',
        2,
        'Ana Kovač',
        'HRV',
        '21000',
        'Split',
        25.50,
        '2026-08-10',
        '2026-08-10 07:33:00'
    ),

    (
        '10000000000005',
        3,
        'Luka Barić',
        'HRV',
        '51000',
        'Rijeka',
        0.00,
        '2026-08-10',
        '2026-08-10 07:34:00'
    ),

    (
        '10000000000006',
        3,
        'Sara Babić',
        'HRV',
        '51000',
        'Rijeka',
        0.00,
        '2026-08-10',
        '2026-08-10 07:35:00'
    ),

    (
        '10000000000007',
        4,
        'Nikola Jurić',
        'HRV',
        '10000',
        'Zagreb',
        0.00,
        '2026-08-10',
        '2026-08-10 07:36:00'
    ),

    (
        '10000000000008',
        4,
        'Marta Matić',
        'HRV',
        '10000',
        'Zagreb',
        19.99,
        '2026-08-10',
        '2026-08-10 07:37:00'
    ),

    (
        '10000000000009',
        5,
        'Tomislav Perić',
        'HRV',
        '10410',
        'Velika Gorica',
        0.00,
        '2026-08-10',
        '2026-08-10 07:38:00'
    ),

    (
        '10000000000010',
        5,
        'Ivana Grgić',
        'HRV',
        '10000',
        'Zagreb',
        0.00,
        '2026-08-10',
        '2026-08-10 07:39:00'
    ),

    (
        '10000000000011',
        1,
        'Dario Božić',
        'HRV',
        '10000',
        'Zagreb',
        59.90,
        '2026-08-10',
        '2026-08-10 07:40:00'
    ),

    -- Pickup outside of the target report day
    (
        '10000000000012',
        1,
        'Marija Radić',
        'HRV',
        '10000',
        'Zagreb',
        0.00,
        '2026-08-09',
        '2026-08-09 07:40:00'
    ),

    -- Pickup after the target report day
    (
        '10000000000013',
        2,
        'Josip Knežević',
        'HRV',
        '21000',
        'Split',
        0.00,
        '2026-08-11',
        '2026-08-11 07:40:00'
    ),

    (
        '10000000000014',
        2,
        'Lucija Vuković',
        'HRV',
        '21000',
        'Split',
        0.00,
        '2026-08-10',
        '2026-08-10 07:41:00'
    ),

    (
        '10000000000015',
        3,
        'Matej Šarić',
        'HRV',
        '51000',
        'Rijeka',
        79.90,
        '2026-08-10',
        '2026-08-10 07:42:00'
    ),

    (
        '10000000000016',
        3,
        'Karla Pavić',
        'HRV',
        '51000',
        'Rijeka',
        0.00,
        '2026-08-10',
        '2026-08-10 07:43:00'
    ),

    (
        '10000000000017',
        4,
        'Leon Rukavina',
        'HRV',
        '10000',
        'Zagreb',
        349.99,
        '2026-08-10',
        '2026-08-10 07:44:00'
    ),

    (
        '10000000000018',
        4,
        'Nina Đurić',
        'HRV',
        '10000',
        'Zagreb',
        0.00,
        '2026-08-10',
        '2026-08-10 07:45:00'
    ),

    (
        '10000000000019',
        5,
        'Krešimir Lovrić',
        'HRV',
        '10410',
        'Velika Gorica',
        15.00,
        '2026-08-10',
        '2026-08-10 07:46:00'
    ),

    (
        '10000000000020',
        5,
        'Tea Petrović',
        'HRV',
        '10000',
        'Zagreb',
        0.00,
        '2026-08-10',
        '2026-08-10 07:47:00'
    ),

    (
        '10000000000021',
        1,
        'Filip Lončar',
        'HRV',
        '10000',
        'Zagreb',
        100.50,
        '2026-08-10',
        '2026-08-10 07:48:00'
    ),

    (
        '10000000000022',
        2,
        'Martina Kralj',
        'HRV',
        '21000',
        'Split',
        0.00,
        '2026-08-10',
        '2026-08-10 07:49:00'
    ),

    (
        '10000000000023',
        3,
        'Antonio Blažević',
        'HRV',
        '51000',
        'Rijeka',
        0.00,
        '2026-08-10',
        '2026-08-10 07:50:00'
    ),

    (
        '10000000000024',
        4,
        'Barbara Nikolić',
        'HRV',
        '10000',
        'Zagreb',
        0.00,
        '2026-08-10',
        '2026-08-10 07:51:00'
    ),

    (
        '10000000000025',
        5,
        'David Pavlović',
        'HRV',
        '10410',
        'Velika Gorica',
        32.75,
        '2026-08-10',
        '2026-08-10 07:52:00'
    );


-- ============================================================
-- CURATED EVENTS
-- ============================================================

WITH event_data (
    parcel_number,
    event_code,
    event_time,
    depot_code,
    tour,
    reason_code,
    created_at
) AS (
    VALUES

    -- 10000000000001
    (
        '10000000000001',
        'PICKED_UP',
        '2026-08-10 08:00:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 08:01:00'
    ),
    (
        '10000000000001',
        'DEPOT_IN',
        '2026-08-10 09:00:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 09:02:00'
    ),
    (
        '10000000000001',
        'OUT_FOR_DELIVERY',
        '2026-08-10 10:00:00',
        'ZAG',
        '001',
        NULL,
        '2026-08-10 10:01:00'
    ),
    (
        '10000000000001',
        'DELIVERED',
        '2026-08-10 12:35:00',
        'ZAG',
        '001',
        NULL,
        '2026-08-10 12:36:00'
    ),


    -- 10000000000002
    (
        '10000000000002',
        'PICKED_UP',
        '2026-08-10 08:05:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 08:06:00'
    ),
    (
        '10000000000002',
        'OUT_FOR_DELIVERY',
        '2026-08-10 09:30:00',
        'ZAG',
        '002',
        NULL,
        '2026-08-10 09:31:00'
    ),
    (
        '10000000000002',
        'DELIVERY_FAILED',
        '2026-08-10 12:00:00',
        'ZAG',
        '002',
        'RECIPIENT_NOT_HOME',
        '2026-08-10 12:01:00'
    ),
    (
        '10000000000002',
        'OUT_FOR_DELIVERY',
        '2026-08-10 14:00:00',
        'ZAG',
        '005',
        NULL,
        '2026-08-10 14:01:00'
    ),
    (
        '10000000000002',
        'DELIVERED',
        '2026-08-10 17:15:00',
        'ZAG',
        '005',
        NULL,
        '2026-08-10 17:16:00'
    ),


    -- 10000000000003
    (
        '10000000000003',
        'PICKED_UP',
        '2026-08-10 08:10:00',
        'ST',
        NULL,
        NULL,
        '2026-08-10 08:11:00'
    ),
    (
        '10000000000003',
        'OUT_FOR_DELIVERY',
        '2026-08-10 10:00:00',
        'ST',
        '101',
        NULL,
        '2026-08-10 10:01:00'
    ),
    (
        '10000000000003',
        'DELIVERY_FAILED',
        '2026-08-10 15:00:00',
        'ST',
        '101',
        'RECIPIENT_NOT_HOME',
        '2026-08-10 15:01:00'
    ),


    -- 10000000000004
    (
        '10000000000004',
        'PICKED_UP',
        '2026-08-10 08:15:00',
        'ST',
        NULL,
        NULL,
        '2026-08-10 08:16:00'
    ),
    (
        '10000000000004',
        'OUT_FOR_DELIVERY',
        '2026-08-10 09:45:00',
        'ST',
        '102',
        NULL,
        '2026-08-10 09:46:00'
    ),
    (
        '10000000000004',
        'DELIVERY_FAILED',
        '2026-08-10 12:15:00',
        'ST',
        '102',
        'RECIPIENT_NOT_HOME',
        '2026-08-10 12:16:00'
    ),
    (
        '10000000000004',
        'OUT_FOR_DELIVERY',
        '2026-08-10 14:15:00',
        'ST',
        '102',
        NULL,
        '2026-08-10 14:16:00'
    ),
    (
        '10000000000004',
        'DELIVERY_FAILED',
        '2026-08-10 17:20:00',
        'ST',
        '102',
        'PHONE_UNREACHABLE',
        '2026-08-10 17:21:00'
    ),


    -- 10000000000005
    (
        '10000000000005',
        'PICKED_UP',
        '2026-08-10 08:20:00',
        'RI',
        NULL,
        NULL,
        '2026-08-10 08:21:00'
    ),
    (
        '10000000000005',
        'OUT_FOR_DELIVERY',
        '2026-08-10 10:10:00',
        'RI',
        '201',
        NULL,
        '2026-08-10 10:11:00'
    ),
    (
        '10000000000005',
        'DELIVERY_FAILED',
        '2026-08-10 13:30:00',
        'RI',
        '201',
        'REFUSED_BY_RECIPIENT',
        '2026-08-10 13:31:00'
    ),
    (
        '10000000000005',
        'RETURNED',
        '2026-08-10 18:00:00',
        'RI',
        NULL,
        NULL,
        '2026-08-10 18:01:00'
    ),


    -- 10000000000006
    (
        '10000000000006',
        'PICKED_UP',
        '2026-08-10 08:25:00',
        'RI',
        NULL,
        NULL,
        '2026-08-10 08:26:00'
    ),
    (
        '10000000000006',
        'DEPOT_IN',
        '2026-08-10 09:00:00',
        'RI',
        NULL,
        NULL,
        '2026-08-10 09:01:00'
    ),
    (
        '10000000000006',
        'DELIVERED',
        '2026-08-10 15:00:00',
        'RI',
        '203',
        NULL,
        '2026-08-10 15:01:00'
    ),


    -- 10000000000007
    (
        '10000000000007',
        'PICKED_UP',
        '2026-08-10 08:30:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 08:31:00'
    ),
    (
        '10000000000007',
        'OUT_FOR_DELIVERY',
        '2026-08-10 10:00:00',
        'ZAG',
        '010',
        NULL,
        '2026-08-10 10:01:00'
    ),


    -- 10000000000008
    (
        '10000000000008',
        'PICKED_UP',
        '2026-08-10 08:35:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 08:36:00'
    ),
    (
        '10000000000008',
        'OUT_FOR_DELIVERY',
        '2026-08-10 10:00:00',
        'ZAG',
        '011',
        NULL,
        '2026-08-10 10:01:00'
    ),
    (
        '10000000000008',
        'DELIVERY_FAILED',
        '2026-08-10 13:00:00',
        'ZAG',
        '011',
        'RECIPIENT_NOT_HOME',
        '2026-08-10 13:01:00'
    ),
    (
        '10000000000008',
        'DELIVERY_FAILED',
        '2026-08-10 13:00:00',
        'ZAG',
        '011',
        'RECIPIENT_NOT_HOME',
        '2026-08-10 13:02:00'
    ),


    -- 10000000000009
    (
        '10000000000009',
        'PICKED_UP',
        '2026-08-10 08:40:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 08:41:00'
    ),
    (
        '10000000000009',
        'DEPOT_IN',
        '2026-08-10 09:00:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 09:01:00'
    ),
    (
        '10000000000009',
        'DEPOT_IN',
        '2026-08-10 09:00:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 09:02:00'
    ),
    (
        '10000000000009',
        'OUT_FOR_DELIVERY',
        '2026-08-10 10:00:00',
        'ZAG',
        '012',
        NULL,
        '2026-08-10 10:01:00'
    ),
    (
        '10000000000009',
        'DELIVERED',
        '2026-08-10 14:00:00',
        'ZAG',
        '012',
        NULL,
        '2026-08-10 14:01:00'
    ),
    (
        '10000000000010',
        'PICKED_UP',
        '2026-08-10 08:45:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 08:46:00'
    ),
    (
        '10000000000010',
        'OUT_FOR_DELIVERY',
        '2026-08-10 10:00:00',
        'ZAG',
        '013',
        NULL,
        '2026-08-10 10:01:00'
    ),
    (
        '10000000000010',
        'DELIVERED',
        '2026-08-10 16:00:00',
        'ZAG',
        '013',
        NULL,
        '2026-08-10 16:01:00'
    ),
    (
        '10000000000010',
        'DELIVERY_FAILED',
        '2026-08-10 12:00:00',
        'ZAG',
        '013',
        'RECIPIENT_NOT_HOME',
        '2026-08-10 17:10:00'
    ),


    -- 10000000000011
    (
        '10000000000011',
        'PICKED_UP',
        '2026-08-10 08:50:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 08:51:00'
    ),
    (
        '10000000000011',
        'OUT_FOR_DELIVERY',
        '2026-08-10 10:15:00',
        'ZAG',
        '014',
        NULL,
        '2026-08-10 10:16:00'
    ),
    (
        '10000000000011',
        'DELIVERY_FAILED',
        '2026-08-10 15:00:00',
        'ZAG',
        '014',
        'RECIPIENT_NOT_HOME',
        '2026-08-10 15:01:00'
    ),
    (
        '10000000000011',
        'OUT_FOR_DELIVERY',
        '2026-08-11 04:30:00',
        'ZAG',
        '015',
        NULL,
        '2026-08-11 04:31:00'
    ),
    (
        '10000000000011',
        'DELIVERED',
        '2026-08-11 05:30:00',
        'ZAG',
        '015',
        NULL,
        '2026-08-11 05:31:00'
    ),


    -- Pickup date is 2026-08-09
    -- 10000000000012
    (
        '10000000000012',
        'PICKED_UP',
        '2026-08-09 08:00:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-09 08:01:00'
    ),
    (
        '10000000000012',
        'OUT_FOR_DELIVERY',
        '2026-08-10 09:00:00',
        'ZAG',
        '020',
        NULL,
        '2026-08-10 09:01:00'
    ),
    (
        '10000000000012',
        'DELIVERED',
        '2026-08-10 12:00:00',
        'ZAG',
        '020',
        NULL,
        '2026-08-10 12:01:00'
    ),


    -- Pickup date is 2026-08-11
    -- 10000000000013
    (
        '10000000000013',
        'PICKED_UP',
        '2026-08-11 08:00:00',
        'ST',
        NULL,
        NULL,
        '2026-08-11 08:01:00'
    ),


    -- 10000000000014
    (
        '10000000000014',
        'PICKED_UP',
        '2026-08-10 08:55:00',
        'ST',
        NULL,
        NULL,
        '2026-08-10 08:56:00'
    ),
    (
        '10000000000014',
        'RETURNED',
        '2026-08-10 17:00:00',
        'ST',
        NULL,
        NULL,
        '2026-08-10 17:01:00'
    ),


    -- 10000000000015
    (
        '10000000000015',
        'PICKED_UP',
        '2026-08-10 09:00:00',
        'RI',
        NULL,
        NULL,
        '2026-08-10 09:01:00'
    ),
    (
        '10000000000015',
        'OUT_FOR_DELIVERY',
        '2026-08-10 10:00:00',
        'RI',
        '210',
        NULL,
        '2026-08-10 10:01:00'
    ),
    (
        '10000000000015',
        'DELIVERY_FAILED',
        '2026-08-10 11:30:00',
        'RI',
        '210',
        'RECIPIENT_NOT_HOME',
        '2026-08-10 11:31:00'
    ),
    (
        '10000000000015',
        'OUT_FOR_DELIVERY',
        '2026-08-10 13:00:00',
        'RI',
        '211',
        NULL,
        '2026-08-10 13:01:00'
    ),
    (
        '10000000000015',
        'DELIVERY_FAILED',
        '2026-08-10 15:00:00',
        'RI',
        '211',
        'PHONE_UNREACHABLE',
        '2026-08-10 15:01:00'
    ),
    (
        '10000000000015',
        'OUT_FOR_DELIVERY',
        '2026-08-10 16:00:00',
        'RI',
        '212',
        NULL,
        '2026-08-10 16:01:00'
    ),
    (
        '10000000000015',
        'DELIVERED',
        '2026-08-10 18:00:00',
        'RI',
        '212',
        NULL,
        '2026-08-10 18:01:00'
    ),


    -- 10000000000016
    (
        '10000000000016',
        'PICKED_UP',
        '2026-08-10 09:05:00',
        'RI',
        NULL,
        NULL,
        '2026-08-10 09:06:00'
    ),


    -- 10000000000017
    (
        '10000000000017',
        'PICKED_UP',
        '2026-08-10 09:10:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 09:11:00'
    ),
    (
        '10000000000017',
        'OUT_FOR_DELIVERY',
        '2026-08-10 10:30:00',
        'ZAG',
        '030',
        NULL,
        '2026-08-10 10:31:00'
    ),
    (
        '10000000000017',
        'DELIVERED',
        '2026-08-10 13:45:00',
        'ZAG',
        '030',
        NULL,
        '2026-08-10 13:46:00'
    ),


    -- 10000000000018
    (
        '10000000000018',
        'PICKED_UP',
        '2026-08-10 09:15:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 09:16:00'
    ),
    (
        '10000000000018',
        'OUT_FOR_DELIVERY',
        '2026-08-10 10:45:00',
        'ZAG',
        '031',
        NULL,
        '2026-08-10 10:46:00'
    ),
    (
        '10000000000018',
        'DELIVERY_FAILED',
        '2026-08-10 14:00:00',
        'ZAG',
        '031',
        'ADDRESS_NOT_FOUND',
        '2026-08-10 14:01:00'
    ),


    -- 10000000000019
    (
        '10000000000019',
        'PICKED_UP',
        '2026-08-10 09:20:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 09:21:00'
    ),
    (
        '10000000000019',
        'OUT_FOR_DELIVERY',
        '2026-08-10 11:00:00',
        'ZAG',
        '032',
        NULL,
        '2026-08-10 11:01:00'
    ),
    (
        '10000000000019',
        'DELIVERED',
        '2026-08-11 00:15:00',
        'ZAG',
        '032',
        NULL,
        '2026-08-11 00:16:00'
    ),


    -- 10000000000020
    (
        '10000000000020',
        'PICKED_UP',
        '2026-08-10 09:25:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 09:26:00'
    ),
    (
        '10000000000020',
        'DEPOT_IN',
        '2026-08-10 10:00:00',
        'ST',
        NULL,
        NULL,
        '2026-08-10 10:01:00'
    ),
    (
        '10000000000020',
        'OUT_FOR_DELIVERY',
        '2026-08-10 11:00:00',
        'ST',
        '110',
        NULL,
        '2026-08-10 11:01:00'
    ),
    (
        '10000000000020',
        'DELIVERED',
        '2026-08-10 16:00:00',
        'ST',
        '110',
        NULL,
        '2026-08-10 16:01:00'
    ),


    -- 10000000000021
    (
        '10000000000021',
        'PICKED_UP',
        '2026-08-10 09:30:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 09:31:00'
    ),
    (
        '10000000000021',
        'OUT_FOR_DELIVERY',
        '2026-08-10 11:15:00',
        'ZAG',
        '033',
        NULL,
        '2026-08-10 11:16:00'
    ),
    (
        '10000000000021',
        'DELIVERY_FAILED',
        '2026-08-10 13:00:00',
        'ZAG',
        '033',
        'RECIPIENT_NOT_HOME',
        '2026-08-10 13:01:00'
    ),
    (
        '10000000000021',
        'OUT_FOR_DELIVERY',
        '2026-08-10 15:00:00',
        'ZAG',
        '034',
        NULL,
        '2026-08-10 15:01:00'
    ),
    (
        '10000000000021',
        'DELIVERY_FAILED',
        '2026-08-10 17:00:00',
        'ZAG',
        '034',
        'REFUSED_BY_RECIPIENT',
        '2026-08-10 17:01:00'
    ),
    (
        '10000000000021',
        'RETURNED',
        '2026-08-10 19:00:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 19:01:00'
    ),


    -- 10000000000022
    (
        '10000000000022',
        'PICKED_UP',
        '2026-08-10 09:35:00',
        'ST',
        NULL,
        NULL,
        '2026-08-10 09:36:00'
    ),
    (
        '10000000000022',
        'OUT_FOR_DELIVERY',
        '2026-08-10 11:30:00',
        'ST',
        '115',
        NULL,
        '2026-08-10 11:31:00'
    ),
    (
        '10000000000022',
        'DELIVERY_FAILED',
        '2026-08-10 14:00:00',
        'ST',
        '115',
        'RECIPIENT_NOT_HOME',
        '2026-08-10 14:01:00'
    ),
    (
        '10000000000022',
        'DELIVERED',
        '2026-08-10 17:30:00',
        'ST',
        '115',
        NULL,
        '2026-08-10 17:31:00'
    ),


    -- 10000000000023
    (
        '10000000000023',
        'PICKED_UP',
        '2026-08-10 09:40:00',
        'RI',
        NULL,
        NULL,
        '2026-08-10 09:41:00'
    ),
    (
        '10000000000023',
        'DELIVERY_FAILED',
        '2026-08-10 15:00:00',
        'RI',
        '220',
        'ADDRESS_NOT_FOUND',
        '2026-08-10 15:01:00'
    ),


    -- 10000000000024
    (
        '10000000000024',
        'PICKED_UP',
        '2026-08-10 09:45:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 09:46:00'
    ),
    (
        '10000000000024',
        'OUT_FOR_DELIVERY',
        '2026-08-10 11:00:00',
        'ZAG',
        '035',
        NULL,
        '2026-08-10 11:01:00'
    ),
    (
        '10000000000024',
        'DELIVERED',
        '2026-08-10 17:00:00',
        'ZAG',
        '035',
        NULL,
        '2026-08-10 17:01:00'
    ),
    (
        '10000000000024',
        'DEPOT_IN',
        '2026-08-10 10:00:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 18:00:00'
    ),


    -- 10000000000025
    (
        '10000000000025',
        'PICKED_UP',
        '2026-08-10 09:50:00',
        'ZAG',
        NULL,
        NULL,
        '2026-08-10 09:51:00'
    ),
    (
        '10000000000025',
        'OUT_FOR_DELIVERY',
        '2026-08-10 11:30:00',
        'ZAG',
        '036',
        NULL,
        '2026-08-10 11:31:00'
    ),
    (
        '10000000000025',
        'DELIVERY_FAILED',
        '2026-08-10 13:30:00',
        'ZAG',
        '036',
        'RECIPIENT_NOT_HOME',
        '2026-08-10 13:31:00'
    ),
    (
        '10000000000025',
        'OUT_FOR_DELIVERY',
        '2026-08-10 15:30:00',
        'ZAG',
        '037',
        NULL,
        '2026-08-10 15:31:00'
    ),
    (
        '10000000000025',
        'DELIVERED',
        '2026-08-10 18:30:00',
        'ZAG',
        '037',
        NULL,
        '2026-08-10 18:31:00'
    )
)

INSERT INTO parcel_events (
    parcel_id,
    event_code,
    event_time,
    depot_id,
    tour,
    reason_code,
    created_at
)
SELECT
    p.id,
    e.event_code,
    e.event_time::TIMESTAMP,
    d.id,
    e.tour,
    e.reason_code,
    e.created_at::TIMESTAMP
FROM event_data e
JOIN parcels p
    ON p.parcel_number = e.parcel_number
LEFT JOIN depots d
    ON d.code = e.depot_code;


-- ============================================================
-- GENERATED PARCELS
-- ============================================================

INSERT INTO parcels (
    parcel_number,
    customer_id,
    receiver_name,
    receiver_country,
    receiver_zip,
    receiver_city,
    cod_amount,
    pickup_date,
    created_at
)
SELECT
    '2' || LPAD(gs::TEXT, 13, '0'),

    ((gs - 1) % 5) + 1,

    'Test Receiver ' || gs,

    'HRV',

    CASE
        WHEN gs % 4 = 0 THEN '10000'
        WHEN gs % 4 = 1 THEN '21000'
        WHEN gs % 4 = 2 THEN '51000'
        ELSE '31000'
    END,

    CASE
        WHEN gs % 4 = 0 THEN 'Zagreb'
        WHEN gs % 4 = 1 THEN 'Split'
        WHEN gs % 4 = 2 THEN 'Rijeka'
        ELSE 'Osijek'
    END,

    CASE
        WHEN gs % 4 = 0
            THEN ROUND((gs * 2.35)::NUMERIC, 2)
        ELSE 0
    END,

    DATE '2026-08-10',

    TIMESTAMP '2026-08-10 06:00:00'
        + (gs * INTERVAL '1 minute')

FROM generate_series(1, 60) AS gs;


-- ============================================================
-- GENERATED BASE EVENTS
-- ============================================================

WITH generated AS (
    SELECT
        gs,
        p.id AS parcel_id,
        ((gs - 1) % 3) + 1 AS depot_id,

        LPAD(
            (((gs - 1) % 20) + 1)::TEXT,
            3,
            '0'
        ) AS tour

    FROM generate_series(1, 60) AS gs

    JOIN parcels p
        ON p.parcel_number =
           '2' || LPAD(gs::TEXT, 13, '0')
)

INSERT INTO parcel_events (
    parcel_id,
    event_code,
    event_time,
    depot_id,
    tour,
    reason_code,
    created_at
)

SELECT
    parcel_id,
    'PICKED_UP',
    TIMESTAMP '2026-08-10 08:00:00'
        + (gs * INTERVAL '1 minute'),
    depot_id,
    NULL,
    NULL,
    TIMESTAMP '2026-08-10 08:05:00'
        + (gs * INTERVAL '1 minute')
FROM generated

UNION ALL

SELECT
    parcel_id,
    'DEPOT_IN',
    TIMESTAMP '2026-08-10 09:00:00'
        + (gs * INTERVAL '1 minute'),
    depot_id,
    NULL,
    NULL,
    TIMESTAMP '2026-08-10 09:05:00'
        + (gs * INTERVAL '1 minute')
FROM generated

UNION ALL

SELECT
    parcel_id,
    'OUT_FOR_DELIVERY',
    TIMESTAMP '2026-08-10 10:00:00'
        + (gs * INTERVAL '1 minute'),
    depot_id,
    tour,
    NULL,
    TIMESTAMP '2026-08-10 10:05:00'
        + (gs * INTERVAL '1 minute')
FROM generated;


-- ============================================================
-- GENERATED SUCCESSFUL DELIVERIES
-- ============================================================

WITH generated AS (
    SELECT
        gs,
        p.id AS parcel_id,
        ((gs - 1) % 3) + 1 AS depot_id,

        LPAD(
            (((gs - 1) % 20) + 1)::TEXT,
            3,
            '0'
        ) AS tour

    FROM generate_series(1, 60) AS gs

    JOIN parcels p
        ON p.parcel_number =
           '2' || LPAD(gs::TEXT, 13, '0')
)

INSERT INTO parcel_events (
    parcel_id,
    event_code,
    event_time,
    depot_id,
    tour,
    reason_code,
    created_at
)
SELECT
    parcel_id,
    'DELIVERED',

    TIMESTAMP '2026-08-10 14:00:00'
        + (gs * INTERVAL '1 minute'),

    depot_id,
    tour,
    NULL,

    TIMESTAMP '2026-08-10 14:05:00'
        + (gs * INTERVAL '1 minute')

FROM generated

WHERE gs % 5 <> 0;


-- ============================================================
-- GENERATED FAILED DELIVERIES
-- ============================================================

WITH generated AS (
    SELECT
        gs,
        p.id AS parcel_id,
        ((gs - 1) % 3) + 1 AS depot_id,

        LPAD(
            (((gs - 1) % 20) + 1)::TEXT,
            3,
            '0'
        ) AS tour

    FROM generate_series(1, 60) AS gs

    JOIN parcels p
        ON p.parcel_number =
           '2' || LPAD(gs::TEXT, 13, '0')
)

INSERT INTO parcel_events (
    parcel_id,
    event_code,
    event_time,
    depot_id,
    tour,
    reason_code,
    created_at
)
SELECT
    parcel_id,
    'DELIVERY_FAILED',

    TIMESTAMP '2026-08-10 13:00:00'
        + (gs * INTERVAL '1 minute'),

    depot_id,
    tour,

    CASE
        WHEN gs % 3 = 0 THEN 'ADDRESS_NOT_FOUND'
        WHEN gs % 3 = 1 THEN 'RECIPIENT_NOT_HOME'
        ELSE 'PHONE_UNREACHABLE'
    END,

    TIMESTAMP '2026-08-10 13:05:00'
        + (gs * INTERVAL '1 minute')

FROM generated

WHERE gs % 5 = 0;


-- ============================================================
-- GENERATED SECOND DELIVERY ATTEMPTS
-- ============================================================

WITH generated AS (
    SELECT
        gs,
        p.id AS parcel_id,
        ((gs - 1) % 3) + 1 AS depot_id,

        LPAD(
            (((gs - 1) % 20) + 21)::TEXT,
            3,
            '0'
        ) AS tour

    FROM generate_series(1, 60) AS gs

    JOIN parcels p
        ON p.parcel_number =
           '2' || LPAD(gs::TEXT, 13, '0')
)

INSERT INTO parcel_events (
    parcel_id,
    event_code,
    event_time,
    depot_id,
    tour,
    reason_code,
    created_at
)

SELECT
    parcel_id,
    'OUT_FOR_DELIVERY',

    TIMESTAMP '2026-08-10 15:00:00'
        + (gs * INTERVAL '1 minute'),

    depot_id,
    tour,
    NULL,

    TIMESTAMP '2026-08-10 15:05:00'
        + (gs * INTERVAL '1 minute')

FROM generated

WHERE
    gs % 10 = 0
    AND gs % 15 <> 0

UNION ALL

SELECT
    parcel_id,
    'DELIVERED',

    TIMESTAMP '2026-08-10 17:00:00'
        + (gs * INTERVAL '1 minute'),

    depot_id,
    tour,
    NULL,

    TIMESTAMP '2026-08-10 17:05:00'
        + (gs * INTERVAL '1 minute')

FROM generated

WHERE
    gs % 10 = 0
    AND gs % 15 <> 0;


-- ============================================================
-- GENERATED RETURNS
-- ============================================================

WITH generated AS (
    SELECT
        gs,
        p.id AS parcel_id,
        ((gs - 1) % 3) + 1 AS depot_id

    FROM generate_series(1, 60) AS gs

    JOIN parcels p
        ON p.parcel_number =
           '2' || LPAD(gs::TEXT, 13, '0')
)

INSERT INTO parcel_events (
    parcel_id,
    event_code,
    event_time,
    depot_id,
    tour,
    reason_code,
    created_at
)
SELECT
    parcel_id,
    'RETURNED',

    TIMESTAMP '2026-08-10 18:00:00'
        + (gs * INTERVAL '1 minute'),

    depot_id,
    NULL,
    NULL,

    TIMESTAMP '2026-08-10 18:05:00'
        + (gs * INTERVAL '1 minute')

FROM generated

WHERE gs % 15 = 0;


COMMIT;
