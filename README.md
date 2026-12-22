# 🏨 Hotel Management System

A comprehensive, relational database-driven **Hotel Management System** built with **Microsoft SQL Server (MSSQL)** and accompanied by a lightweight **Node.js & Express** web demo interface.

This system centralizes hotel, location, customer, room, room type, reservation, payment, extra service, review, media photo, and employee operations into a single structured database to prevent double bookings and streamline daily workflows.

---

## ✨ Features & User Roles

The system supports three primary user roles defined in the `Employee` table:

* **Hotel Managers:** Oversee hotels, rooms, reservations, payments, employee records (including salaries), and respond to customer reviews (`manager_reply`).
* **Receptionists:** Register customers, create and manage reservations, assign rooms, record extra service usage, and process payments.
* **Housekeeping Employees:** View assigned room cleaning tasks and update task statuses (`Pending`, `In Progress`, `Completed`).

### Core Functionalities

* **Hotel & Location Management:** Manage multiple properties across different cities and districts.
* **Room & Room Type Management:** Define custom capacities, pricing per night, and real-time room statuses (`Available`, `Occupied`, `Cleaning`).
* **Reservation & Check-In/Out Management:** Prevents double bookings via date-conflict checks in stored procedures.
* **Payment Tracking:** Record partial or full payments using multiple methods (Credit Card, Cash, Bank Transfer).
* **Extra Services & Usage:** Track additional services (breakfast, laundry, airport transfer, spa, etc.) linked directly to reservations.
* **Housekeeping Task Tracking:** Assign and monitor room cleaning duties.
* **Reviews & Media Photos:** Collect customer ratings/comments with manager replies, and showcase properties/room types with tagged media photos.

---

## 📁 Project Structure

```text
hotel-management-system/
├── sql/
│   ├── create.sql                  # Database and table creation scripts (PKs, FKs, constraints)
│   ├── insert.sql                  # Sample data insertion script
│   └── queries/
│       ├── insertquery.sql         # Sample INSERT queries
│       ├── updatequery.sql         # Sample UPDATE queries
│       ├── deletequery.sql         # Sample DELETE queries
│       ├── selectquery.sql         # 5 analytical SELECT queries with JOINs & aggregations
│       └── views_procedures.sql    # 3 Views and 3 Stored Procedures
├── web/                            # Web demo interface connected to MSSQL
│   ├── public/
│   │   └── index.html              # Frontend UI
│   ├── server.js                   # Node.js / Express backend
│   └── package.json
└── README.md
```

---

## 🗄️ Database Architecture

### Tables (13 Entities)

`Location`, `Hotel`, `RoomType`, `Room`, `Customer`, `Reservation`, `Payment`, `Review`, `Service`, `ServiceUsage`, `Employee`, `HousekeepingTask`, `MediaPhoto`

### Views (Reporting)

* `vw_ReservationDetails`: Lists reservations with customer, hotel, and room details.
* `vw_RoomList`: Displays all rooms alongside their hotel, room type, capacity, nightly price, and current status.
* `vw_ServiceUsageDetails`: Shows extra services used per reservation and calculates total service costs.

### Stored Procedures (Automation & Validation)

* `sp_CreateReservation`: Checks for date conflicts on a room before creating a new reservation and automatically calculates the total amount based on the number of nights.
* `sp_AddPayment`: Inserts a payment record and returns the updated payment history for that reservation.
* `sp_Checkout`: Marks a reservation as `Checked-Out` and automatically updates the room status to `Cleaning`.

---

## 🚀 Getting Started

### Prerequisites

* [Microsoft SQL Server](https://www.microsoft.com/en-us/sql-server/) (Express, Developer, or Standard)
* [SQL Server Management Studio (SSMS)](https://aka.ms/ssmsfullsetup) or Azure Data Studio
* [Node.js](https://nodejs.org/) (v16 or higher recommended)

### 1. Database Setup

1. Open SSMS and connect to your SQL Server instance.
2. Execute the scripts in the following order:
   1. `sql/create.sql` (Creates `HotelManagementSystemDB` and all tables)
   2. `sql/insert.sql` (Populates the database with sample Turkish hotel data)
   3. `sql/queries/views_procedures.sql` (Creates the views and stored procedures)

### 2. Running the Web Demo

1. Navigate to the web directory:

   ```bash
   cd web
   ```

2. Install the dependencies:

   ```bash
   npm install
   ```

3. Configure your MSSQL connection credentials inside `server.js` (server, database, user, password).

4. Start the server:

   ```bash
   node server.js
   ```

5. Open your browser and visit `http://localhost:3000` (or the port specified in `server.js`).

---

## 🛠️ Tech Stack

* **Database:** Microsoft SQL Server (T-SQL)
* **Backend:** Node.js, Express, `mssql`
* **Frontend:** HTML5, CSS3, JavaScript