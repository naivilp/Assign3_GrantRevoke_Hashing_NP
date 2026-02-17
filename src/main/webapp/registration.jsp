<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Page</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 20px;
    }
    h2 {
        color: red;
        text-align: center;
        border: 1px solid black;
        display: inline-block;
        padding: 5px 20px;
    }
    table {
        border-collapse: collapse;
        margin-top: 10px;
    }
    td {
        padding: 8px;
    }
    .label {
        font-weight: bold;
        font-size: 14px;
    }
    input[type="text"], input[type="password"], input[type="email"] {
        width: 300px;
        padding: 4px;
    }
    .error {
        color: red;
        font-weight: bold;
        font-size: 13px;
    }
    .submit-btn {
        padding: 8px 40px;
        font-size: 16px;
        font-weight: bold;
        background-color: lightblue;
        border: 1px solid gray;
        cursor: pointer;
    }
    .success {
        color: green;
        font-weight: bold;
        font-size: 14px;
    }
</style>
<script>
    function validateForm() {
        var username = document.getElementById("username").value.trim();
        var password = document.getElementById("password").value.trim();
        var mobile = document.getElementById("mobile").value.trim();
        var email = document.getElementById("email").value.trim();
        var valid = true;

        // Reset errors
        document.getElementById("usernameError").innerHTML = "";
        document.getElementById("passwordError").innerHTML = "";
        document.getElementById("mobileError").innerHTML = "";
        document.getElementById("emailError").innerHTML = "";

        if (username === "") {
            document.getElementById("usernameError").innerHTML = "UserName can not be Blank";
            valid = false;
        }
        if (password === "") {
            document.getElementById("passwordError").innerHTML = "password should not be Blank";
            valid = false;
        }
        if (mobile === "") {
            document.getElementById("mobileError").innerHTML = "Mobile Number can not be Blank";
            valid = false;
        } else if (!/^\d{10,15}$/.test(mobile)) {
            document.getElementById("mobileError").innerHTML = "Enter Valid Number";
            valid = false;
        }
        if (email === "") {
            document.getElementById("emailError").innerHTML = "Email Field can not be Blank";
            valid = false;
        } else if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
            document.getElementById("emailError").innerHTML = "Enter valid Email Id";
            valid = false;
        }
        return valid;
    }
</script>
</head>
<body>
    <center><h2>Registration Page</h2></center>
    <br>

    <%
        String message = (String) request.getAttribute("message");
        String hashMessage = (String) request.getAttribute("hashMessage");
        if (message != null) {
    %>
        <p class="success"><%= message %></p>
    <% } %>
    <% if (hashMessage != null) { %>
        <p class="success"><%= hashMessage %></p>
    <% } %>

    <form action="RegistrationServlet" method="post" onsubmit="return validateForm();">
        <table border="1">
            <tr>
                <td class="label">UserName</td>
                <td><input type="text" id="username" name="username"></td>
                <td><span id="usernameError" class="error"></span></td>
            </tr>
            <tr>
                <td class="label">Password</td>
                <td><input type="password" id="password" name="password"></td>
                <td><span id="passwordError" class="error"></span></td>
            </tr>
            <tr>
                <td class="label">Mobile Number</td>
                <td><input type="text" id="mobile" name="mobile"></td>
                <td><span id="mobileError" class="error"></span></td>
            </tr>
            <tr>
                <td class="label">Email Id</td>
                <td><input type="text" id="email" name="email"></td>
                <td><span id="emailError" class="error"></span></td>
            </tr>
        </table>
        <br>
        <input type="submit" value="Submit" class="submit-btn">
    </form>
</body>
</html>
