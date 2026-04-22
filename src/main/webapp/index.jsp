<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Logical Building Problem Portal - Explore Fibonacci, Palindrome, Armstrong, Factorial, Prime Numbers and Pattern generation through interactive web-based tools.">
    <title>Logical Building Problem Portal</title>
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
                <li><a href="index.jsp" class="active">&#127968; Home</a></li>
                <li><a href="fibonacci">&#128290; Fibonacci</a></li>
                <li><a href="palindrome">&#128260; Palindrome</a></li>
                <li><a href="armstrong">&#128170; Armstrong</a></li>
                <li><a href="factorial">&#10006; Factorial</a></li>
                <li><a href="prime">&#128142; Prime</a></li>
                <li><a href="pattern">&#9650; Pattern</a></li>
            </ul>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <div class="hero-badge">&#9889; Java Servlet &amp; JSP Web Portal</div>
            <h1>
                Logical <span class="gradient-text">Building</span> Problems
            </h1>
            <p>
                An interactive web portal to explore classic logic-building problems.
                Enter your input, watch the algorithms process, and see beautifully formatted results.
            </p>
        </div>
    </section>

    <!-- Problem Cards -->
    <section class="container">
        <div class="cards-grid">

            <!-- Fibonacci -->
            <a href="fibonacci" class="problem-card" style="--card-accent: linear-gradient(135deg, #8b5cf6, #a78bfa);">
                <div class="card-icon fibonacci">&#128290;</div>
                <h3>Fibonacci Series</h3>
                <p>Generate the Fibonacci sequence up to N terms. Watch how each number is the sum of the two preceding ones.</p>
                <div class="card-arrow">
                    Explore <span>&rarr;</span>
                </div>
            </a>

            <!-- Palindrome -->
            <a href="palindrome" class="problem-card" style="--card-accent: linear-gradient(135deg, #3b82f6, #60a5fa);">
                <div class="card-icon palindrome">&#128260;</div>
                <h3>Palindrome Checker</h3>
                <p>Check if a string or number reads the same forwards and backwards with visual character comparison.</p>
                <div class="card-arrow">
                    Explore <span>&rarr;</span>
                </div>
            </a>

            <!-- Armstrong -->
            <a href="armstrong" class="problem-card" style="--card-accent: linear-gradient(135deg, #06b6d4, #22d3ee);">
                <div class="card-icon armstrong">&#128170;</div>
                <h3>Armstrong Number</h3>
                <p>Verify if a number equals the sum of its digits each raised to the power of the total digit count.</p>
                <div class="card-arrow">
                    Explore <span>&rarr;</span>
                </div>
            </a>

            <!-- Factorial -->
            <a href="factorial" class="problem-card" style="--card-accent: linear-gradient(135deg, #f59e0b, #fbbf24);">
                <div class="card-icon factorial">&#10006;</div>
                <h3>Factorial Calculator</h3>
                <p>Compute N! with arbitrary precision arithmetic. See the step-by-step multiplication chain.</p>
                <div class="card-arrow">
                    Explore <span>&rarr;</span>
                </div>
            </a>

            <!-- Prime -->
            <a href="prime" class="problem-card" style="--card-accent: linear-gradient(135deg, #10b981, #34d399);">
                <div class="card-icon prime">&#128142;</div>
                <h3>Prime Number Finder</h3>
                <p>Check primality and find all primes up to N using the efficient Sieve of Eratosthenes algorithm.</p>
                <div class="card-arrow">
                    Explore <span>&rarr;</span>
                </div>
            </a>

            <!-- Pattern -->
            <a href="pattern" class="problem-card" style="--card-accent: linear-gradient(135deg, #ec4899, #f472b6);">
                <div class="card-icon pattern">&#9650;</div>
                <h3>Pattern Generator</h3>
                <p>Build star and number patterns — pyramids, diamonds, Floyd's triangle — using nested loop logic.</p>
                <div class="card-arrow">
                    Explore <span>&rarr;</span>
                </div>
            </a>

        </div>
    </section>

</body>
</html>
