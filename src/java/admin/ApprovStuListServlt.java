package admin;

import DB.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class ApprovStuListServlt extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        String name = null;
        try {
            HttpSession session = request.getSession(true);
            name = (String) session.getAttribute("name");
            // System.out.println(enroll);
            if (name != null) {
                //System.out.println("if  " + enroll);
                session.setAttribute("name", name);
            } else {
                // System.out.println("else  " + enroll);
                response.sendRedirect("UserLogin.jsp?error=Please Login");
            }
        } catch (Exception e) {
            System.out.println(e);
        }
        try {
            String enroll = request.getParameter("enroll").trim();

            System.out.println(enroll);

            String type = request.getParameter("type").trim();
            System.out.println(type);
            DbConnection db = new DbConnection();
            if (type.equals("Dissp")) {
                db.pstmt = db.con.prepareStatement("UPDATE stu_login SET approval=0  WHERE enrol_no = ?;");
            }
            if (type.equals("Apprvd")) {
                db.pstmt = db.con.prepareStatement("UPDATE stu_login SET approval=1  WHERE enrol_no = ?;");
            }
            db.pstmt.setString(1, enroll);



            int j = db.pstmt.executeUpdate();
            System.out.println(j);
            if (j > 0) {
                if (type.equals("Dissp")) {
                    response.sendRedirect("./adminApprvdStuList.jsp");
                } else {
                    response.sendRedirect("./adminNtApprvdStuList.jsp");
                }
            } else {
                response.sendRedirect("./adminHome.jsp?msg=0");
            }
        } catch (Exception e) {
           System.out.println(e);
        } finally {
            out.close();
        }
    }
}