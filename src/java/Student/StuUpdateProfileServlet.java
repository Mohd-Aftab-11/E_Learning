/*
 * To change this template, choose Tools | Templates
 * and open the template in the editor.
 */
package Student;

import DB.DbConnection;
import com.oreilly.servlet.multipart.FilePart;
import com.oreilly.servlet.multipart.MultipartParser;
import com.oreilly.servlet.multipart.ParamPart;
import com.oreilly.servlet.multipart.Part;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author chandan
 */
public class StuUpdateProfileServlet extends HttpServlet {

    /** 
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code> methods.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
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
                session.setAttribute("enroll", enroll);
                session.setAttribute("sname", sname);
            } else {
                // System.out.println("else  " + enroll);
                response.sendRedirect("UserLogin.jsp?error=Please Login");
            }
        } catch (Exception e) {
            System.out.println(e);

        }
        String[] value = new String[17];

        File f = null;
        int i = 0;
        long s = 0;
        
        try {
            MultipartParser mps = new MultipartParser(request, 5 * 1024 * 1024);
            Part part;
            while ((part = mps.readNextPart()) != null) {
                String name = part.getName();
                if (part.isParam()) {

                    System.out.print(i);
                    ParamPart paramPart = (ParamPart) part;


                    value[i] = paramPart.getStringValue();
//
                    i++;
                } else if (part.isFile()) {
                    FilePart filePart = (FilePart) part;
                    String fileName = filePart.getFileName();
                    System.out.println(fileName);
                    f = new File(fileName);
                    if (fileName != null) {
                        s = filePart.writeTo(f);
                    }
                }
            }
            FileInputStream fis = new FileInputStream(f);

            DbConnection db = new DbConnection();
            db.pstmt = db.con.prepareStatement("UPDATE stu_mstr SET sname = ?,  f_name = ?,  d_o_b = ?,  clas = ?,  College = ?,  city = ?,  state = ?,  country = ?,  mob = ?,    photo = ?,  email = ? WHERE enrol_no = '" + enroll + "';");

            db.pstmt.setString(1, value[2]);
            db.pstmt.setString(2, value[3]);
            db.pstmt.setString(3, value[4]);
            db.pstmt.setString(4, value[5]);
            db.pstmt.setString(5, value[6]);
            db.pstmt.setString(6, value[7]);
            db.pstmt.setString(7, value[8]);
            db.pstmt.setString(8, value[9]);
            db.pstmt.setString(9, value[10]);
            //db.pstmt.setString(10, value[9]);
            
            db.pstmt.setBinaryStream(10, fis, fis.available());
            db.pstmt.setString(11, value[12]);
            int j = db.pstmt.executeUpdate();

            if (j > 0) {
                // String lastiInsertId = null;
               //db.rst = db.stmt.executeQuery("UPDATE stu_login SET  hint_question = ?,  hint_answr = ? WHERE enrol_no = ? ");
                db.pstmt = db.con.prepareStatement("UPDATE stu_login SET  hint_question = ?,  hint_answr = ? WHERE enrol_no = '"+enroll+"' ");

                db.pstmt.setString(1, value[13]);
                db.pstmt.setString(2, value[14]);

                j = db.pstmt.executeUpdate();
                if (j > 0) {

                    response.sendRedirect("studentHome.jsp?msg=1");
                }

            } else {
                response.sendRedirect("studentHome.jsp?msg=0");
            }



        } catch (Exception e) {
            System.out.println(e);
        } finally {
            out.close();
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /** 
     * Handles the HTTP <code>GET</code> method.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /** 
     * Handles the HTTP <code>POST</code> method.
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /** 
     * Returns a short description of the servlet.
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>
}