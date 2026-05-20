

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.ServletOutputStream;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


import com.itextpdf.text.Chunk;
import com.itextpdf.text.Document;
import com.itextpdf.text.Element;
import com.itextpdf.text.Font;
import com.itextpdf.text.Font.FontFamily;
import com.itextpdf.text.Paragraph;
import com.itextpdf.text.pdf.PdfWriter;
import com.itextpdf.text.pdf.draw.LineSeparator;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
/**
 * Servlet implementation class GeneratePdfServlet
 */
@WebServlet("/GeneratePdfServlet")
public class GeneratePdfServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
     
	
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		System.out.println("dateWiseReport called");
		String operation = req.getParameter("operation");
		System.out.println("operation " + operation);
		
		String fromDate = req.getParameter("fromDate");
		System.out.println("fromDate++++++++++++++++ " + fromDate);
		String toDate = req.getParameter("toDate");
		System.out.println("toDate " + toDate);
		String unitCode = req.getParameter("unitCode");
		System.out.println("unitCode " + unitCode);
		int divCode = Integer.parseInt(unitCode);
		String unitDesc = req.getParameter("unitDesc");
		System.out.println("unitCode " + unitDesc);
		

		if(fromDate.length() > 0 && toDate.length() >0)
		{
			try {
				
				ComplainDAO compDAO = new ComplainDAO();
				List<ReportDO> reportList = compDAO.getDateWiseReport(fromDate,toDate,divCode);			  
				
				 String pdfName = "Report.pdf";
				 ServletOutputStream os = resp.getOutputStream();
				  //set the response content type to PDF
				 resp.setContentType("application/pdf");
//				 resp.setHeader("Content-Disposition","inline;filename=" + pdfName);
//				 resp.setHeader("Accept-Ranges", "bytes");

				 resp.setHeader("Content-Disposition","attachment; filename=\"" + pdfName + "\"");
				 Document document = new Document();
				 PdfWriter.getInstance(document, os); 
				
//				String FILE = "c:/temp/FirstnewPdf.pdf";
//	            Document document = new Document();
//	            PdfWriter.getInstance(document, new FileOutputStream(FILE));
	            
	            document.open();
	            
	            Font normal = new Font(FontFamily.HELVETICA, 10);
	            Font boldItatlic = new Font(FontFamily.HELVETICA, 12, Font.BOLDITALIC);
	            Font bold = new Font(FontFamily.HELVETICA, 10, Font.BOLD);
	            Paragraph title = new Paragraph(); 
	            title.setAlignment(Element.ALIGN_CENTER);
	            title.setFont(boldItatlic);
	            if(divCode > 0)
	            	title.add("COMPLAINT DETAILS (From: "+fromDate+" To: "+toDate+")" +" For Unit: "+ unitDesc);
	            else 
	            	title.add("COMPLAINT DETAILS (From: "+fromDate+" To: "+toDate+")");
	            document.add( title);
	            
	            //ADD A LINE SEPARATOR
	            LineSeparator ls = new LineSeparator();
	            document.add(new Chunk(ls));
	            
	            //TWO LINE SPACE
	            document.add(Chunk.NEWLINE);
//	            document.add(Chunk.NEWLINE);
	            
	            
	            PdfPTable pdfPTable = new PdfPTable(4);
	            pdfPTable.setWidthPercentage(100f);
	            
	            
	            //Create cells
	            
	            PdfPCell pdfPCell1 = new PdfPCell(new Paragraph("NO. OF COMPLAINTS RECEIVED", bold));
	            pdfPCell1.setHorizontalAlignment(Element.ALIGN_CENTER);            
	            PdfPCell pdfPCell2 = new PdfPCell(new Paragraph("NO. OF COMPLAINTS PENDING",bold));
	            pdfPCell2.setHorizontalAlignment(Element.ALIGN_CENTER);
	            PdfPCell pdfPCell3 = new PdfPCell(new Paragraph("NO. OF COMPLAINTS IN PROGRESS",bold));
	            pdfPCell3.setHorizontalAlignment(Element.ALIGN_CENTER);
	            PdfPCell pdfPCell4 = new PdfPCell(new Paragraph("NO. OF COMPLAINTS RESOLVED",bold));
	            pdfPCell4.setHorizontalAlignment(Element.ALIGN_CENTER);
	     
	            //Add cells to table
	            
	            pdfPTable.addCell(pdfPCell1);
	            pdfPTable.addCell(pdfPCell2);
	            pdfPTable.addCell(pdfPCell3);
	            pdfPTable.addCell(pdfPCell4);
	     
	            for (ReportDO report : reportList) {

		            PdfPCell pdfPCel21 = new PdfPCell(new Paragraph(Integer.toString(report.totalComplainReceived), normal));
		            pdfPCel21.setHorizontalAlignment(Element.ALIGN_CENTER);            
		            PdfPCell pdfPCel22 = new PdfPCell(new Paragraph(Integer.toString(report.totalComplainPending), normal));
		            pdfPCel22.setHorizontalAlignment(Element.ALIGN_CENTER);
		            PdfPCell pdfPCel23 = new PdfPCell(new Paragraph(Integer.toString(report.totalComplainInProgress), normal));
		            pdfPCel23.setHorizontalAlignment(Element.ALIGN_CENTER);
		            PdfPCell pdfPCell24 = new PdfPCell(new Paragraph(Integer.toString(report.totalComplainResolved), normal));
		            pdfPCell24.setHorizontalAlignment(Element.ALIGN_CENTER);
		            pdfPTable.addCell(pdfPCel21);
		            pdfPTable.addCell(pdfPCel22);
		            pdfPTable.addCell(pdfPCel23);
		            pdfPTable.addCell(pdfPCell24);
				}
	            
	            //Add content to the document using Table objects.
	            document.add(pdfPTable);
	            
	            document.close();
				
			} catch (Exception e) {
				
				System.out.println("Excepetion occured in ComplainServlet");
				e.printStackTrace();
				throw new ServletException(e);
			}
		}
				
	}
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		

	}
}
