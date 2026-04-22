package com.logicportal.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * Servlet to generate the Fibonacci series up to N terms.
 * Demonstrates iterative logic building with dynamic output.
 */
@WebServlet("/fibonacci")
public class FibonacciServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String input = request.getParameter("number");
        try {
            int n = Integer.parseInt(input.trim());

            if (n <= 0 || n > 1000) {
                request.setAttribute("error", "Please enter a positive integer between 1 and 1000.");
                request.getRequestDispatcher("/fibonacci.jsp").forward(request, response);
                return;
            }

            List<Long> series = new ArrayList<>();
            long a = 0, b = 1;
            for (int i = 0; i < n; i++) {
                series.add(a);
                long temp = a + b;
                a = b;
                b = temp;
            }

            request.setAttribute("result", series);
            request.setAttribute("inputValue", n);
            request.setAttribute("description", "Fibonacci Series up to " + n + " terms");

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid input. Please enter a valid integer.");
        }

        request.getRequestDispatcher("/fibonacci.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/fibonacci.jsp").forward(request, response);
    }
}
