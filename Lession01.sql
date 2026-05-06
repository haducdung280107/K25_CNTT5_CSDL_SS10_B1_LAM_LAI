-- 1,2. Tạo View chỉ chứa các cột cơ bản và thiết lập ràng buộc tuổi
CREATE VIEW Reception_Patient_View AS
SELECT 
    Patient_ID, 
    Full_Name, 
    Age, 
    Room_Number
FROM Patients
WHERE Age > 0
WITH CHECK OPTION;
-- 3.Kiểm thử dữ liệu:
SELECT * FROM Reception_Patient_View;
UPDATE Reception_Patient_View
SET Age = 28
WHERE Patient_ID = 1;

-- Kiểm tra lại để xác nhận thay đổi
SELECT * FROM Reception_Patient_View WHERE Patient_ID = 1;
UPDATE Reception_Patient_View
SET Age = -10
WHERE Patient_ID = 1;