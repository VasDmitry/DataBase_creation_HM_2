-- Создаем таблицу отделов
CREATE TABLE IF NOT EXISTS department (
	dep_id SERIAL PRIMARY KEY,
	dep_name TEXT UNIQUE NOT NULL 
);

-- Создаем таблицу сотрудника
CREATE TABLE IF NOT EXISTS employee (
	emp_id SERIAL PRIMARY KEY,
	emp_name VARCHAR(80) NOT NULL,
	dep_id INTEGER REFERENCES department (dep_id)
);

-- Создаем таблицу начальников
CREATE TABLE IF NOT EXISTS department_head (
	dep_head_id SERIAL PRIMARY KEY,
	dep_id INTEGER REFERENCES department (dep_id),
	emp_id INTEGER REFERENCES employee (emp_id)
);

