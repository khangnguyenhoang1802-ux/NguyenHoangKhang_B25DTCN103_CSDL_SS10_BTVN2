create table patients (
    patientid int auto_increment primary key,
    full_name varchar(255),
    phone varchar(20),
    age int,
    address varchar(255)
);

delimiter //
create procedure seedpatients()
begin
    declare i int default 1;
    while i <= 500000 do
        insert into patients (full_name, phone, age, address)
        values (concat('patient ', i), concat('090', i), floor(rand()*100), 'ho chi minh city');
        set i = i + 1;
    end while;
end //
delimiter ;

call seedpatients();

explain select * from patients where phone = '090250000';

create index idx_phone on patients(phone);

explain select * from patients where phone = '090250000';

delimiter //
create procedure testinsertspeed()
begin
    declare i int default 1;
    set @start_time = now(6);
    while i <= 1000 do
        insert into patients (full_name, phone, age, address)
        values ('new patient', concat('091', i), 30, 'hanoi');
        set i = i + 1;
    end while;
    set @end_time = now(6);
    select timediff(@end_time, @start_time) as execution_time;
end //
delimiter ;

call testinsertspeed();