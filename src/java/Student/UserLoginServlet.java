package Student;

import DB.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import org.apache.catalina.Session;

public class UserLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        try {
            String usrlogin = request.getParameter("user").trim();
            String pswd = request.getParameter("pswd").trim();
            String role = request.getParameter("role").trim();
            System.out.println(usrlogin);
            DbConnection dc = new DbConnection();
            if (role.equals("stu")) {
                dc.rst = dc.stmt.executeQuery("SELECT  enrol_no FROM stu_login WHERE user_id='" + usrlogin + "' and pswd= '" + pswd + "' and approval=1 ");
                if (dc.rst.next()) {
                    String enroll = dc.rst.getString(1);
                    dc.rst = dc.stmt.executeQuery("SELECT  sname FROM stu_mstr WHERE enrol_no= '" + enroll + "'  ");
                    dc.rst.next();
                    HttpSession session = request.getSession();
                    session.setAttribute("enroll", enroll);
                    session.setAttribute("sname", dc.rst.getString(1));
                    response.sendRedirect("studentHome.jsp");
                } else {
                    response.sendRedirect("UserLogin.jsp?error=Sorry ! Either You aren't approved or  Wrong User Name /Password ! Plz contact to Admin or try again");
                }
            }
            if (role.equals("techr")) {
                dc.rst = dc.stmt.executeQuery("SELECT  t_id,tname FROM teacher_mstr WHERE t_id='" + usrlogin + "' and pswd='" + pswd + "'");
                if (dc.rst.next()) {
                    HttpSession session = request.getSession();
                    session.setAttribute("tid", dc.rst.getString(1));
                    session.setAttribute("name", dc.rst.getString(2));
                    response.sendRedirect("techrHome.jsp");
                } else {
                    response.sendRedirect("UserLogin.jsp?error=Invalid Teacher ID/Password !");
                }
            }
            if (role.equals("admin")) {
                dc.rst = dc.stmt.executeQuery("SELECT  login FROM admin WHERE login='" + usrlogin + "' and pswd='" + pswd + "'");
                if (dc.rst.next()) {
                    HttpSession session = request.getSession();
                    session.setAttribute("name", dc.rst.getString(1));
                    response.sendRedirect("adminHome.jsp");
                } else {
                    response.sendRedirect("UserLogin.jsp?error=Invalid User Name/Password !");
                }
            }
        } catch (Exception e) {
            System.out.println(e);

        } finally {
            out.close();
        }
    }
}