<?php
include 'db.php';

$action = $_GET['action'] ?? '';

/* FETCH STUDENTS */
if ($action === 'fetch') {
    $result = mysqli_query($conn, "SELECT * FROM students");
    $students = mysqli_fetch_all($result, MYSQLI_ASSOC);
    echo json_encode($students);
}

/* ADD STUDENT */
if ($action === 'add') {
    $student_id        = $_POST['student_id'];
    $first_name        = $_POST['first_name'];
    $middle_name       = $_POST['middle_name'];
    $surname           = $_POST['surname'];
    $dob               = $_POST['dob'];
    $gender            = $_POST['gender'];
    $age               = $_POST['age'];
    $course            = $_POST['course'];
    $year_level        = $_POST['year_level'];
    $section           = $_POST['section'];
    $contact_number    = $_POST['contact_number'];
    $email_address     = $_POST['email_address'];
    $parent_name       = $_POST['parent_name'];
    $emergency_contact = $_POST['emergency_contact'];

    // Handle picture upload
    $student_picture = null;
    if(isset($_FILES['student_picture']) && $_FILES['student_picture']['error'] === 0){
        $targetDir = "uploads/";
        if(!is_dir($targetDir)) mkdir($targetDir, 0755, true);
        $fileName = time() . '_' . basename($_FILES['student_picture']['name']);
        $targetFilePath = $targetDir . $fileName;
        move_uploaded_file($_FILES['student_picture']['tmp_name'], $targetFilePath);
        $student_picture = $fileName;
    }

    mysqli_query($conn, "INSERT INTO students 
        (student_id, first_name, middle_name, surname, dob, gender, age, course, year_level, section, contact_number, email_address, parent_name, emergency_contact, student_picture)
        VALUES 
        ('$student_id', '$first_name', '$middle_name', '$surname', '$dob', '$gender', '$age', '$course', '$year_level', '$section', '$contact_number', '$email_address', '$parent_name', '$emergency_contact', '$student_picture')
    ");
}

/* UPDATE STUDENT */
if ($action === 'update') {
    $id                = $_POST['id'];
    $student_id        = $_POST['student_id'];
    $first_name        = $_POST['first_name'];
    $middle_name       = $_POST['middle_name'];
    $surname           = $_POST['surname'];
    $dob               = $_POST['dob'];
    $gender            = $_POST['gender'];
    $age               = $_POST['age'];
    $course            = $_POST['course'];
    $year_level        = $_POST['year_level'];
    $section           = $_POST['section'];
    $contact_number    = $_POST['contact_number'];
    $email_address     = $_POST['email_address'];
    $parent_name       = $_POST['parent_name'];
    $emergency_contact = $_POST['emergency_contact'];

    // Handle picture upload
    $student_picture = null;
    if(isset($_FILES['student_picture']) && $_FILES['student_picture']['error'] === 0){
        $targetDir = "uploads/";
        if(!is_dir($targetDir)) mkdir($targetDir, 0755, true);
        $fileName = time() . '_' . basename($_FILES['student_picture']['name']);
        $targetFilePath = $targetDir . $fileName;
        move_uploaded_file($_FILES['student_picture']['tmp_name'], $targetFilePath);
        $student_picture = $fileName;
    }

    $picture_sql = $student_picture ? ", student_picture='$student_picture'" : "";

    mysqli_query($conn, "UPDATE students SET
        student_id='$student_id',
        first_name='$first_name',
        middle_name='$middle_name',
        surname='$surname',
        dob='$dob',
        gender='$gender',
        age='$age',
        course='$course',
        year_level='$year_level',
        section='$section',
        contact_number='$contact_number',
        email_address='$email_address',
        parent_name='$parent_name',
        emergency_contact='$emergency_contact'
        $picture_sql
        WHERE id=$id
    ");
}

/* DELETE STUDENT */
if ($action === 'delete') {
    $id = $_POST['id'];
    mysqli_query($conn, "DELETE FROM students WHERE id=$id");
}
?>
