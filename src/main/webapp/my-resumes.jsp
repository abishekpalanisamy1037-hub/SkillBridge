
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List, java.util.Map" %>

<%
    if (session.getAttribute("studentId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Map<String, Object>> resumes =
        (List<Map<String, Object>>) request.getAttribute("resumes");

    int resumeCount = resumes != null ? resumes.size() : 0;
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Resumes | SkillBridge</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

<style>
.resumes-page {
    max-width: 1200px;
    width: 92%;
    margin: 55px auto;
}

.page-heading {
    margin-bottom: 30px;
}

.page-heading h1 {
    color: #38bdf8;
    font-size: 32px;
    margin-bottom: 10px;
}

.page-heading p {
    color: #94a3b8;
    font-size: 15px;
}

.resume-summary {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
    flex-wrap: wrap;
    background: linear-gradient(120deg,#192541,#202044);
    border: 1px solid #334563;
    border-radius: 15px;
    padding: 22px 25px;
    margin-bottom: 25px;
}

.resume-summary h3 {
    color: #f1f5f9;
    font-size: 19px;
    margin-bottom: 6px;
}

.resume-summary p {
    color: #94a3b8;
    font-size: 14px;
}

.resume-count {
    color: #38bdf8;
    font-size: 30px;
    font-weight: 800;
}

.upload-button {
    display: inline-block;
    background: linear-gradient(135deg,#6366f1,#8b5cf6);
    color: white;
    padding: 12px 20px;
    border-radius: 9px;
    text-decoration: none;
    font-weight: 600;
}

.upload-button:hover {
    opacity: .85;
}

.table-container {
    overflow-x: auto;
    background: #111a2e;
    border: 1px solid #26334d;
    border-radius: 15px;
    padding: 10px;
}

table {
    width: 100%;
    min-width: 850px;
    border-collapse: collapse;
    color: #f1f5f9;
}

th {
    background: #192541;
    color: #38bdf8;
    padding: 17px 15px;
    text-align: left;
    font-size: 14px;
    font-weight: 700;
    white-space: nowrap;
}

td {
    padding: 17px 15px;
    border-bottom: 1px solid #26334d;
    color: #cbd5e1;
    font-size: 14px;
    line-height: 1.7;
    vertical-align: middle;
}

tbody tr:hover {
    background: #192541;
}

.skills-text {
    display: block;
    max-width: 300px;
    color: #cbd5e1;
    overflow-wrap: anywhere;
}

.resume-id {
    color: #38bdf8;
    font-weight: 700;
}

.download-button {
    display: inline-block;
    background: linear-gradient(135deg,#6366f1,#8b5cf6);
    color: white;
    padding: 9px 15px;
    border-radius: 8px;
    text-decoration: none;
    font-size: 13px;
    font-weight: 600;
    white-space: nowrap;
}

.download-button:hover {
    opacity: .85;
}

.empty-message {
    text-align: center;
    background: #111a2e;
    border: 1px solid #26334d;
    border-radius: 15px;
    padding: 45px 20px;
}

.empty-message h2 {
    color: #38bdf8;
    margin-bottom: 12px;
    font-size: 22px;
}

.empty-message p {
    color: #94a3b8;
    margin-bottom: 22px;
}

.back-link {
    display: inline-block;
    margin-top: 28px;
    color: #38bdf8;
    text-decoration: none;
    font-weight: 600;
}

.back-link:hover {
    color: #8b5cf6;
}

header nav a {
    text-decoration: none;
    color: #94a3b8;
    margin-left: 25px;
    font-weight: 600;
}

header nav a:hover {
    color: #38bdf8;
}

@media(max-width:600px) {
    .resumes-page {
        margin: 35px auto;
    }

    .page-heading h1 {
        font-size: 27px;
    }

    .resume-summary {
        padding: 18px;
    }
}
</style>
</head>

<body style="background:#080d1b; color:#f1f5f9; min-height:100vh;">
<header>
    <h2>SkillBridge</h2>
    <nav>
        <a href="dashboard.jsp">Dashboard</a>
        <a href="upload.jsp">Upload Resume</a>
    </nav>
</header>

<main class="resumes-page">

    <div class="page-heading">
        <h1>My Resumes</h1>
        <p>Manage and download your uploaded resumes.</p>
    </div>

    <section class="resume-summary">
        <div>
            <h3>Your Resume Collection</h3>
            <p>All your uploaded resumes in one place.</p>
        </div>

        <div>
            <div class="resume-count"><%= resumeCount %></div>
            <p>Uploaded Resumes</p>
        </div>

        <a href="upload.jsp" class="upload-button">+ Upload Resume</a>
    </section>

    <% if (resumes != null && !resumes.isEmpty()) { %>

        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Resume ID</th>
                        <th>File Name</th>
                        <th>Extracted Skills</th>
                        <th>Uploaded Date</th>
                        <th>Download</th>
                    </tr>
                </thead>

                <tbody>
                    <% for (Map<String, Object> resume : resumes) { %>
                        <tr>
                            <td class="resume-id">
                                #<%= resume.get("resumeId") %>
                            </td>

                            <td>
                                <%= resume.get("fileName") %>
                            </td>

                            <td>
                                <span class="skills-text">
                                    <%= resume.get("extractedSkills") != null
                                        ? resume.get("extractedSkills")
                                        : "Not extracted" %>
                                </span>
                            </td>

                            <td>
                                <%= resume.get("uploadedAt") %>
                            </td>

                            <td>
                                <a class="download-button"
                                   href="downloadResume?id=<%= resume.get("resumeId") %>">
                                    Download PDF
                                </a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

    <% } else { %>

        <section class="empty-message">
            <h2>No Resumes Yet</h2>
            <p>Upload your first resume to start analyzing your skills.</p>
            <a href="upload.jsp" class="upload-button">Upload Your Resume</a>
        </section>

    <% } %>

    <a class="back-link" href="dashboard.jsp">← Back to Dashboard</a>

</main>

</body>
</html>
