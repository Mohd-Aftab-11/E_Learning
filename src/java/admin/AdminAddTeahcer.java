package admin;

import DB.DbConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

public class AdminAddTeahcer extends HttpServlet {

    public void doPost(HttpServletRequest request, HttpServletResponse response)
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
            
            String tname = request.getParameter("tname");
            String d_o_j = request.getParameter("d_o_j");
            String address = request.getParameter("address");
            String tqualification = request.getParameter("tqualification");
            String university = request.getParameter("university");
            String course = request.getParameter("course");
            String mob = request.getParameter("mob");
            String email = request.getParameter("email");
            String login = request.getParameter("login");
            String pswd = request.getParameter("pswd");

            DbConnection db = new DbConnection();
            db.pstmt = db.con.prepareStatement("INSERT INTO teacher_mstr(tname,d_o_j,address,tqualification,university,course,mob,email,login,pswd) VALUES (?,?,?,?,?,?,?,?,?,?);");
            
            db.pstmt.setString(1, tname);
            db.pstmt.setString(2, d_o_j);
            db.pstmt.setString(3, address);
            db.pstmt.setString(4, tqualification);
            db.pstmt.setString(5, university);
            db.pstmt.setString(6, course);
            db.pstmt.setString(7, mob);
            db.pstmt.setString(8, email);
            db.pstmt.setString(9, login);
            db.pstmt.setString(10, pswd);
            int j = db.pstmt.executeUpdate();
            if (j > 0) {
                response.sendRedirect("./adminHome.jsp?msg=1");
                
            } else {
                response.sendRedirect("./adminHome.jsp?msg=0");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}