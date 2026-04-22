<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Generate star and number patterns using nested loop logic.">
    <title>Pattern Generator - LogicBuilder</title>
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
                <li><a href="prime">&#128142; Prime</a></li>
                <li><a href="pattern" class="active">&#9650; Pattern</a></li>
            </ul>
        </div>
    </nav>

    <div class="container page-container">

        <div class="page-header">
            <div class="breadcrumb">
                <a href="index.jsp">Home</a>
                <span class="separator">/</span>
                <span class="current">Pattern Generator</span>
            </div>
            <h1>&#9650; Pattern Generator</h1>
            <p>Build elegant star and number patterns using nested loop logic — a fundamental programming exercise that sharpens algorithmic thinking.</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error">
                &#9888; <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <div class="form-card">
            <h2><span class="icon">&#9650;</span> Enter Input</h2>
            <form action="pattern" method="post" id="patternForm">
                <div class="form-row">
                    <div class="form-group">
                        <label for="rows">Number of Rows (1–20)</label>
                        <input type="number" id="rows" name="rows" placeholder="e.g. 5"
                               value="<%= request.getAttribute("inputValue") != null ? request.getAttribute("inputValue") : "" %>"
                               min="1" max="20" required>
                    </div>
                    <div class="form-group">
                        <label for="patternType">Pattern Type</label>
                        <select id="patternType" name="patternType">
                            <option value="pyramid" <%= "pyramid".equals(request.getAttribute("patternType")) ? "selected" : "" %>>&#9650; Star Pyramid</option>
                            <option value="invertedPyramid" <%= "invertedPyramid".equals(request.getAttribute("patternType")) ? "selected" : "" %>>&#9660; Inverted Pyramid</option>
                            <option value="diamond" <%= "diamond".equals(request.getAttribute("patternType")) ? "selected" : "" %>>&#9670; Diamond</option>
                            <option value="numberTriangle" <%= "numberTriangle".equals(request.getAttribute("patternType")) ? "selected" : "" %>>&#128290; Number Triangle</option>
                            <option value="floydsTriangle" <%= "floydsTriangle".equals(request.getAttribute("patternType")) ? "selected" : "" %>>&#128200; Floyd's Triangle</option>
                        </select>
                    </div>
                </div>
                <div class="btn-group">
                    <button type="submit" class="btn btn-primary" id="generateBtn">&#9889; Generate Pattern</button>
                    <a href="pattern" class="btn btn-secondary">&#128260; Reset</a>
                </div>
            </form>
        </div>

        <% if (request.getAttribute("pattern") != null) { %>
            <div class="result-card">
                <div class="result-header">
                    <h2>&#9989; <%= request.getAttribute("description") %></h2>
                    <span class="status-badge success">&#10004; Generated</span>
                </div>
                <div class="result-body">
                    <div class="pattern-display">
                        <%= request.getAttribute("pattern") %>
                    </div>

                    <div class="result-stat">
                        <div class="stat-item">
                            <div class="stat-label">Rows</div>
                            <div class="stat-value highlight-purple"><%= request.getAttribute("inputValue") %></div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">Pattern</div>
                            <div class="stat-value highlight-blue" style="font-size: 14px;"><%= request.getAttribute("patternType") %></div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-label">Logic</div>
                            <div class="stat-value highlight-green" style="font-size: 13px;">Nested Loops</div>
                        </div>
                    </div>
                </div>
            </div>
        <% } %>

    </div>

</body>
</html>
