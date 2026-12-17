-- creating and  defining carebase database
create database CareBase;


-- calling and using the database we created
use CareBase;


-- For data normalization : the database is organized into seperate tables
-- (Patients, Doctors, Appointments, Bills, Medical_records), every record oor
-- information is stored separetely to reduce data duplication and improve
-- data consistency (respect to the third normal form 3NF) 
-- Primary keys uniquely identify the tables while foreign keys establish
-- relationships between related tables.


-- creating the patients table
create table Patients (
 patient_id INT auto_increment primary key,
 full_name varchar (50) not null,
 age INT not null,
 gender varchar(20) not null,
 insurance varchar (20) not null,
 phone_number varchar (20) not null,
 email varchar (20) not null,
 address varchar(30) not null,
 condition_status varchar (50) not null
 
 )
 
 
 -- updating email column to contain more characters 
 alter table patients modify column email varchar (250)

 
 -- creation of the doctors table
 create table Doctors (
 doctor_id INT auto_increment primary key,
 full_name VARCHAR (50) not null,
 phone_number varchar (20) not null,
 email varchar (20) not null,
 specialty varchar(30) not null

 )
 
 
  alter table doctors modify column email varchar (250)

  
  -- creation of the 'appointments' table
create table Appointments (
 appointment INT auto_increment primary key,
 appointment_date DATE not null,
 patient_id INT,
 doctor_id INT,
 foreign key (doctor_id) references Doctors(doctor_id),
 foreign key (patient_id) references Patients(patient_id)
 
)

 alter table appointments rename column appointment to appointment_id;


-- creation of the 'bills' table
create table Bills (
 bill_id INT auto_increment primary key,
 bill_date date not null,
 payment_method varchar(50) not null,
 amount decimal (10,2) not null,
 bill_status varchar (50) default 'pending',
 patient_id INT,
 foreign key (patient_id) references patients(patient_id)

 )

 
 -- creation of the 'medical_records' table
 create table Medical_records (
 medical_record_id INT auto_increment primary key,
 diagnosis varchar (50) not null,
 prescription varchar (50) not null,
 patient_id INT,
 doctor_id INT,
 foreign key (patient_id) references Patients(patient_id),
 foreign key (doctor_id) references Doctors(doctor_id)
 )

 
 alter table medical_records modify column prescription varchar (250)
 
 
 -- insertion of data in all the tables
 insert into patients(full_name, age, gender, insurance, phone_number, email, address, condition_status) values 
 ('Clara Bennett', 25, 'Female', 'TK', '1-012345', 'Claraben@gmail.com', 'Neukolln 1', 'Stomache'),
 ('Marcus Vance', 18, 'Male', 'TK', '23-012345', 'MarcusVance@gmail.com', 'Neukolln 2', 'Injuries'),
 ('Julian Nair', 30, 'Male', 'AOK', '1-012354', 'JulianNair@gmail.com', 'Neukolln 3', 'Belly ache'),
 ('Tessa Osei', 16, 'Female', 'AOK', '2-012345', 'TessaOsei@gmail.com', 'Neukolln 1', 'Cough and flu'),
 ('Caleb Brook', 12, 'Male', 'TK', '01-012345', 'CalebBrook@gmail.com', 'Platz 1', 'Fever'),
 ('Victor Delgado', 50, 'Male', 'AOK', '24-012435', 'VictorDelgado@gmail.com', 'Platz 2', 'Severe headache'),
 ('Leo Vance', 19, 'Male', 'AOK', '3-210345', 'LeoVance@gmail.com', 'Cosmo 2', 'Sleep problems'),
 ('Maya Novak', 20, 'Female', 'TK', '1-09876', 'MayaNovak@gmail.com', 'Cosmo 3', 'Skin problems'),
 ('Zoe Kim', 15, 'Female', 'TK', '4-985345', 'ZoeKim@gmail.com', 'Neukolln 4', 'Fertility'),
 ('Devon Carter', 22, 'Male', 'AOK', '2-89765', 'DevonCarter@gmail.com', 'Cosmo 3', 'Injuries')
 
 
 insert into doctors(full_name, phone_number, email, specialty) values 
 ('Sofia Rossi', '01-345673', 'DrSofiaRossi@yahoo.com', 'Gynecology'),
 ('Nora Diallo', '02-243567', 'DrNoraDiallo@yahoo.com', 'Generalist'),
 ('Mateo Laurent', '01-010203', 'DrMateoLaurent@yahoo.com', 'Otolaryngologist'),
 ('Desmond Smith', '03-626465', 'DrDesmondSmith@yahoo.com', 'Gynecology'),
 ('Kira Sollis', '25-878548', 'DrKiraSollis@yahoo.com', 'Dermatology'),
 ('Chloe Ludvig', '09-565758', 'DrChloeLudvig@yahoo.com', 'Psychotherapy')
 
 
 insert into appointments(appointment_date, patient_id, doctor_id) values 
 ('2026-10-28', 11, 2),
 ('2026-11-01', 12, 2),
 ('2026-11-09', 13, 2),
 ('2026-11-23', 14, 3),
 ('2026-11-24', 15, 2),
 ('2026-11-30', 16, 6),
 ('2026-12-01', 17, 6),
 ('2026-12-02', 18, 5),
 ('2026-12-01', 19, 4),
 ('2026-12-03', 20, 2)
 
 
 insert into bills(bill_date, payment_method, amount, bill_status, patient_id) values
 ('2026-10-28', 'Cash', 150.00, 'Paid', 11),
 ('2026-11-02', 'Card', 200.00, 'Pending',  12),
 ('2026-11-09', 'Card', 250.50, 'Paid', 13),
 ('2026-11-24', 'Cash', 223.00, 'Debt (-20)', 14),
 ('2026-11-28', 'Card', 86.00, 'Paid', 15),
 ('2026-11-30', 'Card', 100.00, 'Paid', 16),
 ('2026-12-01', 'Card', 270.60, 'Debt (-100.50)', 17),
 ('2026-12-02', 'Cash', 120.00, 'Paid', 18),
 ('2026-12-01', 'Card', 300.00, 'Pending', 19),
 ('2026-12-03', 'Cash', 145.00, 'Paid', 20)
 
 
 insert into medical_records (diagnosis, prescription, patient_id, doctor_id) values 
 ('Stomache acidity', 'Pantoprazol 20 mg',11, 2),
 ('Not severe injuries', 'Ibuprofen 500 mg',12, 2),
 ('Constipation','Constella 290 mcg', 13, 2),
 ('Bronchite','Azithromicine 10 mg', 14, 3),
 ('Malaria','Malarone 100 mg',15, 2),
 ('Migraine','Triptans 50 mg  rest', 16, 6),
 ('Insomnia','zolpidem', 17, 6),
 ('Eczema','Sunscreen cream spf50+', 18, 5),
 ('PCOS','Contraceptive pills',19, 4),
 ('Internal bleeding','Surgery', 20, 2)
 
 
 -- This query displays all the patients
 select * from patients
 
 
 -- This query displays the tables in our database
 show tables
 
 
 -- This query updates the address of one of our patient
 update patients set address= 'Mitte' 
 where full_name= 'Clara Bennett'
 
 
 select * from appointments
 
 -- This query deletes a row in the table 'appointments' where the specified condition meets the right data
 delete from appointments where patient_id= 20
  
 
 insert into appointments(appointment_date, patient_id, doctor_id) values
 ('2026-12-03', 20, 2)

-- This query displays 10 patients in an alphabetical order
  select patient_id, full_name, gender
  from patients order by full_name asc limit 10
	
 -- Query to display doctors' id and full name who have medical records
 select doctors.doctor_id, doctors.full_name from doctors 
 inner join medical_records on doctors.doctor_id = medical_records.doctor_id
 
 
 -- Query to display a patient's id and full name alongside his diagnosis and prescription
 select patients.patient_id, patients.full_name, medical_records.diagnosis, medical_records.prescription
 from patients inner join medical_records
 on medical_records.patient_id = patients.patient_id
 
 
 -- Query to display a patient's info alongside not only his diagnosis and prescription but also his appointment_date
  select patients.patient_id, patients.full_name, medical_records.diagnosis, medical_records.prescription, appointments.appointment_date
 from patients inner join medical_records
 on medical_records.patient_id = patients.patient_id
 inner join appointments on 
 appointments.patient_id= patients.patient_id
 
 
 -- this query uses a LEFT JOIN to identify patients who don't have an appointment
 select distinct p.patient_id, p.full_name, a.appointment_date
 from patients p
 left join appointments a on a.patient_id = p.patient_id
 where appointment_date is null
 
 -- This query uses a RIGHT JOIN to display patient's info including records that may not have a matching patient
   select patients.patient_id, patients.full_name, medical_records.diagnosis, medical_records.prescription
 from patients right join medical_records
 on medical_records.patient_id = patients.patient_id
 
 
 -- Query to count the number of doctors
 select count(*) as NumberOfDoctors
 from doctors
 
 
 -- counting the number of gynecologists in our database
  select count(specialty) as NumOfGynecologists
 from doctors where specialty= 'Gynecology'
 
 
 -- query to sum the column Amount from table Bills
 select sum(amount) as TotalAmount
 from bills
 
 
-- Query to find the average of the column Amount from Bills
 select avg(amount) as AverageAmount
 from bills
 
 
 -- Query to find the smallest amount in the Amount column from the table Bills
  select min(amount) as MinimuAmount
 from bills
 
 
 -- Query to find the maximum (biggest amount) in Amount column
  select max(amount) as MaximumAmount
 from bills
 
 
 -- stored procedure to book an appointment
 -- DELIMITER and BEGIN -- END were not used because they not recognised by MySQL and were raising errors
 create procedure BookAppointment(
  in p_appointment_date DATETIME,
  in p_patient_id INT,
  in p_doctor_id INT
  
 )
 
 insert into appointments(appointment_date, patient_id, doctor_id)  values 
 
	(p_appointment_date, p_patient_id, p_doctor_id);
 

-- calling the procedure
	 
call BookAppointment ("2026-12-13", 21, 2);
 
call BookAppointment ("2026-12-20", 11, 2);


 select * from appointments
 
 
 
 -- Trigger to ensure that the hospital cannot register a negative amount
 create trigger CheckBillAmount
 before insert on bills
 for each row
  
  if new.amount < 0 then
  signal sqlstate '45000'
  set message_text= 'Bill amount cannot be negative';
  
  end if;
 
  insert into bills(bill_date, payment_method, amount, bill_status, patient_id) values ("2026-12-13","cash", 100, 'Pending',21)
  
  
  
  -- query to display our procedure and triggers
  show procedure status;
  show triggers;
  
  
  
  -- creation of the hospital appointment overview
  create view Hospital_Appointment_View as 
  
  select 
       a.appointment,
       p.full_name as patient_name,
       d.full_name as doctor_name,
       a.appointment_date,
       b.amount,
       b.bill_status
       
  from appointments a
  inner join patients p on a.patient_id = p.patient_id 
  inner join doctors d on a.doctor_id = d. doctor_id 
  left join bills b on a.patient_id = b.patient_id 
       
  
  -- Query to display the result of the view
  select * from Hospital_Appointment_View;
