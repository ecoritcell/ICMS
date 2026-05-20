
import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;

//import com.google.gson.Gson;
//
//import ComplainDAO;
//import main.java.ComplainDO;
//import main.java.MovementDAO;
//import main.java.ReportDO;

/**
 * Servlet implementation class ComplainServlet
 */
@WebServlet("/ComplainServlet")
public class ComplainServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	
@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		System.out.println("dateWiseReport called");
		String operation = req.getParameter("operation");
		System.out.println("operation " + operation);
		if (operation.equals("dateWiseReport")) {

			String fromDate = req.getParameter("fromDate");
			System.out.println("fromDate " + fromDate);
			String toDate = req.getParameter("toDate");
			System.out.println("toDate " + toDate);
			String division = req.getParameter("division");
			int divCode = Integer.parseInt(division);

			if(fromDate.length() > 0 && toDate.length() >0)
			{				
				try {
					ComplainDAO compDAO = new ComplainDAO();
					List<ReportDO> reportList = compDAO.getDateWiseReport(fromDate,toDate,divCode);			  
					String json = new Gson().toJson(reportList);	     
					System.out.println("Json : " + json);
					resp.setContentType("application/json");
					resp.setCharacterEncoding("UTF-8");
					resp.getWriter().write(json);
				} catch (Exception e) {
					System.out.println("Excepetion occured in ComplainServlet");
					e.printStackTrace();
					throw new ServletException(e);
				}

			}	 

		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub

		System.out.println("ComplainServlet called");
		
		String operation = request.getParameter("operation");
		System.out.println("operation " + operation);
		
		/*
		 * if(operation.equals("insert")) {
		 * System.out.println("inser operation called"); try { int unitCode =
		 * Integer.parseInt(request.getParameter("unitCode")); String unitDesc =
		 * request.getParameter("unitDesc"); String sectionCode =
		 * request.getParameter("secCode"); String sectionDesc =
		 * request.getParameter("secDesc"); String userId =
		 * request.getParameter("userId"); String userName =
		 * request.getParameter("userName"); String userMobile =
		 * request.getParameter("userMobile"); String userEmail =
		 * request.getParameter("userEmail"); String remarks =
		 * request.getParameter("remarks"); String filePath = ""; String fileName = "";
		 * Part filePart = request.getPart("file"); if (filePart != null) {
		 * System.out.println("filePart : "); }
		 * 
		 * System.out.println("user id : "+userId);
		 * 
		 * ComplainDAO compDAO = new ComplainDAO(); int newComplainId = -1;
		 * newComplainId = compDAO.registerNewComplain(unitCode, unitDesc, sectionCode,
		 * sectionDesc, userId,
		 * userName,userMobile,userEmail,remarks,fileName,filePath);
		 * 
		 * if(newComplainId>0) { MovementDAO movementDAO = new MovementDAO(); int
		 * movementId = movementDAO.insertFirstMovement(newComplainId, userId,
		 * "ECOR01ACCT004", remarks); System.out.println("Movement Id is = " +
		 * movementId); }
		 * 
		 * String compId =Integer.toString(newComplainId);
		 * response.setContentType("text/plain"); response.getWriter().write(compId);
		 * 
		 * } catch (Exception e) {
		 * System.out.println("Excepetion occured in ComplainServlet");
		 * e.printStackTrace(); throw new ServletException(e); } } else
		 */
		if (operation.equals("select")) {
			
			System.out.println("select operation called");
			String comId = request.getParameter("complainId");
			if(comId.length() > 0)
			{
				int complainId = Integer.parseInt(comId);
				
				try {
					  ComplainDAO compDAO = new ComplainDAO();
					  List<ComplainDO> listComplain = compDAO.getComplainByComplainId(complainId);					  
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
		else if (operation.equals("selectbyCurrentlyWith")) {
			
			System.out.println("selectbyCurrentlyWith operation called");
			String currentlyWith = request.getParameter("currentlyWith"); 
			if(currentlyWith.length() > 0)
			{				
				try {
					  ComplainDAO compDAO = new ComplainDAO();
					  List<ComplainDO> listComplain = compDAO.getComplainByCurrentlyWith(currentlyWith);			  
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
		  else if (operation.equals("dateWiseReport")) {
		  
		  System.out.println("dateWiseReport operation called"); 
		  String fromDate = request.getParameter("fromDate"); 
		  String toDate = request.getParameter("toDate"); 
		  String unitCode = request.getParameter("division"); 
		  int divCode = Integer.parseInt(unitCode);
		  if(fromDate.length() > 0 && toDate.length()>0) { 
			  
			  try { 
				  
				  ComplainDAO compDAO = new ComplainDAO(); 
				  List<ReportDO> reportList = compDAO.getDateWiseReport(fromDate,toDate,divCode); 
				  String json = new Gson().toJson(reportList); 
				  System.out.println("Json : " + json);
				  response.setContentType("application/json");
				  response.setCharacterEncoding("UTF-8"); response.getWriter().write(json); }
			  catch (Exception e) {
			  		System.out.println("Excepetion occured in ComplainServlet");
			  		e.printStackTrace(); throw new ServletException(e); }
		  
		  		}
		  
		  }
		  else if (operation.equals("getDateWiseComplainReport")) {
			  
			  System.out.println("getDateWiseComplainReport operation called"); 
			  String fromDate = request.getParameter("fromDate"); 
			  String toDate = request.getParameter("toDate"); 
			  String unitCode = request.getParameter("division"); 
			  String complainStatus = request.getParameter("complainStatus"); 
			  int divCode = Integer.parseInt(unitCode);
			  int compStatus = Integer.parseInt(complainStatus);
			  if(fromDate.length() > 0 && toDate.length()>0) { 
				  
				  try { 
					  
					  ComplainDAO compDAO = new ComplainDAO(); 
					  List<ComplainDO> reportList = compDAO.getDateWiseComplainReport(fromDate,toDate,divCode,compStatus); 
					  String json = new Gson().toJson(reportList); 
					  System.out.println("getDateWiseComplainReport Json : " + json);
					  response.setContentType("application/json");
					  response.setCharacterEncoding("UTF-8"); response.getWriter().write(json); }
				  catch (Exception e) {
				  		System.out.println("Excepetion occured in ComplainServlet");
				  		e.printStackTrace(); throw new ServletException(e); }
			  
			  		}
			  
			  }
		  	else if (operation.equals("getComplainByUserIdAndDateBetween")) {
			  
			  System.out.println("getDateWiseComplainReport operation called"); 
			  String fromDate = request.getParameter("fromDate"); 
			  String toDate = request.getParameter("toDate"); 
			  String userId = request.getParameter("userId"); 
			  System.out.println("fromDate :" +fromDate +"toDate" + toDate + "userId" + userId);
			  if(fromDate.length() > 0 && toDate.length()>0 && userId.length() > 0) { 
				  
				  try { 
					  
					  ComplainDAO compDAO = new ComplainDAO(); 
					  List<ComplainDO> reportList = compDAO.getComplainByUserIdAndDateBetween(fromDate,toDate,userId); 
					  String json = new Gson().toJson(reportList); 
					  System.out.println("getComplainByUserIdAndDateBetween Json : " + json);
					  response.setContentType("application/json");
					  response.setCharacterEncoding("UTF-8"); response.getWriter().write(json); }
				  catch (Exception e) {
				  		System.out.println("Excepetion occured in getComplainByUserIdAndDateBetween");
				  		e.printStackTrace(); throw new ServletException(e); }
			  
			  		}
			  
			  }
	}

}
