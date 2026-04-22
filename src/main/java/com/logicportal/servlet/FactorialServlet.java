package com.logicportal.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigInteger;

/**
 * Servlet to compute the factorial of a given number.
 * Uses BigInteger to handle very large results.
 * Demonstrates iterative computation with arbitrary precision.
 */
@WebServlet("/factorial")
public class FactorialServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String input = request.getParameter("number");

        try {
            int n = Integer.parseInt(input.trim());

            if (n < 0 || n > 500) {
                request.setAttribute("error", "Please enter a non-negative integer between 0 and 500.");
                request.getRequestDispatcher("/factorial.jsp").forward(request, response);
                return;
            }

            BigInteger factorial = BigInteger.ONE;
            StringBuilder steps = new StringBuilder();
            steps.append(n).append("! = ");

            if (n == 0 || n == 1) {
                steps.append("1");
            } else {
                for (int i = n; i >= 1; i--) {
                    factorial = factorial.multiply(BigInteger.valueOf(i));
                    steps.append(i);
                    if (i > 1) steps.append(" × ");
                }
            }

            request.setAttribute("inputValue", n);
            request.setAttribute("factorial", factorial.toString());
            request.setAttribute("steps", steps.toString());
            request.setAttribute("digitCount", factorial.toString().length());
            request.setAttribute("description", "Factorial of " + n);

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid input. Please enter a valid integer.");
        }

        request.getRequestDispatcher("/factorial.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/factorial.jsp").forward(request, response);
    }
}
