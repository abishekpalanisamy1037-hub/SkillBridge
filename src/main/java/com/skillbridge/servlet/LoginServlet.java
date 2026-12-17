package com.skillbridge.servlet;

import com.skillbridge.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        response.setContentType("text/html;charset=UTF-8");

        String sql = "SELECT * FROM students WHERE email = ? AND password = ?";

        try (Connection connection = DBConnection.getConnection()) {

            if (connection == null) {
                response.getWriter().println(
                    "<h2>Database connection failed!</h2>"
                );
                return;
            }

            try (PreparedStatement statement =
                    connection.prepareStatement(sql)) {

                statement.setString(1, email);
                statement.setString(2, password);

                try (ResultSet result = statement.executeQuery()) {

                    if (result.next()) {

request.changeSessionId();

jakarta.servlet.http.HttpSession session = request.getSession();
session.setAttribute("studentName", result.getString("full_name"));
session.setAttribute("studentId", result.getInt("student_id"));

response.sendRedirect("dashboard.jsp");
                    } else {

                        response.getWriter().println(
                            "<h2>Invalid Email or Password!</h2>"
                        );
                    }
                }
            }

        } catch (Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                "<h2>Login Failed!</h2>"
            );
        }
    }
}