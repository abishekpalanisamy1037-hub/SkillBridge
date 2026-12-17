
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("studentId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Resume Upload | SkillBridge</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .upload-container {
            max-width: 650px;
            margin: 100px auto;
            padding: 45px;
            background: #111a2e;
            border: 1px solid #26334d;
            border-radius: 18px;
            text-align: center;
            box-shadow: 0 15px 40px rgba(0,0,0,.3);
        }

        .upload-container h1 {
            color: #38bdf8;
            margin-bottom: 15px;
        }

        .upload-container p {
            color: #94a3b8;
            margin-bottom: 30px;
        }

        .upload-container input[type="file"] {
            display: block;
            width: 100%;
            padding: 15px;
            margin-bottom: 25px;
            background: #080d1b;
            color: #f1f5f9;
            border: 1px solid #26334d;
            border-radius: 9px;
        }
        body {
    background: #080d1b;
    color: #f1f5f9;
    min-height: 100vh;
}
    header nav a {
    text-decoration: none;
    color: #94a3b8;
    margin-left: 25px;
    font-weight: 600;
    transition: 0.3s;
}

header nav a:hover {
    color: #38bdf8;
}
.upload-container h1 {
    color: #38bdf8;
    font-size: 30px;
}

.upload-container p {
    color: #94a3b8;
    font-size: 16px;
}

.upload-container button {
    background: linear-gradient(135deg, #6366f1, #8b5cf6);
    color: white;
    border: none;
    padding: 14px 30px;
    border-radius: 10px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
}
    </style>
</head>

<body>

<header>
    <h2>SkillBridge</h2>
    <nav>
        <a href="dashboard.jsp">Dashboard</a>
        <a href="my-resumes.jsp">My Resumes</a>
    </nav>
</header>

<div class="upload-container">
    <h1>Upload Your Resume</h1>
    <p>Upload your resume in PDF format.</p>

    <form action="upload" method="post"
          enctype="multipart/form-data">

        <input type="file" name="resume"
               accept=".pdf,application/pdf" required>

        <button type="submit">Upload Resume</button>

    </form>
</div>

</body>
</html>
