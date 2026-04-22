<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Generate the Fibonacci sequence up to N terms.">
    <title>Fibonacci Series - LogicBuilder</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- Navigation -->
    <nav class="navbar">
        <div class="container">
            <a href="index.jsp" class="navbar-brand">
                <div class="logo-icon">LB</div>
                <span>LogicBuilder</span>
            </a>
            <ul class="nav-links">
                <li><a href="index.jsp">&#127968; Home</a></li>
                <li><a href="fibonacci" class="active">&#128290; Fibonacci</a></li>
                <li><a href="palindrome">&#128260; Palindrome</a></li>
                <li><a href="armstrong">&#128170; Armstrong</a></li>
                <li><a href="factorial">&#10006; Factorial</a></li>
                <li><a href="prime">&#128142; Prime</a></li>
                <li><a href="pattern">&#9650; Pattern</a></li>
            </ul>
        </div>
    </nav>

    <div class="container page-container">

        <!-- Breadcrumb & Header -->
        <div class="page-header">
            <div class="breadcrumb">
                <a href="index.jsp">Home</a>
                <span class="separator">/</span>
                <span class="current">Fibonacci Series</span>
            </div>
            <h1>&#128290; Fibonacci Series Generator</h1>
            <p>Enter a number N to generate the first N terms of the Fibonacci sequence, where each term is the sum of the two preceding terms.</p>
        </div>

        <!-- Error Alert -->
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">
                &#9888; <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <!-- Input Form -->
        <div class="form-card">
            <h2><span class="icon">&#128290;</span> Enter Input</h2>
            <form action="fibonacci" method="post" id="fibonacciForm">
                <div class="form-group">
                    <label for="number">Number of Terms (N)</label>
                    <input type="number" id="number" name="number" placeholder="e.g. 10"
                           value="<%= request.getAttribute("inputValue") != null ? request.getAttribute("inputValue") : "" %>"
                           min="1" max="1000" required>
                </div>
                <div class="btn-group">
                    <button type="submit" class="btn btn-primary" id="computeBtn">&#9889; Generate Series</button>
                    <a href="fibonacci" class="btn btn-secondary">&#128260; Reset</a>
                </div>
            </form>
        </div>

        <!-- Result Section -->
        <% List<Long> result = (List<Long>) request.getAttribute("result");
           if (result != null) { %>
            <div class="result-card">
                <div class="result-header">
                    <h2>&#9989; <%= request.getAttribute("description") %></h2>
                    <span class="status-badge success">&#10004; Computed</span>
                </div>
                <div class="result-body">
                    <div class="result-value">
<% for (int i = 0; i < result.size(); i++) { %>
<%= result.get(i) %><% if (i < result.size() - 1) { %>, <% } %>
<% } %>
                    </div>
                    <div class="result-stat">
                        <div class="stat-item">
                            <div class="stat-label">Terms</div>
                            <div class="stat-value highlight-purple"><%= result.size() %></div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">Last Term</div>
                            <div class="stat-value highlight-blue"><%= result.get(result.size() - 1) %></div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">First Term</div>
                            <div class="stat-value highlight-green"><%= result.get(0) %></div>
                        </div>
                    </div>
                </div>
            </div>
        <% } %>

    </div>

</body>
</html>
