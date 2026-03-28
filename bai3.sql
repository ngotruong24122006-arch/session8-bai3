
create table employees (
    emp_id serial primary key,
    emp_name varchar(100),
    job_level int,
    salary numeric
);

create or replace procedure adjust_salary(
    in p_emp_id int,
    out p_new_salary numeric
)
language plpgsql
as $$
declare
    v_salary numeric;
    v_level int;
begin

    select salary, job_level
    into v_salary, v_level
    from employees
    where emp_id = p_emp_id;

    if v_salary is null then
        raise exception 'employee not found';
    end if;

    if v_level = 1 then
        p_new_salary := v_salary * 1.05;
    elsif v_level = 2 then
        p_new_salary := v_salary * 1.10;
    elsif v_level = 3 then
        p_new_salary := v_salary * 1.15;
    else
        p_new_salary := v_salary;
    end if;

    update employees
    set salary = p_new_salary
    where emp_id = p_emp_id;

end;
$$;

call adjust_salary(3, null);