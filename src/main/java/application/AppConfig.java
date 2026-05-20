package application;
import java.io.File;

public class AppConfig {
	
//private static String filePath="E:\\ICMS\\UploadedDocuments";
	
	private static String filePath = "/UploadedImages";
	private static String fileDirectory = "UploadedImages";
	public static String getUploadImageDirectory() {
		return fileDirectory;
	}
	
	public static String getFilePath()
	{
		try {
			
			File directory = new File(filePath);
			if (!directory.exists()) {
				if(directory.mkdirs()) {
					
					System.out.println("Directory Created Successfully");
				}
				else {
					filePath = "";
					System.out.println("Error occured while creating directory");
				}
				
		    }
			
		} catch (Exception e) {
			filePath = "";
			e.printStackTrace();
		}
		
		return filePath;
	}

}
