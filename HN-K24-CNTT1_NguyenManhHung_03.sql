drop database if exists hakathon_01;
create database hakathon_01;
use hakathon_01;

drop table if exists patients;
drop table if exists doctors;
drop table if exists department;
drop table if exists appointment;

create table patients (
    patient_id varchar(5) primary key,
    patient_full_name varchar(100) not null,
    patient_dob date not null,
    patient_gender varchar(10) not null,
    patient_phone varchar(15) unique
);

create table doctors (
    doctor_id varchar(5) primary key,
    doctor_full_name varchar(100) not null,
    doctor_specialty varchar(50) not null,
    doctor_phone varchar(15) unique
);

create table department (
	department_id varchar(5) primary key,
    department_name varchar(100) not null unique,
    department_location varchar(100) not null
);

create table appointment (
	appointment_id int primary key auto_increment,
    patient_id varchar(5),
    doctor_id varchar(5),
    department_id varchar(5),
    appointment_date datetime not null,
    appointment_status varchar(20) not null,
    foreign key (patient_id) references patients(patient_id),
    foreign key (doctor_id) references doctors(doctor_id),
    foreign key (department_id) references department(department_id)
);

insert into patients (patient_id, patient_full_name, patient_dob, patient_gender, patient_phone)
values
    ('P001', 'Nguyễn Văn An', '1995-03-15', 'Nam', '0912345678'),
    ('P002', 'Trần Thị Bích', '1998-07-22', 'Nữ', '0923456789'),
    ('P003', 'Lê Hoàng Minh', '1987-11-05', 'Nam', '0934567890'),
    ('P004', 'Phạm Thu Hà', '2000-01-18', 'Nữ', '0945678901'),
    ('P005', 'Võ Quốc Huy', '1992-09-30', 'Nam', '0956789012');

insert into doctors(doctor_id, doctor_full_name, doctor_specialty, doctor_phone)
values
    ('D001', 'BS. Nguyễn Thanh Tùng', 'Nội khoa', '0901112222'),
    ('D002', 'BS. Trần Minh Đức', 'Ngoại khoa', '0902223333'),
    ('D003', 'BS. Lê Thị Lan', 'Nhi khoa', '0903334444'),
    ('D004', 'BS. Phạm Quốc Bảo', 'Tim mạch', '0904445555'),
    ('D005', 'BS. Võ Hoàng Yến', 'Da liễu', '0905556666');

insert into department(department_id, department_name, department_location)
values
	('DP01', 'Khoa Nội', 'Tầng 1'),
    ('DP02', 'Khoa Ngoại', 'Tầng 2'),
    ('DP03', 'Khoa Nhi', 'Tầng 3'),
    ('DP04', 'Khoa Tim mạch', 'Tầng 4'),
    ('DP05', 'Khoa Da liễu', 'Tầng 5');
    
insert into appointment (appointment_id, patient_id, doctor_id, department_id, appointment_date, appointment_status)
values
	(1, 'P001', 'D001', 'DP01', '2025-10-01', 'Completed'),
    (2, 'P002', 'D003', 'DP03', '2025-10-02', 'Completed'),
    (3, 'P003', 'D004', 'DP04', '2025-10-03', 'Pending'),
    (4, 'P004', 'D002', 'DP02', '2025-10-04', 'Cancelled'),
    (5, 'P005', 'D005', 'DP05', '2025-10-05', 'Completed');

update patients set patient_phone = '096536868' where patient_id = 'P003';
update appointment set appointment_status = 'Cancelled' where appointment_id = 3;
delete from appointment where appointment_status = 'Cancelled' and appointment_date < '2025-10-04';

select * from patients;
select * from appointment;

select appointment_id, appointment_date, appointment_status from appointment
where appointment_status = 'Completed' and appointment_date > '2025-10-01';

select patient_full_name, patient_phone from patients
where patient_phone like '09%';

select appointment_id, patient_id, appointment_date from appointment
order by appointment_date desc;

select * from appointment 
where appointment_status = 'Completed' limit 3;

select ap.appointment_id, pa.patient_full_name, do.doctor_id, ap.appointment_date from appointment ap, patients pa, doctors do
where ap.patient_id = pa.patient_id and ap.doctor_id = do.doctor_id and ap.appointment_status = 'Completed';

select do.doctor_id, do.doctor_full_name, ap.appointment_id from doctors do 
left join appointment ap on do.doctor_id = ap.doctor_id;

select appointment_status, count(*) as Total_Appointment from appointment group by appointment_status;

select pa.patient_id, pa.patient_full_name, count(*) as Count_Appointment from appointment ap
join patients pa on pa.patient_id = ap.patient_id group by pa.patient_id, pa.patient_full_name
having Count_Appointment >= 2;

select appointment_id, appointment_date, doctor_id from appointment
where appointment_date > (
    select avg(appointment_date) from appointment
);

select pa.patient_full_name, pa.patient_phone from patients pa
join appointment ap on pa.patient_id = ap.patient_id
join department de on ap.department_id = de.department_id
where de.department_name = 'Khoa Nội';

select ap.appointment_id, pa.patient_full_name, do.doctor_full_name, de.department_name, ap.appointment_status
from appointment ap, patients pa, doctors do, department de
where ap.patient_id = pa.patient_id and ap.doctor_id = do.doctor_id and ap.department_id = de.department_id;