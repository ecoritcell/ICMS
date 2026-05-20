

import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpServletRequest;

public class Session {

private static HttpSession session=null;
	
	public static boolean checkSessionForRequest(HttpServletRequest request)
	{
		try
		{			
			 session = request.getSession(false); 
			  if (session != null)
				  return true;
			  else
				  return false;
		}
		catch (Exception e) 
		{
			System.out.println("Other exception happened");
			e.printStackTrace();
		}
		return false;
	}
	
	public static String getUserIdFromSession(HttpServletRequest request)
	{
		String userId = "";
		try
		{			
			 session = request.getSession(false); 
			  if (session != null)
				  userId = (String)session.getAttribute("userId");
		}
		catch (Exception e) 
		{
			System.out.println("Other exception happened");
			e.printStackTrace();
		}
		return userId;
	}
	
}
