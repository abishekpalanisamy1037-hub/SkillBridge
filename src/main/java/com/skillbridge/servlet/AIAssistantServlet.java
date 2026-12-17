
package com.skillbridge.servlet;

import com.skillbridge.GeminiService;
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
import java.sql.SQLException;

@WebServlet("/ai-assistant")
public class AIAssistantServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/plain;charset=UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("studentId") == null) {

            response.sendError(401, "Please login first.");
            return;
        }

        int studentId = Integer.parseInt(
            session.getAttribute("studentId").toString()
        );

        String question = request.getParameter("question");

        if (question == null || question.trim().isEmpty()) {
            response.getWriter().write("Please enter your question.");
            return;
        }

        String cleanQuestion = question.trim();

        String answer = GeminiService.getResponse(cleanQuestion);

        String sql = "INSERT INTO ai_chat_history " +
                     "(student_id, question, answer) VALUES (?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException("Database connection failed.");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, studentId);
                ps.setString(2, cleanQuestion);
                ps.setString(3, answer);

                ps.executeUpdate();
            }

            response.getWriter().write(answer);

        } catch (SQLException e) {

            e.printStackTrace();
            response.setStatus(500);
            response.getWriter().write(
                "AI response received, but history could not be saved."
            );
        }
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("studentId") == null) {

            response.sendError(401, "Please login first.");
            return;
        }

        int studentId = Integer.parseInt(
            session.getAttribute("studentId").toString()
        );

        String sql = "SELECT question, answer, created_at " +
                     "FROM ai_chat_history " +
                     "WHERE student_id = ? ORDER BY id ASC";

        StringBuilder json = new StringBuilder("[");
        boolean first = true;

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException("Database connection failed.");
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setInt(1, studentId);

                try (ResultSet rs = ps.executeQuery()) {

                    while (rs.next()) {

                        if (!first) {
                            json.append(",");
                        }

                        first = false;

                        json.append("{")
                            .append("\"question\":\"")
                            .append(jsonEscape(rs.getString("question")))
                            .append("\",")
                            .append("\"answer\":\"")
                            .append(jsonEscape(rs.getString("answer")))
                            .append("\",")
                            .append("\"date\":\"")
                            .append(jsonEscape(rs.getString("created_at")))
                            .append("\"")
                            .append("}");
                    }
                }
            }

            json.append("]");
            response.getWriter().write(json.toString());

        } catch (SQLException e) {

            e.printStackTrace();
            response.sendError(500, "Unable to load chat history.");
        }
    }

    private String jsonEscape(String value) {

        if (value == null) {
            return "";
        }

        return value.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\n", "\\n")
                    .replace("\r", "\\r")
                    .replace("\t", "\\t");
    }
}
