package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.User;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = new User();

        user.setUserId(request.getParameter("userid"));
        user.setPassword(request.getParameter("password"));
        user.setName(request.getParameter("name"));
        user.setAddress(request.getParameter("address"));
        user.setCountry(request.getParameter("country"));
        user.setZip(request.getParameter("zip"));
        user.setEmail(request.getParameter("email"));
        user.setSex(request.getParameter("sex"));
        user.setLanguage(request.getParameter("language"));
        user.setAbout(request.getParameter("about"));

        // Just show success message (no DB required)
        response.setContentType("text/html");
        response.getWriter().println("<h2>Registration Successful</h2>");
    }
}
