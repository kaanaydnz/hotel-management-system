-- These queries create the HotelManagementSystemDB database and its tables with their keys and constraints.
CREATE DATABASE HotelManagementSystemDB;

USE HotelManagementSystemDB;

CREATE TABLE Location (
    location_id INT            IDENTITY (1, 1) PRIMARY KEY,
    country     NVARCHAR (100) NOT NULL,
    city        NVARCHAR (100) NOT NULL,
    district    NVARCHAR (100) NOT NULL,
    coordinates NVARCHAR (100) NULL
);

CREATE TABLE Hotel (
    hotel_id      INT            IDENTITY (1, 1) PRIMARY KEY,
    location_id   INT            NOT NULL,
    hotel_name    NVARCHAR (150) NOT NULL,
    hotel_type    NVARCHAR (50)  NOT NULL,
    address       NVARCHAR (255) NOT NULL,
    contact_phone NVARCHAR (30)  NOT NULL,
    CONSTRAINT FK_Hotel_Location FOREIGN KEY (location_id) REFERENCES Location (location_id)
);

CREATE TABLE RoomType (
    room_type_id    INT             IDENTITY (1, 1) PRIMARY KEY,
    hotel_id        INT             NOT NULL,
    type_name       NVARCHAR (100)  NOT NULL,
    capacity        INT             NOT NULL CHECK (capacity > 0),
    price_per_night DECIMAL (10, 2) NOT NULL CHECK (price_per_night >= 0),
    CONSTRAINT FK_RoomType_Hotel FOREIGN KEY (hotel_id) REFERENCES Hotel (hotel_id)
);

CREATE TABLE Room (
    room_id      INT           IDENTITY (1, 1) PRIMARY KEY,
    room_type_id INT           NOT NULL,
    room_number  NVARCHAR (20) NOT NULL,
    floor        INT           NOT NULL,
    status       NVARCHAR (30) DEFAULT 'Available' NOT NULL,
    CONSTRAINT FK_Room_RoomType FOREIGN KEY (room_type_id) REFERENCES RoomType (room_type_id)
);

CREATE TABLE Customer (
    customer_id INT            IDENTITY (1, 1) PRIMARY KEY,
    full_name   NVARCHAR (150) NOT NULL,
    email       NVARCHAR (150) NOT NULL UNIQUE,
    phone       NVARCHAR (30)  NOT NULL
);

CREATE TABLE Reservation (
    reservation_id INT             IDENTITY (1, 1) PRIMARY KEY,
    customer_id    INT             NOT NULL,
    room_id        INT             NOT NULL,
    check_in       DATE            NOT NULL,
    check_out      DATE            NOT NULL,
    guest_count    INT             NOT NULL CHECK (guest_count > 0),
    total_amount   DECIMAL (10, 2) NOT NULL CHECK (total_amount >= 0),
    status         NVARCHAR (30)   DEFAULT 'Confirmed' NOT NULL,
    CONSTRAINT FK_Reservation_Customer FOREIGN KEY (customer_id) REFERENCES Customer (customer_id),
    CONSTRAINT FK_Reservation_Room FOREIGN KEY (room_id) REFERENCES Room (room_id),
    CONSTRAINT CHK_Reservation_Dates CHECK (check_out > check_in)
);

CREATE TABLE Payment (
    payment_id     INT             IDENTITY (1, 1) PRIMARY KEY,
    reservation_id INT             NOT NULL,
    amount         DECIMAL (10, 2) NOT NULL CHECK (amount > 0),
    payment_date   DATETIME2       DEFAULT GETDATE() NOT NULL,
    payment_method NVARCHAR (50)   NOT NULL,
    CONSTRAINT FK_Payment_Reservation FOREIGN KEY (reservation_id) REFERENCES Reservation (reservation_id)
);

CREATE TABLE Review (
    review_id      INT             IDENTITY (1, 1) PRIMARY KEY,
    reservation_id INT             NOT NULL UNIQUE,
    overall_rating DECIMAL (2, 1)  NOT NULL CHECK (overall_rating BETWEEN 1.0 AND 5.0),
    comment        NVARCHAR (1000) NULL,
    manager_reply  NVARCHAR (1000) NULL,
    created_at     DATETIME2       DEFAULT GETDATE() NOT NULL,
    CONSTRAINT FK_Review_Reservation FOREIGN KEY (reservation_id) REFERENCES Reservation (reservation_id)
);

CREATE TABLE Service (
    service_id   INT             IDENTITY (1, 1) PRIMARY KEY,
    hotel_id     INT             NOT NULL,
    service_name NVARCHAR (120)  NOT NULL,
    price        DECIMAL (10, 2) NOT NULL CHECK (price >= 0),
    CONSTRAINT FK_Service_Hotel FOREIGN KEY (hotel_id) REFERENCES Hotel (hotel_id)
);

CREATE TABLE ServiceUsage (
    service_usage_id INT  IDENTITY (1, 1) PRIMARY KEY,
    reservation_id   INT  NOT NULL,
    service_id       INT  NOT NULL,
    quantity         INT  DEFAULT 1 NOT NULL CHECK (quantity > 0),
    usage_date       DATE DEFAULT CAST (GETDATE() AS DATE) NOT NULL,
    CONSTRAINT FK_ServiceUsage_Reservation FOREIGN KEY (reservation_id) REFERENCES Reservation (reservation_id),
    CONSTRAINT FK_ServiceUsage_Service FOREIGN KEY (service_id) REFERENCES Service (service_id)
);

CREATE TABLE Employee (
    employee_id INT             IDENTITY (1, 1) PRIMARY KEY,
    hotel_id    INT             NOT NULL,
    full_name   NVARCHAR (150)  NOT NULL,
    role        NVARCHAR (50)   NOT NULL,
    salary      DECIMAL (10, 2) NOT NULL CHECK (salary >= 0),
    CONSTRAINT FK_Employee_Hotel FOREIGN KEY (hotel_id) REFERENCES Hotel (hotel_id)
);

CREATE TABLE HousekeepingTask (
    housekeeping_task_id INT           IDENTITY (1, 1) PRIMARY KEY,
    room_id              INT           NOT NULL,
    employee_id          INT           NOT NULL,
    task_date            DATE          NOT NULL,
    status               NVARCHAR (30) DEFAULT 'Pending' NOT NULL,
    CONSTRAINT FK_HousekeepingTask_Room FOREIGN KEY (room_id) REFERENCES Room (room_id),
    CONSTRAINT FK_HousekeepingTask_Employee FOREIGN KEY (employee_id) REFERENCES Employee (employee_id)
);

CREATE TABLE MediaPhoto (
    photo_id     INT            IDENTITY (1, 1) PRIMARY KEY,
    hotel_id     INT            NULL,
    room_type_id INT            NULL,
    image_url    NVARCHAR (500) NOT NULL,
    photo_tag    NVARCHAR (100) NULL,
    caption      NVARCHAR (255) NULL,
    is_cover     BIT            DEFAULT 0 NOT NULL,
    CONSTRAINT FK_MediaPhoto_Hotel FOREIGN KEY (hotel_id) REFERENCES Hotel (hotel_id),
    CONSTRAINT FK_MediaPhoto_RoomType FOREIGN KEY (room_type_id) REFERENCES RoomType (room_type_id),
    CONSTRAINT CHK_MediaPhoto_Target CHECK (hotel_id IS NOT NULL
                                            OR room_type_id IS NOT NULL)
);