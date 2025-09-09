Q1
CREATE TABLE departments (
    -> department_id INT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT '部署ID',
    -> name VARCHAR(20) NOT NULL COMMENT '部署名',
    -> created_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP COMMENT '作成日時',
    -> updated_at TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新日時',
    -> PRIMARY KEY (department_id)
    -> ) COMMENT='部署';

Q2
ALTER TABLE people
ADD COLUMN department_id INT UNSIGNED NULL AFTER email;


Q3
追加する部署一覧(departments)
 INSERT INTO departments (name, department_id)
    -> VALUES
    -> ('開発', 1),
    -> ('営業', 2),
    -> ('経理', 3),
    -> ('人事', 4),
    -> ('情報システム', 5),


追加する人の条件(people)
 INSERT INTO people (name, department_id)
    -> VALUES
    -> ('あ', 2),
    -> ('い', 2),
    -> ('う', 2),
    -> ('え', 1),
    -> ('お', 1),
    -> ('か', 1),
    -> ('き', 1),
    -> ('く', 3),
    -> ('け', 4),
    -> ('こ', 5);

追加する日報の条件(reports)
INSERT INTO reports (person_id, content)
    -> VALUES
    -> (13, 'ああああああああああ。'),
    -> (14, 'いいいいいいいいいい。'),
    -> (15, 'うううううううううう。'),
    -> (16, 'ええええええええええ。'),
    -> (17, 'おおおおおおおおおお。'),
    -> (18, 'かかかかかかかかかか。'),
    -> (19, 'きききききききききき。'),
    -> (20, 'くくくくくくくくくく。'),
    -> (21, 'けけけけけけけけけけ。'),
    -> (22, 'ここここここここここ。');

Q4
 UPDATE people
    -> SET department_id= 1
    -> WHERE department_id IS NULL;

Q5
UPDATE people set age = 20, gender = 1 where person_id = 13;
UPDATE people set age = 20, gender = 2 where person_id = 14;
UPDATE people set age = 30, gender = 1 where person_id = 15;
UPDATE people set age = 30, gender = 2 where person_id = 16;
UPDATE people set age = 40, gender = 1 where person_id = 17;
UPDATE people set age = 40, gender = 2 where person_id = 18;
UPDATE people set age = 50, gender = 1 where person_id = 19;
UPDATE people set age = 50, gender = 2 where person_id = 20;
UPDATE people set age = 60, gender = 1 where person_id = 21;
UPDATE people set age = 60, gender = 2 where person_id = 22;

SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;

Q6
peopleテーブルの`department_id` = 1のレコードの`name`, `email`, `age`カラムを表示し、表示されたレコードを created_at カラムの値で並べ替える

Q7
SELECT name FROM people WHERE (gender = 2 AND age BETWEEN 20 AND 29) OR  (gender = 1 AND age BETWEEN 40 AND 49);

Q8
SELECT name, age FROM people WHERE department_id = 2 ORDER BY age ASC;

Q9
SELECT AVG(age) AS average_age FROM people WHERE department_id = 1 AND gender = 2;

Q10
SELECT people.name, departments.name, reports.content FROM reports JOIN people ON people.person_id = reports.person_id JOIN departments ON departments.department_id = reports.person_id;

Q11
SELECT people.name FROM people LEFT OUTER JOIN reports ON  people.person_id = reports.person_id WHERE reports.content IS NULL;