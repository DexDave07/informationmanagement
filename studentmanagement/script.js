document.addEventListener("DOMContentLoaded", loadStudents);

let studentsData = []; // store all students for filtering/search

/* Open / Close Modal */
function openModal() { 
    document.getElementById("studentModal").style.display = "block"; 
}
function closeModal() { 
    document.getElementById("studentModal").style.display = "none"; 
}

/* Close modal when clicking outside */
window.onclick = function(event) {
    if(event.target === document.getElementById("studentModal")) closeModal();
}

/* Load students from backend */
function loadStudents() {
    fetch("student_api.php?action=fetch")
        .then(res => res.json())
        .then(data => {
            studentsData = data; // save globally for filter/search
            populateCourseFilter();
            displayStudents(data);
        });
}

/* Display students in table */
function displayStudents(data) {
    let html = "";
    data.forEach(s => {
        html += `
        <tr>
            <td>
                <img src="uploads/${s.student_picture ?? 'default.png'}" 
                     alt="Picture" width="50" height="50" style="border-radius:50%;">
            </td>
            <td>${s.student_id}</td>
            <td>${s.first_name}</td>
            <td>${s.middle_name ?? ''}</td>
            <td>${s.surname}</td>
            <td>${s.gender ?? ''}</td>
            <td>${s.age}</td>
            <td>${s.course}</td>

            <td>
                <button class="edit" onclick='editStudent(${JSON.stringify(s)})'>Edit</button>
                <button class="delete" onclick="deleteStudent(${s.id})">Delete</button>
                <button class="personal-info" onclick='viewPersonalInfo(${JSON.stringify(s)})'>Personal Info</button>
            </td>
        </tr>`;
    });
    document.getElementById("studentTable").innerHTML = html;
}

/* Populate course filter dropdown dynamically */
function populateCourseFilter() {
    const filter = document.getElementById("courseFilter");
    const courses = [...new Set(studentsData.map(s => s.course))]; // unique courses

    filter.innerHTML = `<option value="">All Courses</option>`;
    courses.forEach(c => {
        filter.innerHTML += `<option value="${c}">${c}</option>`;
    });
}

/* Filter students based on search input and course filter */
function filterStudents() {
    const search = document.getElementById("searchInput").value.toLowerCase();
    const course = document.getElementById("courseFilter").value;

    const filtered = studentsData.filter(s => {
        const fullText = `
            ${s.student_id} ${s.first_name} ${s.middle_name} ${s.surname} 
            ${s.course} ${s.year_level} ${s.section} ${s.contact_number} ${s.email_address} 
            ${s.parent_name} ${s.emergency_contact}`.toLowerCase();

        const matchesSearch = fullText.includes(search);
        const matchesCourse = course ? s.course === course : true;
        return matchesSearch && matchesCourse;
    });

    displayStudents(filtered);
}

/* Add / Edit Student */
document.getElementById("studentForm").addEventListener("submit", function(e){
    e.preventDefault();

    const data = new FormData();
    data.append("id", document.getElementById("edit_id").value);
    data.append("student_id", document.getElementById("student_id").value);
    data.append("first_name", document.getElementById("first_name").value);
    data.append("middle_name", document.getElementById("middle_name").value);
    data.append("surname", document.getElementById("surname").value);
    data.append("dob", document.getElementById("dob").value);
    data.append("gender", document.getElementById("gender").value);
    data.append("age", document.getElementById("age").value);
    data.append("course", document.getElementById("course").value);
    data.append("year_level", document.getElementById("year_level").value);
    data.append("section", document.getElementById("section").value);
    data.append("contact_number", document.getElementById("contact_number").value);
    data.append("email_address", document.getElementById("email_address").value);
    data.append("parent_name", document.getElementById("parent_name").value);
    data.append("emergency_contact", document.getElementById("emergency_contact").value);

    // Append student picture if uploaded
    const pictureFile = document.getElementById("student_picture").files[0];
    if(pictureFile) data.append("student_picture", pictureFile);

    const action = document.getElementById("edit_id").value ? "update" : "add";

    fetch(`student_api.php?action=${action}`, { method: "POST", body: data })
        .then(() => {
            this.reset();
            document.getElementById("edit_id").value = "";
            closeModal();
            document.getElementById("modalTitle").innerText = "Add Student";
            loadStudents();
        });
});

/* Edit Student */
function editStudent(student) {
    openModal();
    document.getElementById("modalTitle").innerText = "Edit Student";

    document.getElementById("edit_id").value = student.id;
    document.getElementById("student_id").value = student.student_id;
    document.getElementById("first_name").value = student.first_name;
    document.getElementById("middle_name").value = student.middle_name;
    document.getElementById("surname").value = student.surname;
    document.getElementById("dob").value = student.dob;
    document.getElementById("gender").value = student.gender;
    document.getElementById("age").value = student.age;
    document.getElementById("course").value = student.course;
    document.getElementById("year_level").value = student.year_level;
    document.getElementById("section").value = student.section;
    document.getElementById("contact_number").value = student.contact_number;
    document.getElementById("email_address").value = student.email_address;
    document.getElementById("parent_name").value = student.parent_name;
    document.getElementById("emergency_contact").value = student.emergency_contact;

    // Note: student picture cannot be pre-filled due to browser security
}

/* Delete Student */
function deleteStudent(id) {
    if(!confirm("Are you sure you want to delete this student?")) return;

    const data = new FormData();
    data.append("id", id);

    fetch("student_api.php?action=delete", { method: "POST", body: data })
        .then(() => loadStudents());
}

/* View Personal Info */
function viewPersonalInfo(student) {
    localStorage.setItem('student_personal', JSON.stringify(student));
    window.location.href = 'other_info.html';
}


        // Check admin login
if (sessionStorage.getItem("isAdminLoggedIn") !== "true") {
    alert("You must log in first!");
    window.location.href = "login.html";
}