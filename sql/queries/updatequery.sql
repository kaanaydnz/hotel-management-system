USE HotelManagementSystemDB;

-- This query marks housekeeping task 1 as completed.
UPDATE HousekeepingTask
SET    status = N'Completed'
WHERE  housekeeping_task_id = 1;

-- This query adds a manager reply to review 2.
UPDATE Review
SET    manager_reply = N'Geri bildiriminiz için teşekkür ederiz Selin Hanım, konaklamanızla ilgili gerekli aksiyonları alıyoruz.'
WHERE  review_id = 2;