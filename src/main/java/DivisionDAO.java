
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DivisionDAO {

     
    public List<DivisionDO> getDivsionlist() throws SQLException {
        List<DivisionDO> listDivsion = new ArrayList<>();
         
        System.out.println("DivisionDAO called");
		Connection con = DBConnect.getConnection();
		if(con != null)
		{
			System.out.println("Database connection successful");
			CallableStatement cstmt = null;
			ResultSet rs = null;
			try {
				
				cstmt = con.prepareCall("{call getAllDivision()}");
				rs = cstmt.executeQuery();
				if(rs != null)
				{
					while (rs.next()) {
						int uId = rs.getInt("UNIT_ID");
						int uCode = rs.getInt("UNIT_CODE");
		                String uDesc = rs.getString("UNIT_DESC");
		                DivisionDO divison = new DivisionDO(uId,uCode,uDesc) ;
		                listDivsion.add(divison);
		                System.out.println("Division ID: "+rs.getInt(1) );
				        System.out.println("Division Name: "+rs.getString(2));
				        System.out.println();
					}
					
				}
				
			}catch (SQLException e){
				
				System.out.println("Error in preparedstatement");
				e.printStackTrace();
			}
			finally {
				
				try { if (rs != null) rs.close(); } catch (Exception e) {};
			    try { if (cstmt != null) cstmt.close(); } catch (Exception e) {};				
			}
		}
		else {
			System.out.println("error in database connection");
		}		  
         
        return listDivsion;
    }
}
