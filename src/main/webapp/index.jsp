```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SkillBridge | Career Analyzer</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css?v=1001">
</head>

<body>

    <header>
        <h2>SkillBridge</h2>
        <nav>
            <a href="#">Home</a>
            <a href="#">About</a>
            <a href="#">Features</a>
            <a href="login.jsp">Login</a>
        </nav>
    </header>

    <main class="hero">
        <h1>Build Your Future With SkillBridge</h1>

        <p>
            Discover your skills, identify skill gaps,
            and get a personalized career roadmap.
        </p>

        <button onclick="window.location.href='register.jsp'">
            Get Started
        </button>
    </main>

</body>
</html>
