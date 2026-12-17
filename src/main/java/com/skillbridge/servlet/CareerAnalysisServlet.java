
package com.skillbridge.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.skillbridge.DBConnection;

@WebServlet("/career-analysis")
public class CareerAnalysisServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("studentId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String careerRole = (String) session.getAttribute("careerRole");

        if (careerRole == null) {
            response.sendRedirect("career-analysis.jsp");
            return;
        }

        request.setAttribute("careerRole", careerRole);
        request.setAttribute("existingSkillList",
                session.getAttribute("existingSkillList"));
        request.setAttribute("missingSkillList",
                session.getAttribute("missingSkillList"));
        request.setAttribute("courseRecommendations",
                session.getAttribute("courseRecommendations"));
        request.setAttribute("careerRoadmap",
                session.getAttribute("careerRoadmap"));
        request.setAttribute("readinessScore",
                session.getAttribute("readinessScore"));

        String section = request.getParameter("section");

        if ("skill-gap".equals(section) || "roadmap".equals(section)) {
            request.setAttribute("targetSection", section);
        }

        request.getRequestDispatcher("career-result.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("studentId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String careerRole = request.getParameter("careerRole");

        if (careerRole == null || careerRole.trim().isEmpty()) {
            response.sendRedirect("career-analysis.jsp");
            return;
        }

        String extractedSkills = "";

        String sql = "SELECT extracted_skills FROM resumes "
                   + "WHERE student_id = ? "
                   + "AND extracted_skills IS NOT NULL "
                   + "ORDER BY uploaded_at DESC LIMIT 1";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, (int) session.getAttribute("studentId"));

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    extractedSkills = rs.getString("extracted_skills");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        String requiredSkills = "";

        switch (careerRole) {

            case "Java Developer":
                requiredSkills = "Java, JDBC, MySQL, HTML, CSS, JavaScript, Servlets, Spring Boot";
                break;

            case "Python Developer":
                requiredSkills = "Python, SQL, MySQL, Django, Flask, Git";
                break;

            case "Web Developer":
                requiredSkills = "HTML, CSS, JavaScript, React, Node.js, MySQL";
                break;

            case "Data Analyst":
                requiredSkills = "Python, SQL, Excel, Power BI, Statistics, Machine Learning";
                break;

            case "Software Engineer":
                requiredSkills = "Java, Python, SQL, Data Structures, Algorithms, Git";
                break;

            default:
                response.sendRedirect("career-analysis.jsp");
                return;
        }

        List<String> existingSkillList = new ArrayList<>();
        List<String> missingSkillList = new ArrayList<>();

        if (extractedSkills != null && !extractedSkills.isEmpty()) {
            for (String skill : extractedSkills.split(",")) {
                existingSkillList.add(skill.trim());
            }
        }

        for (String skill : requiredSkills.split(",")) {

            boolean found = false;

            for (String existingSkill : existingSkillList) {
                if (existingSkill.equalsIgnoreCase(skill.trim())) {
                    found = true;
                    break;
                }
            }

            if (!found) {
                missingSkillList.add(skill.trim());
            }
        }

        int totalSkills = requiredSkills.split(",").length;
        int matchedSkills = totalSkills - missingSkillList.size();

        int readinessScore = totalSkills == 0
                ? 0 : (matchedSkills * 100) / totalSkills;

        List<String> courseRecommendations = new ArrayList<>();

        for (String skill : missingSkillList) {

            switch (skill) {

                case "JDBC":
                    courseRecommendations.add("JDBC Tutorial - Java Database Connectivity");
                    break;

                case "Servlets":
                    courseRecommendations.add("Java Servlets and JSP Tutorial");
                    break;

                case "Spring Boot":
                    courseRecommendations.add("Spring Boot Beginner Course");
                    break;

                case "React":
                    courseRecommendations.add("React.js Beginner Course");
                    break;

                case "Node.js":
                    courseRecommendations.add("Node.js Beginner Course");
                    break;

                case "Python":
                    courseRecommendations.add("Python Programming Course");
                    break;

                case "SQL":
                    courseRecommendations.add("SQL Database Tutorial");
                    break;

                case "HTML":
                    courseRecommendations.add("HTML Beginner Course");
                    break;

                case "CSS":
                    courseRecommendations.add("CSS Styling Tutorial");
                    break;

                case "JavaScript":
                    courseRecommendations.add("JavaScript Beginner Course");
                    break;

                default:
                    courseRecommendations.add(skill + " Learning Course");
                    break;
            }
        }

        List<String> careerRoadmap = new ArrayList<>();

        int step = 1;

        for (String skill : missingSkillList) {
            careerRoadmap.add("Step " + step + ": Learn " + skill);
            step++;
        }

        careerRoadmap.add(
                "Step " + step + ": Practice your skills by building a mini project");
        step++;

        careerRoadmap.add(
                "Step " + step + ": Build a portfolio and upload your projects to GitHub");
        step++;

        careerRoadmap.add(
                "Step " + step + ": Prepare for technical interviews and apply for jobs");

        // Save latest analysis in session
        session.setAttribute("careerRole", careerRole);
        session.setAttribute("existingSkillList", existingSkillList);
        session.setAttribute("missingSkillList", missingSkillList);
        session.setAttribute("courseRecommendations", courseRecommendations);
        session.setAttribute("careerRoadmap", careerRoadmap);
        session.setAttribute("readinessScore", readinessScore);

        // Send data to result page
        request.setAttribute("careerRole", careerRole);
        request.setAttribute("existingSkillList", existingSkillList);
        request.setAttribute("missingSkillList", missingSkillList);
        request.setAttribute("courseRecommendations", courseRecommendations);
        request.setAttribute("careerRoadmap", careerRoadmap);
        request.setAttribute("readinessScore", readinessScore);

        request.getRequestDispatcher("career-result.jsp")
               .forward(request, response);
    }
}
