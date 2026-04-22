package com.logicportal.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet to check whether a given number is an Armstrong (Narcissistic) number.
 * An Armstrong number of n digits is a number where the sum of each digit
 * raised to the power of n equals the number itself.
 * Example: 153 = 1^3 + 5^3 + 3^3 = 1 + 125 + 27 = 153
 */
@WebServlet("/armstrong")
public class ArmstrongServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String input = request.getParameter("number");

        try {
            long number = Long.parseLong(input.trim());

            if (number < 0) {
                request.setAttribute("error", "Please enter a non-negative integer.");
                request.getRequestDispatcher("/armstrong.jsp").forward(request, response);
                return;
            }

            String numStr = String.valueOf(number);
            int digits = numStr.length();
            long sum = 0;
            long temp = number;

            StringBuilder calculation = new StringBuilder();

            while (temp > 0) {
                long digit = temp % 10;
                long power = (long) Math.pow(digit, digits);
                sum += power;
                if (calculation.length() > 0) {
                    calculation.insert(0, " + ");
                }
                calculation.insert(0, digit + "^" + digits + "=" + power);
                temp /= 10;
            }

            boolean isArmstrong = (sum == number);

            request.setAttribute("inputValue", number);
            request.setAttribute("digits", digits);
            request.setAttribute("sum", sum);
            request.setAttribute("calculation", calculation.toString());
            request.setAttribute("isArmstrong", isArmstrong);
            request.setAttribute("description", "Armstrong Number Check for: " + number);

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid input. Please enter a valid integer.");
        }

        request.getRequestDispatcher("/armstrong.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/armstrong.jsp").forward(request, response);
    }
}
