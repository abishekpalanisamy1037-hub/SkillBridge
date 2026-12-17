<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register | SkillBridge</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="login-container">
        <h1>Create Account</h1>
        <p>Start your career journey with SkillBridge.</p>

        <form action="register" method="post">
            <input type="text" name="fullName"
                   placeholder="Enter your Full Name" required>

            <input type="email" name="email"
                   placeholder="Enter your Email" required>

            <input type="password" name="password"
                   placeholder="Create Password" required>

            <input type="password" name="confirmPassword"
                   placeholder="Confirm Password" required>

            <button type="submit">Register</button>
        </form>

        <p>Already have an account?
            <a href="login.jsp">Login</a>
        </p>
    </div>
</body>
</html>