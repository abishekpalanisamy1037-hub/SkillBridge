package com.skillbridge.servlet;

import com.skillbridge.DBConnection;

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
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/my-resumes")
public class MyResumesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("studentId") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

        int studentId = (int) session.getAttribute("studentId");

        List<Map<String, Object>> resumes = new ArrayList<>();

        String sql = "SELECT resume_id, file_name, uploaded_at, extracted_skills "
           + "FROM resumes WHERE student_id = ? "
           + "ORDER BY uploaded_at DESC";
        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new ServletException("Database connection failed.");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, studentId);

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        Map<String, Object> resume = new HashMap<>();

                        resume.put("resumeId", rs.getInt("resume_id"));
                        resume.put("fileName", rs.getString("file_name"));
                        resume.put("extractedSkills", rs.getString("extracted_skills"));
                        resume.put("uploadedAt", rs.getTimestamp("uploaded_at"));

                        resumes.add(resume);
                    }
                }
            }

        } catch (Exception e) {
            throw new ServletException("Unable to fetch resumes.", e);
        }

        request.setAttribute("resumes", resumes);

        request.getRequestDispatcher("my-resumes.jsp")
               .forward(request, response);
    }
}