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
 * Servlet to check if a number is prime and find all primes up to N.
 * Implements the Sieve of Eratosthenes algorithm for efficient computation.
 */
@WebServlet("/prime")
public class PrimeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String input = request.getParameter("number");

        try {
            int n = Integer.parseInt(input.trim());

            if (n < 2 || n > 100000) {
                request.setAttribute("error", "Please enter an integer between 2 and 100,000.");
                request.getRequestDispatcher("/prime.jsp").forward(request, response);
                return;
            }

            // Check if n itself is prime
            boolean isPrime = isPrime(n);

            // Find all primes up to n using Sieve of Eratosthenes
            List<Integer> primes = sieveOfEratosthenes(n);

            request.setAttribute("inputValue", n);
            request.setAttribute("isPrime", isPrime);
            request.setAttribute("primes", primes);
            request.setAttribute("primeCount", primes.size());
            request.setAttribute("description", "Prime Number Analysis for: " + n);

        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid input. Please enter a valid integer.");
        }

        request.getRequestDispatcher("/prime.jsp").forward(request, response);
    }

    private boolean isPrime(int n) {
        if (n < 2) return false;
        if (n == 2 || n == 3) return true;
        if (n % 2 == 0 || n % 3 == 0) return false;
        for (int i = 5; i * i <= n; i += 6) {
            if (n % i == 0 || n % (i + 2) == 0) return false;
        }
        return true;
    }

    private List<Integer> sieveOfEratosthenes(int limit) {
        boolean[] isComposite = new boolean[limit + 1];
        List<Integer> primes = new ArrayList<>();

        for (int i = 2; i <= limit; i++) {
            if (!isComposite[i]) {
                primes.add(i);
                for (long j = (long) i * i; j <= limit; j += i) {
                    isComposite[(int) j] = true;
                }
            }
        }
        return primes;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/prime.jsp").forward(request, response);
    }
}
