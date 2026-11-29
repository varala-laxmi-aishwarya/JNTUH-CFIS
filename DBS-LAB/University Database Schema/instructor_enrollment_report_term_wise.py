# Academic Records Portal - Instructor Enrollment Report - Term wise (Spring, Fall, Summer, Winter)

from flask import Flask, render_template_string, request
import mysql.connector
import webbrowser

app = Flask(__name__)

HTML_PAGE = """
<!DOCTYPE html>
<html>
<head>
    <title>Academic Records Portal - Instructor Enrollment Report</title>
    <style>
        body { font-family: Arial, sans-serif; display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; background: #f4f4f9; }
        .box { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 420px; text-align: left; }
        h2, .subtitle { text-align: center; }
        label { display: block; font-size: 13px; font-weight: bold; margin-top: 10px; margin-bottom: 4px; color: #333; }
        input, select { width: 100%; padding: 8px; margin-bottom: 6px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        button { width: 100%; padding: 10px; margin-top: 12px; background: #4CAF50; color: white; border: none; border-radius: 4px; cursor: pointer; font-size: 15px; }
        button:hover { background: #45a049; }
        .message { margin-top: 15px; font-weight: bold; text-align: center; }
        .success { color: green; }
        .error { color: red; }
        table { width: 100%; border-collapse: collapse; margin-top: 12px; font-size: 14px; }
        th, td { border: 1px solid #ddd; padding: 6px; text-align: left; }
        th { background: #f0f0f0; }
    </style>
</head>
<body>
    <div class="box">
        <h2>Instructor Student Enrollment Report</h2>
        <p class="subtitle" style="font-size: 13px; color: #555;">Distinct Student Count by Faculty Member Across Course Offerings</p>

        <form method="POST">
            <label for="instructor_name">Faculty Member Name</label>
            <input type="text" id="instructor_name" name="instructor_name" placeholder="e.g., Srinivasan" value="{{ instructor_name }}" required>

            <label for="semester">Academic Term (Optional)</label>
            <select id="semester" name="semester">
                <option value="">All Terms</option>
                <option value="Fall" {% if semester == 'Fall' %}selected{% endif %}>Fall</option>
                <option value="Spring" {% if semester == 'Spring' %}selected{% endif %}>Spring</option>
                <option value="Summer" {% if semester == 'Summer' %}selected{% endif %}>Summer</option>
                <option value="Winter" {% if semester == 'Winter' %}selected{% endif %}>Winter</option>
            </select>

            <label for="year">Academic Year (Optional)</label>
            <input type="number" id="year" name="year" placeholder="e.g., 2009" value="{{ year }}">

            <button type="submit">Generate Report</button>
        </form>

        {% if message %}
            <div class="message {{ status }}">{{ message }}</div>
        {% endif %}

        {% if students %}
            <table>
                <tr>
                    <th>Student ID</th>
                    <th>Student Name</th>
                    <th>Department</th>
                </tr>
                {% for s in students %}
                <tr>
                    <td>{{ s.ID }}</td>
                    <td>{{ s.name }}</td>
                    <td>{{ s.dept_name }}</td>
                </tr>
                {% endfor %}
            </table>
        {% endif %}
    </div>
</body>
</html>
"""


@app.route("/", methods=["GET", "POST"])
def search_students():
    message = None
    status = None
    students = []
    instructor_name = ""
    semester = ""
    year = ""

    if request.method == "POST":
        instructor_name = request.form["instructor_name"].strip()
        semester = request.form["semester"].strip()
        year = request.form["year"].strip()

        db = mysql.connector.connect(
            host="localhost", user="root", password="root", database="university_database"
        )
        cursor = db.cursor(dictionary=True)

        query = """
            SELECT DISTINCT s.ID, s.name, s.dept_name
            FROM instructor i
            JOIN teaches tc ON i.ID = tc.ID
            JOIN takes tk ON tc.course_id = tk.course_id
                          AND tc.sec_id = tk.sec_id
                          AND tc.semester = tk.semester
                          AND tc.year = tk.year
            JOIN student s ON tk.ID = s.ID
            WHERE i.name = %s
        """
        params = [instructor_name]

        if semester:
            query += " AND tc.semester = %s"
            params.append(semester)

        if year:
            query += " AND tc.year = %s"
            params.append(int(year))

        cursor.execute(query, tuple(params))
        students = cursor.fetchall()

        cursor.close()
        db.close()

        if students:
            message = f"Records Found: Total distinct students instructed = {len(students)}"
            status = "success"
        else:
            message = "No matching records found."
            status = "error"

    return render_template_string(
        HTML_PAGE,
        message=message,
        status=status,
        students=students,
        instructor_name=instructor_name,
        semester=semester,
        year=year,
    )


if __name__ == "__main__":
    webbrowser.open("http://127.0.0.1:5000/")
    app.run(debug=True)