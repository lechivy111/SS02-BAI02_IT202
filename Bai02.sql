-- Cập nhật cột Email thành NOT NULL
ALTER TABLE CUSTOMERS 
MODIFY Email VARCHAR(100) NOT NULL;

-- Thêm ràng buộc CHECK để chặn giá trị tuổi âm (dữ liệu rác)
ALTER TABLE CUSTOMERS 
ADD CONSTRAINT CHK_CustomerAge CHECK (Age > 0);

-- Nên thêm ràng buộc UNIQUE cho Email để tránh gửi trùng chiến dịch
ALTER TABLE CUSTOMERS 
ADD CONSTRAINT UC_Email UNIQUE (Email);