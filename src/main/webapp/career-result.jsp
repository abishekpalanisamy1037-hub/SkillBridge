
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if (session.getAttribute("studentId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String careerRole = (String) request.getAttribute("careerRole");

    if (careerRole == null) {
        response.sendRedirect("career-analysis.jsp");
        return;
    }

    java.util.List<String> existingSkills =
        (java.util.List<String>) request.getAttribute("existingSkillList");

    java.util.List<String> missingSkills =
        (java.util.List<String>) request.getAttribute("missingSkillList");

    java.util.List<String> courseRecommendations =
        (java.util.List<String>) request.getAttribute("courseRecommendations");

    java.util.List<String> careerRoadmap =
        (java.util.List<String>) request.getAttribute("careerRoadmap");

    Integer score = (Integer) request.getAttribute("readinessScore");

    if (score == null) score = 0;

    String targetSection = (String) request.getAttribute("targetSection");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Career Result | SkillBridge</title>
<link rel="stylesheet" href="css/style.css">

<style>
.result-container {
    max-width: 1050px;
    width: 92%;
    margin: 45px auto;
}

.result-heading {
    text-align: center;
    margin-bottom: 35px;
}

.result-heading h1 {
    color: #38bdf8;
    font-size: 34px;
    margin-bottom: 12px;
}

.result-heading p {
    color: #94a3b8;
    font-size: 16px;
}

.result-card {
    background: #111a2e;
    border: 1px solid #26334d;
    border-radius: 16px;
    padding: 28px;
    margin-bottom: 25px;
    scroll-margin-top: 30px;
}

.result-card h2 {
    color: #38bdf8;
    font-size: 22px;
    margin-bottom: 20px;
}

.role-name {
    font-size: 27px;
    font-weight: 700;
    color: #f1f5f9;
}

.skill-list {
    display: flex;
    flex-wrap: wrap;
    gap: 12px;
    list-style: none;
}

.skill-list li {
    background: #192541;
    color: #e2e8f0;
    border: 1px solid #334563;
    padding: 11px 17px;
    border-radius: 9px;
    font-size: 15px;
}

.existing li {
    border-left: 3px solid #22c55e;
}

.missing li {
    border-left: 3px solid #f59e0b;
}

.score-card {
    text-align: center;
}

.score-value {
    font-size: 58px;
    font-weight: 800;
    color: #8b5cf6;
    margin: 15px 0;
}

.score-description {
    color: #94a3b8;
    font-size: 15px;
}

.score-track {
    height: 12px;
    background: #26334d;
    border-radius: 20px;
    margin-top: 20px;
    overflow: hidden;
}

.score-fill {
    height: 100%;
    width: <%= Math.max(0, Math.min(100, score)) %>%;
    background: linear-gradient(90deg, #6366f1, #38bdf8);
    border-radius: 20px;
}

.course-list, .roadmap-list {
    padding-left: 25px;
}

.course-list li, .roadmap-list li {
    color: #e2e8f0;
    font-size: 16px;
    line-height: 1.7;
    margin-bottom: 15px;
    padding-left: 8px;
}

.roadmap-list li::marker {
    color: #8b5cf6;
    font-weight: bold;
}

.result-actions {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 15px;
    margin: 35px 0;
}

.result-actions a {
    text-decoration: none;
}

.result-actions button {
    min-width: 190px;
}

@media(max-width:600px) {
    .result-heading h1 { font-size: 27px; }
    .result-card { padding: 20px; }
    .result-card h2 { font-size: 19px; }
    .role-name { font-size: 23px; }
    .score-value { font-size: 45px; }
}
</style>
</head>

<body style="background:#080d1b; color:#f1f5f9; min-height:100vh;">

<header>
    <h2>SkillBridge</h2>
    <nav>
        <a href="dashboard.jsp">Dashboard</a>
        <a href="my-resumes">My Resumes</a>
        <a href="logout">Logout</a>
    </nav>
</header>

<main class="result-container">

    <div class="result-heading">
        <h1>Career Analysis Result</h1>
        <p>Your personalized career readiness report</p>
    </div>

    <section class="result-card">
        <h2>Selected Career Role</h2>
        <div class="role-name"><%= careerRole %></div>
    </section>

    <section class="result-card" id="skill-gap">
        <h2>Your Existing Skills</h2>
        <ul class="skill-list existing">
            <% if (existingSkills != null && !existingSkills.isEmpty()) {
                for (String skill : existingSkills) { %>
                    <li><%= skill %></li>
            <%  }
               } else { %>
                    <li>No skills found. Please upload your resume.</li>
            <% } %>
        </ul>
    </section>

    <section class="result-card">
        <h2>Missing Skills</h2>
        <ul class="skill-list missing">
            <% if (missingSkills != null && !missingSkills.isEmpty()) {
                for (String skill : missingSkills) { %>
                    <li><%= skill %></li>
            <%  }
               } else { %>
                    <li>No missing skills! Great job!</li>
            <% } %>
        </ul>
    </section>

    <section class="result-card score-card">
        <h2>Career Readiness Score</h2>
        <div class="score-value"><%= score %>%</div>
        <p class="score-description">
            Your career readiness based on your existing skills.
        </p>
        <div class="score-track">
            <div class="score-fill"></div>
        </div>
    </section>

    <section class="result-card">
        <h2>Recommended Courses</h2>
        <ol class="course-list">
            <% if (courseRecommendations != null &&
                   !courseRecommendations.isEmpty()) {
                for (String course : courseRecommendations) { %>
                    <li><%= course %></li>
            <%  }
               } else { %>
                    <li>No course recommendations available.</li>
            <% } %>
        </ol>
    </section>

    <section class="result-card" id="roadmap">
        <h2>Personalized Career Roadmap</h2>
        <ol class="roadmap-list">
            <% if (careerRoadmap != null && !careerRoadmap.isEmpty()) {
                for (String roadmapStep : careerRoadmap) { %>
                    <li><%= roadmapStep %></li>
            <%  }
               } else { %>
                    <li>Career roadmap is not available.</li>
            <% } %>
        </ol>
    </section>

    <div class="result-actions">
        <a href="career-analysis.jsp">
            <button type="button">Choose Another Career</button>
        </a>

        <a href="dashboard.jsp">
            <button type="button">Back to Dashboard</button>
        </a>
    </div>

</main>

<script>
document.addEventListener("DOMContentLoaded", function () {
    var targetSection = "<%= targetSection == null ? "" : targetSection %>";

    if (targetSection === "skill-gap" || targetSection === "roadmap") {
        var target = document.getElementById(targetSection);

        if (target) {
            setTimeout(function () {
                target.scrollIntoView({
                    behavior: "smooth",
                    block: "start"
                });
            }, 150);
        }
    }
});
</script>

</body>
</html>
