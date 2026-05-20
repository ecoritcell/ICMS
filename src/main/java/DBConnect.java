
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
public class DBConnect {

	private static Connection con=null;
	
	public static Connection getConnection()
	{
		try
		{
			if(con==null)
			{
				String url = "jdbc:mysql://localhost:3306/ipascms";
				//String url = "jdbc:mysql://localhost:3306/MySQL80?useSSL=false&serverTimezone=UTC";
			    String username = "root";
			    String password = "itc@123";
			    Class.forName("com.mysql.cj.jdbc.Driver");
			    con = DriverManager.getConnection(url, username, password);
			    //con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ipascms?" +
                 //       "user=root&password=itc@123");
			    System.out.println("DB connection opened");
			}
		}
		catch (SQLException e) 
		{
			System.out.println("DB connection error");
			e.printStackTrace();
		}
		catch (Exception e) 
		{
			System.out.println("Other exception happened");
			e.printStackTrace();
		}
		return con;
	}

}
