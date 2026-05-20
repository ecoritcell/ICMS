

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;

//import main.java.SectionDO;
//import main.java.SectionDAO;

/**
 * Servlet implementation class SectionServlet
 */
@WebServlet("/SectionServlet")
public class SectionServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		System.out.println("Section Servelt called");
		SectionDAO secDAO = new SectionDAO();		
		 try {
	            List<SectionDO> listSection = secDAO.getAllSection();
	            String json = new Gson().toJson(listSection);	     
	            System.out.println("Json : " + json);
	            response.setContentType("application/json");
	            response.setCharacterEncoding("UTF-8");
	            response.getWriter().write(json);
	 	 
	        } catch (Exception e) {
	        	System.out.println("Excepetion occured in DivisionServlet");
	            e.printStackTrace();
	            throw new ServletException(e);
	        }			
	}
	

}
