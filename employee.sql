create table departments
(
department_id smallint constraint pk_dept_id primary key,
department_name varchar(50)
)

create table employees(
emp_id smallint primary key,
emp_name varchar(50),
dept_id smallint constraint 
fk_emp_dept_dept_id foreign key(dept_id) 
references departments(department_id)
)

create table projects(
project_id smallint,
project_name varchar(50)
)

alter table projects
alter column project_id smallint NOT NULL

ALTER table projects
add constraint pk_project_id primary key(project_id)

