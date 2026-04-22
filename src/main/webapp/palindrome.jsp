<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Check if a string or number is a palindrome.">
    <title>Palindrome Checker - LogicBuilder</title>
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
                <li><a href="palindrome" class="active">&#128260; Palindrome</a></li>
                <li><a href="armstrong">&#128170; Armstrong</a></li>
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
                <span class="current">Palindrome Checker</span>
            </div>
            <h1>&#128260; Palindrome Checker</h1>
            <p>Enter a string or number to check if it reads the same forwards and backwards. Spaces and special characters are ignored.</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">
                &#9888; <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <div class="form-card">
            <h2><span class="icon">&#128260;</span> Enter Input</h2>
            <form action="palindrome" method="post" id="palindromeForm">
                <div class="form-group">
                    <label for="text">String or Number</label>
                    <input type="text" id="text" name="text" placeholder="e.g. racecar, madam, 12321"
                           value="<%= request.getAttribute("inputValue") != null ? request.getAttribute("inputValue") : "" %>"
                           required>
                </div>
                <div class="btn-group">
                    <button type="submit" class="btn btn-primary" id="checkBtn">&#9889; Check Palindrome</button>
                    <a href="palindrome" class="btn btn-secondary">&#128260; Reset</a>
                </div>
            </form>
        </div>

        <% if (request.getAttribute("isPalindrome") != null) {
            boolean isPalin = (Boolean) request.getAttribute("isPalindrome");
            String cleaned = (String) request.getAttribute("cleaned");
            String reversed = (String) request.getAttribute("reversed");
            String inputVal = (String) request.getAttribute("inputValue");
        %>
            <div class="result-card">
                <div class="result-header">
                    <h2>&#9989; <%= request.getAttribute("description") %></h2>
                    <span class="status-badge <%= isPalin ? "success" : "info" %>">
                        <%= isPalin ? "&#10004; Palindrome" : "&#10008; Not a Palindrome" %>
                    </span>
                </div>
                <div class="result-body">
                    <!-- Visual character display -->
                    <div class="palindrome-visual">
                        <% for (int i = 0; i < cleaned.length() && i < 20; i++) { %>
                            <div class="char-box <%= isPalin ? "match" : (cleaned.charAt(i) == reversed.charAt(i) ? "match" : "no-match") %>"
                                 style="animation-delay: <%= i * 0.05 %>s">
                                <%= cleaned.charAt(i) %>
                            </div>
                        <% } %>
                    </div>

                    <div class="result-stat">
                        <div class="stat-item">
                            <div class="stat-label">Original (cleaned)</div>
                            <div class="stat-value highlight-purple" style="font-size: 14px;"><%= cleaned %></div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">Reversed</div>
                            <div class="stat-value highlight-blue" style="font-size: 14px;"><%= reversed %></div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">Result</div>
                            <div class="stat-value <%= isPalin ? "highlight-green" : "highlight-red" %>">
                                <%= isPalin ? "YES" : "NO" %>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        <% } %>

    </div>

</body>
</html>
