package com.logicportal.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet to generate various number/star patterns.
 * Demonstrates nested loop logic building — a classic programming problem.
 */
@WebServlet("/pattern")
public class PatternServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String input = request.getParameter("rows");
        String patternType = request.getParameter("patternType");

        try {
            int rows = Integer.parseInt(input.trim());

            if (rows < 1 || rows > 20) {
                request.setAttribute("error", "Please enter a number between 1 and 20.");
                request.getRequestDispatcher("/pattern.jsp").forward(request, response);
                return;
            }

            if (patternType == null) patternType = "pyramid";

            String pattern = generatePattern(rows, patternType);

            request.setAttribute("inputValue", rows);
            request.setAttribute("patternType", patternType);
            request.setAttribute("pattern", pattern);
            request.setAttribute("description", capitalize(patternType) + " Pattern with " + rows + " rows");

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid input. Please enter a valid integer.");
        }

        request.getRequestDispatcher("/pattern.jsp").forward(request, response);
    }

    private String generatePattern(int n, String type) {
        StringBuilder sb = new StringBuilder();

        switch (type) {
            case "pyramid":
                for (int i = 1; i <= n; i++) {
                    sb.append("&nbsp;".repeat(n - i));
                    sb.append("* ".repeat(i).trim());
                    sb.append("<br>");
                }
                break;

            case "invertedPyramid":
                for (int i = n; i >= 1; i--) {
                    sb.append("&nbsp;".repeat(n - i));
                    sb.append("* ".repeat(i).trim());
                    sb.append("<br>");
                }
                break;

            case "diamond":
                // Upper half
                for (int i = 1; i <= n; i++) {
                    sb.append("&nbsp;".repeat(n - i));
                    sb.append("* ".repeat(i).trim());
                    sb.append("<br>");
                }
                // Lower half
                for (int i = n - 1; i >= 1; i--) {
                    sb.append("&nbsp;".repeat(n - i));
                    sb.append("* ".repeat(i).trim());
                    sb.append("<br>");
                }
                break;

            case "numberTriangle":
                for (int i = 1; i <= n; i++) {
                    for (int j = 1; j <= i; j++) {
                        sb.append(j).append(" ");
                    }
                    sb.append("<br>");
                }
                break;

            case "floydsTriangle":
                int num = 1;
                for (int i = 1; i <= n; i++) {
                    for (int j = 1; j <= i; j++) {
                        sb.append(String.format("%4d", num++));
                    }
                    sb.append("<br>");
                }
                break;

            default:
                sb.append("Unknown pattern type.");
        }

        return sb.toString();
    }

    private String capitalize(String s) {
        if (s == null || s.isEmpty()) return s;
        // Convert camelCase to Title Case
        StringBuilder result = new StringBuilder();
        result.append(Character.toUpperCase(s.charAt(0)));
        for (int i = 1; i < s.length(); i++) {
            if (Character.isUpperCase(s.charAt(i))) {
                result.append(' ');
            }
            result.append(s.charAt(i));
        }
        return result.toString();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/pattern.jsp").forward(request, response);
    }
}
