<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Check primality and find all prime numbers up to N.">
    <title>Prime Number Finder - LogicBuilder</title>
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
                <li><a href="factorial">&#10006; Factorial</a></li>
                <li><a href="prime" class="active">&#128142; Prime</a></li>
                <li><a href="pattern">&#9650; Pattern</a></li>
            </ul>
        </div>
    </nav>

    <div class="container page-container">

        <div class="page-header">
            <div class="breadcrumb">
                <a href="index.jsp">Home</a>
                <span class="separator">/</span>
                <span class="current">Prime Number Finder</span>
            </div>
            <h1>&#128142; Prime Number Finder</h1>
            <p>Check if a number is prime and discover all prime numbers up to N using the Sieve of Eratosthenes — one of the oldest and most efficient prime-finding algorithms.</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">
                &#9888; <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <div class="form-card">
            <h2><span class="icon">&#128142;</span> Enter Input</h2>
            <form action="prime" method="post" id="primeForm">
                <div class="form-group">
                    <label for="number">Enter a Number (2–100,000)</label>
                    <input type="number" id="number" name="number" placeholder="e.g. 100"
                           value="<%= request.getAttribute("inputValue") != null ? request.getAttribute("inputValue") : "" %>"
                           min="2" max="100000" required>
                </div>
                <div class="btn-group">
                    <button type="submit" class="btn btn-primary" id="findBtn">&#9889; Find Primes</button>
                    <a href="prime" class="btn btn-secondary">&#128260; Reset</a>
                </div>
            </form>
        </div>

        <% if (request.getAttribute("isPrime") != null) {
            boolean isPrime = (Boolean) request.getAttribute("isPrime");
            List<Integer> primes = (List<Integer>) request.getAttribute("primes");
            int primeCount = (Integer) request.getAttribute("primeCount");
            int inputVal = (Integer) request.getAttribute("inputValue");
        %>
            <div class="result-card">
                <div class="result-header">
                    <h2>&#9989; <%= request.getAttribute("description") %></h2>
                    <span class="status-badge <%= isPrime ? "success" : "info" %>">
                        <%= isPrime ? "&#10004; " + inputVal + " is Prime" : "&#10008; " + inputVal + " is Not Prime" %>
                    </span>
                </div>
                <div class="result-body">
                    <div class="result-stat">
                        <div class="stat-item">
                            <div class="stat-label">Is <%= inputVal %> Prime?</div>
                            <div class="stat-value <%= isPrime ? "highlight-green" : "highlight-red" %>">
                                <%= isPrime ? "YES" : "NO" %>
                            </div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">Primes up to <%= inputVal %></div>
                            <div class="stat-value highlight-purple"><%= primeCount %></div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">Algorithm</div>
                            <div class="stat-value highlight-blue" style="font-size: 12px;">Sieve of Eratosthenes</div>
                        </div>
                    </div>

                    <h3 style="margin-top: 24px; margin-bottom: 12px; font-size: 14px; color: var(--text-secondary);">
                        All <%= primeCount %> primes up to <%= inputVal %>:
                    </h3>
                    <div class="prime-grid">
                        <% for (int p : primes) { %>
                            <span class="prime-num"><%= p %></span>
                        <% } %>
                    </div>
                </div>
            </div>
        <% } %>

    </div>

</body>
</html>
