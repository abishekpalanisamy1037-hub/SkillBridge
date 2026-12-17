
package com.skillbridge.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.skillbridge.DBConnection;

@WebServlet("/downloadResume")
public class ResumeDownloadServlet extends HttpServlet {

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

        String resumeId = request.getParameter("id");

        if (resumeId == null || !resumeId.matches("\\d+")) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

String sql = "SELECT file_name, file_path FROM resumes WHERE resume_id = ? AND student_id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, Integer.parseInt(resumeId));
            ps.setInt(2, (int) session.getAttribute("studentId"));

            try (ResultSet rs = ps.executeQuery()) {

                if (!rs.next()) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND);
                    return;
                }

                String fileName = rs.getString("file_name");
                String filePath = rs.getString("file_path");

                Path path = Paths.get(filePath);

                if (!Files.exists(path) || !Files.isRegularFile(path)) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND);
                    return;
                }

                response.setContentType("application/pdf");
                response.setHeader(
                    "Content-Disposition",
                    "attachment; filename=\"" + fileName + "\""
                );

                response.setContentLengthLong(Files.size(path));

                Files.copy(path, response.getOutputStream());
            }

        } catch (Exception e) {
            e.printStackTrace();

            if (!response.isCommitted()) {
                response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR
                );
            }
        }
    }
}
