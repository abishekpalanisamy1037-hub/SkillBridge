
package com.skillbridge.servlet;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.ServletException;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.skillbridge.DBConnection;

@WebServlet("/profile")
public class StudentProfileServlet extends HttpServlet {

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

        String sql = "SELECT student_id, full_name, email, created_at "
                   + "FROM students WHERE student_id = ?";

        response.setContentType("text/html;charset=UTF-8");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, studentId);

            try (ResultSet rs = ps.executeQuery();
                 PrintWriter out = response.getWriter()) {

                if (rs.next()) {

                    out.println("<!DOCTYPE html>");
                    out.println("<html><head><title>Student Profile</title>");
                    out.println("<style>");

                    out.println("body{background:#080d1b;color:#f1f5f9;font-family:Arial,sans-serif;margin:0;}");
                    out.println("header{background:#111a2e;padding:22px 8%;border-bottom:1px solid #26334d;}");
                    out.println("header h2{color:#38bdf8;margin:0;}");
                    out.println(".container{max-width:650px;margin:90px auto;padding:40px;background:#111a2e;border:1px solid #26334d;border-radius:18px;}");
                    out.println("h1{color:#38bdf8;margin-bottom:30px;}");
                    out.println(".detail{padding:15px;margin:12px 0;background:#192541;border-radius:9px;color:#cbd5e1;}");
                    out.println("a{display:inline-block;margin-top:20px;padding:13px 25px;background:linear-gradient(135deg,#6366f1,#8b5cf6);color:white;text-decoration:none;border-radius:9px;}");

                    out.println("</style></head><body>");

                    out.println("<header><h2>SkillBridge</h2></header>");
                    out.println("<div class='container'>");
                    out.println("<h1>Student Profile</h1>");

                    out.println("<div class='detail'>Name: " + rs.getString("full_name") + "</div>");
                    out.println("<div class='detail'>Email: " + rs.getString("email") + "</div>");
                    out.println("<div class='detail'>Student ID: " + rs.getInt("student_id") + "</div>");
                    out.println("<div class='detail'>Joined: " + rs.getTimestamp("created_at") + "</div>");

                    out.println("<a href='dashboard.jsp'>Back to Dashboard</a>");
                    out.println("</div></body></html>");

                } else {
                    out.println("Student profile not found.");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Unable to load student profile.");
        }
    }
}
