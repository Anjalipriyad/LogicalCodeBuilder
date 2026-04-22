# Logical Building Problem Portal

A Java Web Portal built with **Servlet** and **JSP** that implements classic logical building problems with an interactive, modern UI.

## 🚀 Features

| # | Problem | Description | Servlet |
|---|---------|-------------|---------|
| 1 | **Fibonacci Series** | Generate N terms of the Fibonacci sequence | `FibonacciServlet.java` |
| 2 | **Palindrome Checker** | Check if a string/number reads the same forwards & backwards | `PalindromeServlet.java` |
| 3 | **Armstrong Number** | Verify if a number equals sum of digits^n (e.g. 153 = 1³+5³+3³) | `ArmstrongServlet.java` |
| 4 | **Factorial Calculator** | Compute N! with BigInteger precision | `FactorialServlet.java` |
| 5 | **Prime Number Finder** | Find all primes up to N using Sieve of Eratosthenes | `PrimeServlet.java` |
| 6 | **Pattern Generator** | Generate star/number patterns (Pyramid, Diamond, Floyd's) | `PatternServlet.java` |

## 📁 Project Structure

```
LogicalBuildingPortal/
├── pom.xml                                          # Maven build config
├── src/main/java/com/logicportal/servlet/
│   ├── FibonacciServlet.java                        # Fibonacci series logic
│   ├── PalindromeServlet.java                       # Palindrome check logic 
│   ├── ArmstrongServlet.java                        # Armstrong number logic
│   ├── FactorialServlet.java                        # Factorial computation
│   ├── PrimeServlet.java                            # Prime number finder
│   └── PatternServlet.java                          # Pattern generator
├── src/main/webapp/
│   ├── WEB-INF/web.xml                              # Deployment descriptor
│   ├── css/style.css                                # Complete UI design system
│   ├── index.jsp                                    # Landing page
│   ├── fibonacci.jsp                                # Fibonacci input/output
│   ├── palindrome.jsp                               # Palindrome input/output
│   ├── armstrong.jsp                                 # Armstrong input/output
│   ├── factorial.jsp                                # Factorial input/output
│   ├── prime.jsp                                    # Prime input/output
│   └── pattern.jsp                                  # Pattern input/output
```

## 🛠️ How to Build & Run

### Prerequisites
- **Java 17+** (JDK)
- **Apache Maven** (3.8+)
- **Apache Tomcat 10+** (supports Jakarta Servlet 5.0)

### Option 1: Using Maven + Tomcat

```bash
# 1. Install Maven if not already installed
sudo apt install maven

# 2. Build the project
cd LogicalBuildingPortal
mvn clean package

# 3. Copy the WAR file to Tomcat's webapps directory
cp target/LogicalBuildingPortal.war /path/to/tomcat/webapps/

# 4. Start Tomcat
/path/to/tomcat/bin/startup.sh

# 5. Open in browser
# http://localhost:8080/LogicalBuildingPortal/
```

### Option 2: Using an IDE (Eclipse/IntelliJ)

1. Import as a **Maven Project**
2. Configure a **Tomcat 10** server
3. Deploy the project to the server
4. Run and open `http://localhost:8080/LogicalBuildingPortal/`

## 🎯 How It Works

Each problem follows the **Servlet-JSP MVC pattern**:

1. **User visits** a JSP page (e.g., `fibonacci.jsp`) → displays the input form
2. **User submits** the form → sends a POST request to the Servlet (e.g., `/fibonacci`)
3. **Servlet processes** the input, computes the result, and sets request attributes
4. **Servlet forwards** back to the JSP with results
5. **JSP renders** the output with rich visual formatting

```
Browser → JSP (Form) → Servlet (Logic) → JSP (Result)
```

## 📝 Technologies Used

- **Java 17** — Core language
- **Jakarta Servlet 5.0** — HTTP request/response handling
- **JSP (JavaServer Pages)** — Dynamic HTML rendering
- **CSS3** — Modern dark-themed UI with glassmorphism effects
- **Maven** — Build and dependency management
