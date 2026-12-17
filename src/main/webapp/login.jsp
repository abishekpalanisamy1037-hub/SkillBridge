<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | SkillBridge</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <div class="login-container">
        <h1>Welcome Back!</h1>
        <p>Login to continue your career journey.</p>

        <form action="login" method="post">

            <input type="email"
                   name="email"
                   placeholder="Enter your Email"
                   required>

            <input type="password"
                   name="password"
                   placeholder="Enter your Password"
                   required>

            <button type="submit">Login</button>

        </form>

        <p>Don't have an account?
            <a href="register.jsp">Register</a>
        </p>
    </div>

</body>
</html>