USE HotelManagementSystemDB;

-- This query adds a new customer.
INSERT  INTO Customer (
    full_name,
    email,
    phone
)
VALUES                (N'Caner Aksoy', N'caner.aksoy@example.com', N'+90 538 555 1106');

-- This query adds a laundry service usage to reservation 1.
INSERT  INTO ServiceUsage (
    reservation_id,
    service_id,
    quantity,
    usage_date
)
VALUES                    (1, 2, 1, '2026-11-12');