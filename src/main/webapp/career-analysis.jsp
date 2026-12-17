
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if (session.getAttribute("studentId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Career Analysis | SkillBridge</title>
<link rel="stylesheet" href="css/style.css">

<style>
.career-page {
    min-height: 85vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 40px 20px;
    background:
        radial-gradient(circle at 15% 20%,rgba(99,102,241,.15),transparent 40%),
        radial-gradient(circle at 85% 80%,rgba(139,92,246,.15),transparent 40%);
}

.career-card {
    width: 100%;
    max-width: 650px;
    background: #111a2e;
    border: 1px solid #26334d;
    border-radius: 22px;
    padding: 45px;
    text-align: center;
    box-shadow: 0 20px 50px rgba(0,0,0,.3);
}

.career-icon {
    width: 75px;
    height: 75px;
    margin: 0 auto 22px;
    display: flex;
    justify-content: center;
    align-items: center;
    border-radius: 20px;
    font-size: 35px;
    background: linear-gradient(135deg,#6366f1,#8b5cf6);
}

.career-card h1 {
    color: #38bdf8;
    font-size: 32px;
    margin-bottom: 15px;
}

.career-description {
    color: #94a3b8;
    font-size: 16px;
    line-height: 1.8;
    margin-bottom: 35px;
}

.career-card label {
    display: block;
    text-align: left;
    color: #e2e8f0;
    font-size: 15px;
    font-weight: 600;
    margin-bottom: 12px;
}

.career-card select {
    width: 100%;
    padding: 16px;
    background: #080d1b;
    color: #f1f5f9;
    border: 1px solid #334563;
    border-radius: 10px;
    font-size: 15px;
    outline: none;
    margin-bottom: 25px;
    cursor: pointer;
}

.career-card select:focus {
    border-color: #6366f1;
    box-shadow: 0 0 0 3px rgba(99,102,241,.15);
}

.career-card button {
    width: 100%;
    padding: 16px;
    font-size: 16px;
}

.career-note {
    color: #64748b;
    font-size: 13px;
    margin-top: 22px;
    line-height: 1.6;
}

@media(max-width:600px) {
    .career-card {
        padding: 28px 20px;
    }

    .career-card h1 {
        font-size: 27px;
    }
}
</style>
</head>

<body>

<header>
    <h2>SkillBridge</h2>
    <nav>
        <a href="dashboard.jsp">Dashboard</a>
        <a href="my-resumes">My Resumes</a>
        <a href="logout">Logout</a>
    </nav>
</header>

<main class="career-page">

    <section class="career-card">

        <div class="career-icon">🎯</div>

        <h1>Career Analysis</h1>

        <p class="career-description">
            Discover your career opportunities and identify
            the skills required for your dream job.
            Let's find your career readiness!
        </p>

        <form action="career-analysis" method="post">

            <label for="careerRole">Select Your Desired Career Role</label>

            <select name="careerRole" id="careerRole" required>
                <option value="">-- Select Career Role --</option>
                <option value="Java Developer">Java Developer</option>
                <option value="Python Developer">Python Developer</option>
                <option value="Web Developer">Web Developer</option>
                <option value="Data Analyst">Data Analyst</option>
                <option value="Software Engineer">Software Engineer</option>
            </select>

            <button type="submit">Analyze My Career →</button>

        </form>

        <p class="career-note">
            Your resume skills will be compared with the
            selected career requirements to generate your
            personalized career report.
        </p>

    </section>

</main>

</body>
</html>
