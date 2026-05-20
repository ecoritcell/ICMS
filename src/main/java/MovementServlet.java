

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;

//import main.java.MovementDAO;
//import main.java.MovementDO;

/**
 * Servlet implementation class MovementServlet
 */
@WebServlet("/MovementServlet")
public class MovementServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		System.out.println("MovementServlet called");
		String operation = request.getParameter("operation");
		System.out.println("operation " + operation);
		if(operation.equals("insert")) {
			System.out.println("Movement insert operation called");
			try {
				  int complainId = Integer.parseInt(request.getParameter("complainId"));
				  String fromUserId = request.getParameter("fromUserId"); 
				  String toUserId = request.getParameter("toUserId");
				  String remarks = request.getParameter("remarks"); 
				  int status  = Integer.parseInt(request.getParameter("status")); 
				  
				  MovementDAO movementDAO = new MovementDAO();
				  int newMovementId = movementDAO.insertNewMovement(complainId, fromUserId, toUserId, remarks,status);
				  String movementId =Integer.toString(newMovementId); 
				  response.setContentType("text/plain");
				  response.getWriter().write(movementId);
			} catch (Exception e) {
				System.out.println("Excepetion occured in ComplainServlet");
				e.printStackTrace();
				throw new ServletException(e);
			}
		}else if(operation.equals("getAllMovementForComplainId")) {
			
			System.out.println("getAllMovementForComplainId operation called");
			int complainId = Integer.parseInt(request.getParameter("complainId"));
			if(complainId > 0)
			{				
				try {
					  MovementDAO movementDAO = new MovementDAO();
					  List<MovementDO> listComplain = movementDAO.getAllMovementsForComplainId(complainId);				  
					  String json = new Gson().toJson(listComplain);	     
			          System.out.println("Json : " + json);
			          response.setContentType("application/json");
			          response.setCharacterEncoding("UTF-8");
			          response.getWriter().write(json);
				} catch (Exception e) {
					System.out.println("Excepetion occured in ComplainServlet");
					e.printStackTrace();
					throw new ServletException(e);
				}
				
			}	
		}
	}

}
