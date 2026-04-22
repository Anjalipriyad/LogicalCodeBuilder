<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Check if a number is an Armstrong (Narcissistic) number.">
    <title>Armstrong Number - LogicBuilder</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <nav class="navbar">
        <div class="container">
            <a href="index.jsp" class="navbar-brand">
                <div class="logo-icon">LB</div>
                <span>LogicBuilder</span>
            </a>
            <ul class="nav-links">
                <li><a href="index.jsp">&#127968; Home</a></li>
                <li><a href="fibonacci">&#128290; Fibonacci</a></li>
                <li><a href="palindrome">&#128260; Palindrome</a></li>
                <li><a href="armstrong" class="active">&#128170; Armstrong</a></li>
                <li><a href="factorial">&#10006; Factorial</a></li>
                <li><a href="prime">&#128142; Prime</a></li>
                <li><a href="pattern">&#9650; Pattern</a></li>
            </ul>
        </div>
    </nav>

    <div class="container page-container">

        <div class="page-header">
            <div class="breadcrumb">
                <a href="index.jsp">Home</a>
                <span class="separator">/</span>
                <span class="current">Armstrong Number</span>
            </div>
            <h1>&#128170; Armstrong Number Checker</h1>
            <p>An Armstrong number of n digits is a number where the sum of each digit raised to the power of n equals the number itself. Example: 153 = 1&sup3; + 5&sup3; + 3&sup3; = 153</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">
                &#9888; <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <div class="form-card">
            <h2><span class="icon">&#128170;</span> Enter Input</h2>
            <form action="armstrong" method="post" id="armstrongForm">
                <div class="form-group">
                    <label for="number">Enter a Number</label>
                    <input type="number" id="number" name="number" placeholder="e.g. 153, 370, 9474"
                           value="<%= request.getAttribute("inputValue") != null ? request.getAttribute("inputValue") : "" %>"
                           min="0" required>
                </div>
                <div class="btn-group">
                    <button type="submit" class="btn btn-primary" id="checkBtn">&#9889; Check Armstrong</button>
                    <a href="armstrong" class="btn btn-secondary">&#128260; Reset</a>
                </div>
            </form>
        </div>

        <% if (request.getAttribute("isArmstrong") != null) {
            boolean isArm = (Boolean) request.getAttribute("isArmstrong");
            long inputVal = (Long) request.getAttribute("inputValue");
            int digits = (Integer) request.getAttribute("digits");
            long sum = (Long) request.getAttribute("sum");
            String calculation = (String) request.getAttribute("calculation");
        %>
            <div class="result-card">
                <div class="result-header">
                    <h2>&#9989; <%= request.getAttribute("description") %></h2>
                    <span class="status-badge <%= isArm ? "success" : "info" %>">
                        <%= isArm ? "&#10004; Armstrong Number" : "&#10008; Not Armstrong" %>
                    </span>
                </div>
                <div class="result-body">
                    <div class="result-value">
Calculation: <%= calculation %>

Sum of digit powers = <%= sum %>
Original number     = <%= inputVal %>

Result: <%= sum %> <%= isArm ? "==" : "!=" %> <%= inputVal %>  &#8594;  <%= isArm ? "IS an Armstrong Number!" : "Is NOT an Armstrong Number." %>
                    </div>

                    <div class="result-stat">
                        <div class="stat-item">
                            <div class="stat-label">Number</div>
                            <div class="stat-value highlight-purple"><%= inputVal %></div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">Digits</div>
                            <div class="stat-value highlight-blue"><%= digits %></div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">Power Sum</div>
                            <div class="stat-value highlight-purple"><%= sum %></div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">Result</div>
                            <div class="stat-value <%= isArm ? "highlight-green" : "highlight-red" %>">
                                <%= isArm ? "YES" : "NO" %>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        <% } %>

    </div>

</body>
</html>
