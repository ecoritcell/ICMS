

public class UserDO {
	
	int id;
	int divisionCode;
	String sectionCode;
	String userId;
	
	public UserDO() {
		// TODO Auto-generated constructor stub
		super();
	}
	
	public UserDO(int id,int divCode, String sectionCode, String userId) {
		// TODO Auto-generated constructor stub
		super();
		this.id = id;
		this.divisionCode = divCode;
		this.sectionCode = sectionCode;
		this.userId = userId;
	}

}
