<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Compute the factorial of a number with arbitrary precision.">
    <title>Factorial Calculator - LogicBuilder</title>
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
                <li><a href="armstrong">&#128170; Armstrong</a></li>
                <li><a href="factorial" class="active">&#10006; Factorial</a></li>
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
                <span class="current">Factorial Calculator</span>
            </div>
            <h1>&#10006; Factorial Calculator</h1>
            <p>Compute N! (N factorial) — the product of all positive integers up to N. Uses BigInteger for exact precision even for very large numbers.</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">
                &#9888; <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <div class="form-card">
            <h2><span class="icon">&#10006;</span> Enter Input</h2>
            <form action="factorial" method="post" id="factorialForm">
                <div class="form-group">
                    <label for="number">Enter a Number (0–500)</label>
                    <input type="number" id="number" name="number" placeholder="e.g. 20"
                           value="<%= request.getAttribute("inputValue") != null ? request.getAttribute("inputValue") : "" %>"
                           min="0" max="500" required>
                </div>
                <div class="btn-group">
                    <button type="submit" class="btn btn-primary" id="computeBtn">&#9889; Compute Factorial</button>
                    <a href="factorial" class="btn btn-secondary">&#128260; Reset</a>
                </div>
            </form>
        </div>

        <% if (request.getAttribute("factorial") != null) {
            String factorial = (String) request.getAttribute("factorial");
            String steps = (String) request.getAttribute("steps");
            int digitCount = (Integer) request.getAttribute("digitCount");
            int inputVal = (Integer) request.getAttribute("inputValue");
        %>
            <div class="result-card">
                <div class="result-header">
                    <h2>&#9989; <%= request.getAttribute("description") %></h2>
                    <span class="status-badge success">&#10004; Computed</span>
                </div>
                <div class="result-body">
                    <div class="alert alert-info">
                        &#128200; Formula: <%= steps %>
                    </div>
                    <div class="result-value">
<%= inputVal %>! = <%= factorial %>
                    </div>

                    <div class="result-stat">
                        <div class="stat-item">
                            <div class="stat-label">Input</div>
                            <div class="stat-value highlight-purple"><%= inputVal %></div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">Digits in Result</div>
                            <div class="stat-value highlight-blue"><%= digitCount %></div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">Precision</div>
                            <div class="stat-value highlight-green">Exact</div>
                        </div>
                    </div>
                </div>
            </div>
        <% } %>

    </div>

</body>
</html>
