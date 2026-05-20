

import java.io.IOException;
import java.io.InputStream;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

/*import com.itextpdf.text.pdf.parser.clipper.Path;
*/
import application.AppConfig;

import java.io.File;
import java.io.FileOutputStream;

/**
 * Servlet implementation class NewComplainServlet
 */
@MultipartConfig
@WebServlet("/NewComplainServlet")
public class NewComplainServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		System.out.println("NewComplainServlet called");
		String compId = "-1";
		int unitCode = -1;
		String unitDesc = ""; 
		String sectionCode = "-1";
		String sectionDesc =  ""; 
		String fileName ="";
		String fileExtension="";
		String filePath = "";

	
		
		try {
			
			
			unitCode = Integer.parseInt(request.getParameter("DIVISION"));
			unitDesc = request.getParameter("DIVISION_DESC");
			
			/*String[] divisionArray = division.split("#");
			if(divisionArray.length > 1) {
				unitCode = Integer.parseInt(divisionArray[0].trim());
				unitDesc = divisionArray[1].trim();
				System.out.println("unitCode " + unitCode);
				System.out.println("unitDesc " + unitDesc);
				
			}*/
				
			sectionCode = request.getParameter("SECTION");
			sectionDesc = request.getParameter("SECTION_DESC");
			/*String[] sectionArray = section.split("#");
			if(sectionArray.length > 1) {
				sectionCode = sectionArray[0].trim();
				sectionDesc = sectionArray[1].trim();
				System.out.println("sectionCode " + sectionCode);
				System.out.println("sectionDesc " + sectionDesc);
			}*/
			
			
			String userId = request.getParameter("USERID").trim();
			System.out.println("USERID : "+userId);
			if(userId.equals("0")) {
				userId = request.getParameter("txtOtherUserId").trim();
				System.out.println("Other User Id "+ userId);
			}
			
			String userName = request.getParameter("txtUserName").trim();
			System.out.println("User Name : "+userName);
			
			String userMobile = request.getParameter("txtUserMobile").trim();
			System.out.println("User Mobile : "+userMobile);
			
			String userEmail = request.getParameter("txtUserEmail").trim();
			System.out.println("userEmail : "+userEmail);
			
			String remarks = request.getParameter("REMARKS").trim();
			System.out.println("Remarks : "+remarks);
			
			Part p =  request.getPart("myFile");		
			if(p != null)
			{
				fileName = p.getSubmittedFileName();
				if( fileName.length() > 0) {	
			
					try {
						
						String[] fileNameArray = fileName.split("[.]");
						System.out.println("Length" + fileNameArray.length);						
						if(fileNameArray.length > 0) {
							fileExtension = fileNameArray[fileNameArray.length -1].trim();
							System.out.println("fileExtension " + fileExtension);
						}
						
						System.out.println("Original FileName" +fileName);
						fileName = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyyMMddHHmmssSSS"));
						fileName = fileName+"."+fileExtension;
						System.out.println("New File Name" +fileName);
						
						
						  filePath = request.getServletContext().getRealPath("/")+AppConfig.getUploadImageDirectory()+File.separator+ fileName;
						//filePath = AppConfig.getFilePath();
						  if(filePath.length() > 0)
						  {
								/* filePath = filePath +File.separator+ fileName; */
							  System.out.println("filePath : "+filePath);
							  		InputStream iStream = p.getInputStream(); byte []filedata = new
									  byte[iStream.available()]; iStream.read(filedata);
									  
									  FileOutputStream fStream = new FileOutputStream(filePath);
									  fStream.write(filedata); fStream.close();
									  System.out.println("File copied successfully");
						  }
						  else {
							  fileName = "";
							  System.out.println("File copied failed");
						  }
						  
					 
						  
					} catch (Exception e) {
						
						fileName = "";
						System.out.println("Excepetion occured in NewComplainServlet");
						e.printStackTrace(); 
						throw new ServletException(e); 
					}
					
				}

			}
			
			
			  if(unitCode != -1 && !(sectionCode.equals("-1"))) {
			  
				  try {

					  ComplainDAO compDAO = new ComplainDAO(); 
					  int newComplainId = -1;
						
						  newComplainId = compDAO.registerNewComplain(unitCode, unitDesc, sectionCode,
						  sectionDesc, userId,
						  userName,userMobile,userEmail,remarks,fileName,filePath);
						 

					  if(newComplainId>0) {
						  
						  MovementDAO movementDAO = new MovementDAO(); int
						  movementId = movementDAO.insertFirstMovement(newComplainId, userId,"ECOR01ACCT004", remarks); 
						  System.out.println("Movement Id is = " + movementId); 
					}

					  compId =Integer.toString(newComplainId);
						/*
						 * response.setContentType("text/plain"); response.getWriter().write(compId);
						 */
				  } catch (Exception e) {
					  
					  if(fileName.length() > 0 && filePath.length() > 0) {
						  File file = new File(filePath) ;
							// check if the file  present or not
							if( file.exists()) {
								file.delete() ;
								System.out.println("File Deleted");
							}
					  }
					  
					  System.out.println("Excepetion occured in ComplainServlet");
					  e.printStackTrace(); 
					  throw new ServletException(e); 
				  }
			  
			  }						
			
		} 
		catch (Exception e) {
			
			 System.out.println("Excepetion occured in ComplainServlet");
			  e.printStackTrace(); 
			  throw new ServletException(e); 
		}
		finally {
			
			System.out.println("Finally called");
			 response.setContentType("text/plain"); 
			 response.getWriter().write(compId);
		}
		
		
	}

}
