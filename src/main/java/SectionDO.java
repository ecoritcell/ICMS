

public class SectionDO {

	int sectionId;
	String sectionCode;
	String sectionShortDesc;
	String sectionDesc;
	int priorityNo=0; 
	
	public SectionDO() {
		// TODO Auto-generated constructor stub
		super();
	}
	
	public SectionDO(int secId,String secCode, String secShortDesc, String secDesc) {
		// TODO Auto-generated constructor stub
		super();
		this.sectionId = secId;
		this.sectionCode = secCode;
		this.sectionShortDesc = secShortDesc;
		this.sectionDesc = secDesc;
	}
	
	public SectionDO(int secId,String secCode, String secShortDesc, String secDesc, int priority) {
		// TODO Auto-generated constructor stub
		super();
		this.sectionId = secId;
		this.sectionCode = secCode;
		this.sectionShortDesc = secShortDesc;
		this.sectionDesc = secDesc;
		this.priorityNo = priority;
	}
}
