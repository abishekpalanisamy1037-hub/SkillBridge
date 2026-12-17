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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        response.setContentType("text/html;charset=UTF-8");

        if (!password.equals(confirmPassword)) {
            response.getWriter().println(
                "<h2>Passwords do not match!</h2>"
            );
            return;
        }

        String sql = "INSERT INTO students (full_name, email, password) VALUES (?, ?, ?)";

        try (Connection connection = DBConnection.getConnection()) {

            if (connection == null) {
                response.getWriter().println(
                    "<h2>Database connection failed!</h2>"
                );
                return;
            }

            try (PreparedStatement statement =
                    connection.prepareStatement(sql)) {

                statement.setString(1, fullName);
                statement.setString(2, email);
                statement.setString(3, password);

                int result = statement.executeUpdate();

                if (result > 0) {
                    response.getWriter().println(
                        "<h2>Registration Successful!</h2>"
                    );
                    response.getWriter().println(
                        "<a href='login.jsp'>Login Now</a>"
                    );
                }
            }

        } catch (Exception e) {
            e.printStackTrace();

            response.getWriter().println(
                "<h2>Registration Failed! Email may already exist.</h2>"
            );
        }
    }
}