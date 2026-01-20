package Student;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class StuLogOut extends HttpServlet {
   
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
         String enroll = null;
        String sname = null;
        try {
            HttpSession session = request.getSession(true);
            enroll = (String) session.getAttribute("enroll");
            sname = (String) session.getAttribute("sname");
            // System.out.println(enroll);
            if (enroll != null || sname != null) {
                //System.out.println("if  " + enroll);
               session.removeAttribute(enroll);
                session.removeAttribute(sname);
                session.invalidate();
                response.sendRedirect("UserLogin.jsp?error=Successfully LogOut");
            } else {
                // System.out.println("else  " + enroll);
                response.sendRedirect("UserLogin.jsp?error=Please Login");
            }
        } catch (Exception e) {
            System.out.println(e);
        }finally {
            out.close();
        }
    }
}