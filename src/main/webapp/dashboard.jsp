
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>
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
    <title>Dashboard | SkillBridge</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="dashboard-body">

<div class="dashboard-layout">

    <aside class="sidebar">
        <h2 class="brand">Skill<span>Bridge</span></h2>

        <p class="sidebar-label">MAIN MENU</p>

        <nav class="sidebar-nav">
            <a href="dashboard.jsp" class="active">⌂ Dashboard</a>
            <a href="profile">♙ My Profile</a>
            <a href="upload.jsp">↑ Upload Resume</a>
            <a href="my-resumes">▤ My Resumes</a>
            <a href="career-analysis.jsp">◈ Career Analysis</a>
            <a href="ai-assistant.jsp">✧ AI Assistant</a>
        </nav>

        <div class="sidebar-bottom">
            <a href="logout">↪ Logout</a>
        </div>
    </aside>

    <main class="dashboard-main">

        <div class="dashboard-topbar">
            <div>
                <p class="topbar-label">STUDENT WORKSPACE</p>
                <h2>Dashboard</h2>
            </div>

            <div class="user-badge">
                <div class="user-avatar">S</div>
                <span>${sessionScope.studentName}</span>
            </div>
        </div>

        <section class="welcome-card">
            <div>
                <p class="welcome-label">WELCOME TO SKILLBRIDGE</p>
                <h1>Hello, ${sessionScope.studentName}! 👋</h1>
                <p>
                    Discover your potential, identify your skill gaps
                    and take the next step towards your dream career.
                </p>

                <div class="welcome-actions">
                    <a href="career-analysis.jsp" class="dashboard-button">
                        Start Career Analysis →
                    </a>

                    <a href="ai-assistant.jsp" class="dashboard-button">
                        ✧ Open AI Assistant
                    </a>
                </div>
            </div>

            <div class="welcome-decoration">✧</div>
        </section>

        <div class="section-heading">
            <div>
                <h2>Your Career Toolkit</h2>
                <p>Everything you need to build your future.</p>
            </div>
        </div>

        <section class="feature-grid">

            <a href="profile" class="feature-card">
                <div class="feature-icon blue-icon">♙</div>
                <h3>My Profile</h3>
                <p>View and manage your student profile.</p>
                <span>Explore →</span>
            </a>

            <a href="upload.jsp" class="feature-card">
                <div class="feature-icon purple-icon">↑</div>
                <h3>Resume Upload</h3>
                <p>Upload your resume and extract your skills.</p>
                <span>Upload Now →</span>
            </a>

            <a href="my-resumes" class="feature-card">
                <div class="feature-icon cyan-icon">▤</div>
                <h3>My Resumes</h3>
                <p>Access your previously uploaded resumes.</p>
                <span>View Resumes →</span>
            </a>

            <a href="career-analysis?section=skill-gap" class="feature-card">
                <div class="feature-icon pink-icon">◈</div>
                <h3>Skill Gap Analysis</h3>
                <p>Discover missing skills for your dream role.</p>
                <span>Analyze Skills →</span>
            </a>

            <a href="career-analysis?section=roadmap" class="feature-card">
                <div class="feature-icon green-icon">↗</div>
                <h3>Career Roadmap</h3>
                <p>Get a personalized learning roadmap.</p>
                <span>View Roadmap →</span>
            </a>

            <a href="ai-assistant.jsp" class="feature-card">
                <div class="feature-icon purple-icon">✧</div>
                <h3>AI Career Assistant</h3>
                <p>Get personalized career guidance with AI.</p>
                <span>Chat with AI →</span>
            </a>

        </section>

        <footer class="dashboard-footer">
            © 2026 SkillBridge. Build your skills. Shape your future.
        </footer>

    </main>
</div>

</body>
</html>
