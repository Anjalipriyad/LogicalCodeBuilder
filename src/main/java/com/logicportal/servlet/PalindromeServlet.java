package com.logicportal.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet to check whether a given string or number is a Palindrome.
 * Supports both numeric and text-based palindrome detection.
 */
@WebServlet("/palindrome")
public class PalindromeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String input = request.getParameter("text");

        if (input == null || input.trim().isEmpty()) {
            request.setAttribute("error", "Please enter a string or number to check.");
            request.getRequestDispatcher("/palindrome.jsp").forward(request, response);
            return;
        }

        String cleaned = input.trim().toLowerCase().replaceAll("[^a-z0-9]", "");
        String reversed = new StringBuilder(cleaned).reverse().toString();
        boolean isPalindrome = cleaned.equals(reversed);

        request.setAttribute("inputValue", input.trim());
        request.setAttribute("cleaned", cleaned);
        request.setAttribute("reversed", reversed);
        request.setAttribute("isPalindrome", isPalindrome);
        request.setAttribute("description", "Palindrome Check for: \"" + input.trim() + "\"");

        request.getRequestDispatcher("/palindrome.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/palindrome.jsp").forward(request, response);
    }
}
