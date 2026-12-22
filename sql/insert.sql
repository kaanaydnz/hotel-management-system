USE HotelManagementSystemDB;

-- These queries insert sample data into the tables.
INSERT  INTO Location (
    country,
    city,
    district,
    coordinates
)
VALUES                (N'Türkiye', N'İstanbul', N'Beşiktaş', N'41.0422, 29.0083'),
                      (N'Türkiye', N'Antalya', N'Kaş', N'36.2025, 29.6414'),
                      (N'Türkiye', N'İzmir', N'Çeşme', N'38.3236, 26.3064');

INSERT  INTO Hotel (
    location_id,
    hotel_name,
    hotel_type,
    address,
    contact_phone
)
VALUES             (1, N'Bosphorus Breeze Hotel', N'City Hotel', N'Sinanpaşa Mah. Ihlamurdere Cad. No:42, Beşiktaş', N'+90 212 555 0101'),
                   (2, N'Lycia Cove Resort', N'Boutique Resort', N'Andifli Mah. Çukurbağ Yarımadası No:18, Kaş', N'+90 242 555 0202'),
                   (3, N'Aegean Wind Suites', N'Aparthotel', N'Alaçatı Mah. 12010 Sok. No:9, Çeşme', N'+90 232 555 0303');

INSERT  INTO RoomType (
    hotel_id,
    type_name,
    capacity,
    price_per_night
)
VALUES                (1, N'Standard Single', 1, 2800.00),
                      (1, N'Deluxe Bosphorus Double', 2, 4600.00),
                      (1, N'Executive Suite', 4, 7800.00),
                      (2, N'Sea View Bungalow', 2, 5400.00),
                      (2, N'Family Garden Villa', 4, 8900.00),
                      (3, N'Stone Courtyard Room', 2, 3900.00);

INSERT  INTO Room (
    room_type_id,
    room_number,
    floor,
    status
)
VALUES            (1, N'101', 1, N'Available'),
                  (1, N'102', 1, N'Occupied'),
                  (2, N'301', 3, N'Occupied'),
                  (2, N'302', 3, N'Cleaning'),
                  (3, N'501', 5, N'Available'),
                  (4, N'B12', 1, N'Occupied'),
                  (5, N'V04', 1, N'Available'),
                  (6, N'201', 2, N'Available');

INSERT  INTO Customer (
    full_name,
    email,
    phone
)
VALUES                (N'Zeynep Kaya', N'zeynep.kaya@example.com', N'+90 532 555 1101'),
                      (N'Mert Demir', N'mert.demir@example.com', N'+90 533 555 1102'),
                      (N'Elif Yılmaz', N'elif.yilmaz@example.com', N'+90 535 555 1103'),
                      (N'Emre Şahin', N'emre.sahin@example.com', N'+90 536 555 1104'),
                      (N'Selin Arslan', N'selin.arslan@example.com', N'+90 537 555 1105');

INSERT  INTO Reservation (
    customer_id,
    room_id,
    check_in,
    check_out,
    guest_count,
    total_amount,
    status
)
VALUES                   (1, 2, '2026-11-10', '2026-11-13', 1, 8400.00, N'Checked-In'),
                         (2, 3, '2026-11-11', '2026-11-14', 2, 13800.00, N'Checked-In'),
                         (3, 6, '2026-11-05', '2026-11-09', 2, 21600.00, N'Checked-Out'),
                         (4, 1, '2026-11-20', '2026-11-22', 1, 5600.00, N'Confirmed'),
                         (5, 8, '2026-11-01', '2026-11-04', 2, 11700.00, N'Checked-Out');

INSERT  INTO Payment (
    reservation_id,
    amount,
    payment_date,
    payment_method
)
VALUES               (1, 8400.00, '2026-11-10 14:15:00', N'Credit Card'),
                     (2, 7000.00, '2026-11-11 15:00:00', N'Credit Card'),
                     (2, 6800.00, '2026-11-12 10:30:00', N'Cash'),
                     (3, 21600.00, '2026-11-09 11:20:00', N'Bank Transfer'),
                     (4, 2800.00, '2026-11-15 16:45:00', N'Credit Card'),
                     (5, 11700.00, '2026-11-04 12:05:00', N'Credit Card');

INSERT  INTO Review (
    reservation_id,
    overall_rating,
    comment,
    manager_reply,
    created_at
)
VALUES              (3, 4.8, N'Deniz manzarası ve personel ilgisi harikaydı, kahvaltı çeşitleri artırılabilir.', N'Nazik yorumunuz için teşekkür ederiz Elif Hanım, kahvaltı menümüzü güncelliyoruz.', '2026-11-10 09:40:00'),
                    (5, 4.2, N'Oda temiz ve merkeziydi ancak akşam saatlerinde sokak biraz hareketliydi.', NULL, '2026-11-05 18:10:00');

INSERT  INTO Service (
    hotel_id,
    service_name,
    price
)
VALUES               (1, N'Open Buffet Breakfast', 650.00),
                     (1, N'Laundry & Ironing', 900.00),
                     (1, N'Airport Transfer', 1500.00),
                     (2, N'Sunset Boat Tour', 2200.00),
                     (2, N'Spa & Massage', 1800.00),
                     (3, N'Breakfast Tray', 550.00);

INSERT  INTO ServiceUsage (
    reservation_id,
    service_id,
    quantity,
    usage_date
)
VALUES                    (1, 1, 3, '2026-11-11'),
                          (2, 1, 4, '2026-11-12'),
                          (2, 2, 1, '2026-11-12'),
                          (3, 4, 2, '2026-11-07'),
                          (5, 6, 3, '2026-11-02');

INSERT  INTO Employee (
    hotel_id,
    full_name,
    role,
    salary
)
VALUES                (1, N'Ahmet Yılmaz', N'Hotel Manager', 75000.00),
                      (1, N'Deniz Korkmaz', N'Receptionist', 38000.00),
                      (1, N'Ayşe Çelik', N'Housekeeping', 32000.00),
                      (1, N'Fatma Aydın', N'Housekeeping', 32500.00),
                      (2, N'Burak Özdemir', N'Hotel Manager', 78000.00),
                      (2, N'Ceren Güneş', N'Receptionist', 39000.00),
                      (3, N'Hakan Kara', N'Receptionist', 37000.00);

INSERT  INTO HousekeepingTask (
    room_id,
    employee_id,
    task_date,
    status
)
VALUES                        (4, 3, '2026-11-13', N'In Progress'),
                              (1, 4, '2026-11-13', N'Completed'),
                              (2, 3, '2026-11-13', N'Pending'),
                              (6, 4, '2026-11-09', N'Completed');

INSERT  INTO MediaPhoto (
    hotel_id,
    room_type_id,
    image_url,
    photo_tag,
    caption,
    is_cover
)
VALUES                  (1, NULL, N'https://example.com/photos/bosphorus-lobby.jpg', N'Exterior & Lobby', N'Boğaz manzaralı ana giriş ve lobi', 1),
                        (NULL, 2, N'https://example.com/photos/deluxe-bosphorus.jpg', N'Room Showcase', N'Deluxe Bosphorus Double geniş oda görünümü', 1),
                        (2, NULL, N'https://example.com/photos/lycia-cove.jpg', N'Pool & Coast', N'Kaş koyuna bakan teras ve havuz alanı', 1),
                        (NULL, 4, N'https://example.com/photos/sea-bungalow.jpg', N'Room Showcase', N'Deniz manzaralı ahşap bungalow', 0);