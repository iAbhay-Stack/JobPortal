package servlet;

import dao.JobDAO;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/deleteJob")
public class DeleteJobServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // 🔒 Admin check
        if (session.getAttribute("admin") == null) {
            response.sendRedirect("adminLogin.jsp");
            return;
        }

        int id = Integer.parseInt(request.getParameter("id"));

        JobDAO dao = new JobDAO();
        boolean status = dao.deleteJob(id);

        response.sendRedirect("viewJobs.jsp");
    }
}