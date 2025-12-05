-- menghitung jumlah siswa di kelas --
SELECT classroom_id, COUNT(*) AS total_siswa
FROM classroom_students
GROUP BY classroom_id;

-- daftar mentor per kelas
SELECT classroom_mentors.classroom_id, classroom_mentors.mentor_id, users.name
FROM classroom_mentors
JOIN users ON users.id = classroom_mentors.mentor_id;

-- kehadiran siswa perjadwal
SELECT schedule_id, user_id, status
FROM attendances;

-- rekap kehadiran mingguan/bulanan per siswa
SELECT user_id, DATE_TRUNC('week', checked_at) AS minggu, COUNT(*) 
FROM attendances
GROUP BY user_id, minggu;

SELECT user_id, DATE_TRUNC('month', checked_at) AS bulan, COUNT(*) 
FROM attendances
GROUP BY user_id, bulan;

-- daftar materi yang digunakan perkelas
SELECT classroom_id, material_id
FROM material_classrooms;

-- daftar assignment per kelas + deadline + pembuat + jumlah submission
SELECT a.id, a.classroom_id, a.deadline,
       a.created_by,
       COUNT(s.id) AS submissions
FROM assignments a
LEFT JOIN assignment_submissions s ON s.assignment_id = a.id
GROUP BY a.id;

-- riwayat submission tugas per siswa
SELECT student_id, assignment_id, file_url
FROM assignment_submissions;

-- nilai siswa per assignment (grade list)
SELECT student_id, assignment_id, grade
FROM grades;

-- rata-rata nilai persiswa dalam satu kelas
SELECT u.id AS student_id,
       AVG(g.grade) AS rata2
FROM grades g
JOIN users u ON u.id = g.student_id
GROUP BY u.id;

-- daftar notifikasi per user
SELECT user_id, title, is_read
FROM notifications;
