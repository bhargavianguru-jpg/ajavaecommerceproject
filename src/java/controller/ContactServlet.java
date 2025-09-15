package controller;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/ContactServlet")
public class ContactServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String subject = request.getParameter("subject");
        String message = request.getParameter("message");

        // TODO: Save to DB or send email (support system logic)

        // Pass attributes if you want to display on success page
        request.setAttribute("name", name);
        request.setAttribute("subject", subject);

        // ✅ Forward to success page
        RequestDispatcher rd = request.getRequestDispatcher("supportsuccess.jsp");
        rd.forward(request, response);
    }
}
