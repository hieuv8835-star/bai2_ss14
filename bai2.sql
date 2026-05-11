
USE RikkeiClinicDB;
-- Phần A: Phân tích
/*
Trường hợp bệnh nhân bị “mất khỏi hệ thống” do đã rời giường cũ nhưng chưa được gán sang giường mới đang vi phạm tính chất Atomicity (Tính nguyên tử) trong ACID.

Vì transaction phải được thực hiện toàn bộ hoặc không thực hiện gì cả, nhưng hiện tại dữ liệu chỉ hoàn thành một phần.

*/
-- Phần B: Sửa chữa mã nguồn
DROP PROCEDURE IF EXISTS TransferBed;

DELIMITER // 
	CREATE PROCEDURE TransferBed(
		IN p_patient_id INT,
		IN p_new_bed_id INT
    ) 
    BEGIN 
		DECLARE EXIT HANDLER FOR SQLEXCEPTION
        BEGIN 
			ROLLBACK ; 
            SELECT 'Chuyen giuong that bai! Du lieu da duoc khoi phuc.' AS message;
		END ; 
        START TRANSACTION ; 
			-- giải phóng dường cũ 
            UPDATE Beds
            SET patient_id = NULL
			WHERE patient_id = p_patient_id;
			
            -- gán bệnh nhân 
            UPDATE Beds
		SET patient_id = p_patient_id
		WHERE bed_id = p_new_bed_id;
        
        COMMIT ; 
    END // 
DELIMITER ; 

/*
AUTOMICIRY : TÍNH NGUYÊN TỬ 
CONSISTENCY : TÍNH NHẤT QUÁN 
ISOLATION : TÍNH CÔ LẬP 
DURABILITY : TÍNH BỀN VỮNG 

*/



