

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.google.gson.Gson;
import java.util.List;
//import main.java.DivisionDAO;
//import main.java.DivisionDO;
/**
 * Servlet implementation class DivisionServlet
 */
@WebServlet("/DivisionServlet")
public class DivisionServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		System.out.println("DivisionServlet called");
		DivisionDAO divDAO = new DivisionDAO();		
		 try {
	            List<DivisionDO> listCatagory = divDAO.getDivsionlist();
//	            request.setAttribute("listCategory", listCatagory);	            
	            String json = new Gson().toJson(listCatagory);	     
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
