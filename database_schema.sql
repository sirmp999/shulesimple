-- 1. Ngazi na Madarasa
CREATE TABLE school_levels (id SERIAL PRIMARY KEY, name VARCHAR(50) NOT NULL);
INSERT INTO school_levels (name) VALUES ('Chekechea'), ('Msingi'), ('Sekondari');

CREATE TABLE classes (id SERIAL PRIMARY KEY, level_id INT REFERENCES school_levels(id), name VARCHAR(50) NOT NULL);
INSERT INTO classes (level_id, name) VALUES 
(1, 'Baby Class'), (1, 'Middle Class'), (1, 'Pre-Unit'),
(2, 'Darasa la I'), (2, 'Darasa la II'), (2, 'Darasa la III'), (2, 'Darasa la IV'),
(2, 'Darasa la V'), (2, 'Darasa la VI'), (2, 'Darasa la VII'),
(3, 'Form I'), (3, 'Form II'), (3, 'Form III'), (3, 'Form IV');

-- 2. Watumiaji na Vyeo (Roles)
CREATE TABLE user_profiles (
  id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  role VARCHAR(30) NOT NULL CHECK (role IN ('Admin', 'Mtaaluma', 'Mhasibu', 'Mwalimu')),
  phone VARCHAR(20),
  created_at TIMESTAMP DEFAULT NOW()
);

-- 3. Wanafunzi
CREATE TABLE students (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  admission_no VARCHAR(20) UNIQUE NOT NULL,
  full_name VARCHAR(100) NOT NULL,
  gender VARCHAR(10) NOT NULL,
  class_id INT REFERENCES classes(id),
  parent_name VARCHAR(100),
  parent_phone VARCHAR(20),
  annual_fee NUMERIC DEFAULT 0,
  created_at TIMESTAMP DEFAULT NOW()
);

-- 4. Masomo na Alama za Mitihani
CREATE TABLE subjects (id SERIAL PRIMARY KEY, name VARCHAR(50) NOT NULL);
INSERT INTO subjects (name) VALUES ('Hisabati / Math'), ('Kiswahili'), ('English'), ('Sayansi / Science'), ('Maarifa ya Jamii / Civics'), ('Historia / History'), ('Jiografia / Geography');

CREATE TABLE exam_results (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  student_id UUID REFERENCES students(id) ON DELETE CASCADE,
  subject_id INT REFERENCES subjects(id),
  term VARCHAR(30) NOT NULL,
  score NUMERIC CHECK (score >= 0 AND score <= 100),
  grade VARCHAR(2),
  created_at TIMESTAMP DEFAULT NOW()
);

-- 5. Mahudhurio
CREATE TABLE attendance (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  student_id UUID REFERENCES students(id) ON DELETE CASCADE,
  attendance_date DATE DEFAULT CURRENT_DATE,
  status VARCHAR(20) CHECK (status IN ('Yupo', 'Hayupo', 'Ruhusa')),
  UNIQUE(student_id, attendance_date)
);

-- 6. Malipo ya Ada (Fedha)
CREATE TABLE fee_payments (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  receipt_no VARCHAR(30) UNIQUE NOT NULL,
  student_id UUID REFERENCES students(id) ON DELETE CASCADE,
  amount_paid NUMERIC NOT NULL,
  payment_method VARCHAR(30),
  payment_date DATE DEFAULT CURRENT_DATE
);

-- 7. Matangazo
CREATE TABLE notices (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title VARCHAR(150) NOT NULL,
  content TEXT NOT NULL,
  posted_by VARCHAR(100),
  created_at TIMESTAMP DEFAULT NOW()
);
