package application;

import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;
import javax.mail.Session;
import javax.mail.Transport;

public class SendMail {

	public static int composeMail(String toRecipient, String userId, String userName) {
		
			 
		int mailStatus = 1;
	      // email ID of  Sender.
	      String sender = "ecoritcell@gmail.com";
	      String senderPass = "emyyqqfliwnurafb";
	 
	      // gmail smtp server
	      String host = "smtp.gmail.com";
	      String port = "465";
	      
	      Properties props = new Properties();  
	      props.setProperty("mail.transport.protocol", "smtp");     
	      props.setProperty("mail.host", host);  
	      props.put("mail.smtp.auth", "true");  
	      props.put("mail.smtp.port", port);  
	      props.put("mail.debug", "true");  
	      props.put("mail.smtp.socketFactory.port", port);  
	      props.put("mail.smtp.socketFactory.class","javax.net.ssl.SSLSocketFactory");  
	      props.put("mail.smtp.socketFactory.fallback", "false");  
	      props.put("mail.smtp.starttls.enable", "true");
	      Session session = Session.getDefaultInstance(props,  
	      new javax.mail.Authenticator() {
	         protected PasswordAuthentication getPasswordAuthentication() {  
	         return new PasswordAuthentication(sender,senderPass);  
	     }  
	     });  
	      
	 
	      try
	      {
	    	  Transport transport = session.getTransport();
	         // MimeMessage object.
	         MimeMessage message = new MimeMessage(session);
	 
	         // Set From Field: adding senders email to from field.
	         message.setFrom(new InternetAddress(sender));
	 
	         // Set To Field: adding recipient's email to from field.
	         message.addRecipient(Message.RecipientType.TO, new InternetAddress(toRecipient));
	 
	         // Set Subject: subject of the email
	         message.setSubject("Your password has been reset successfully !!");
	 
	         // set body of the email.
	        // message.setText("This is a test mail");
	         
	         
	         String htmlString ="<h3>Hi "+ userName + ",</h3> \r\n"
	        		+ "<h4>Your password has been reset successfully!!</h4> \r\n"
	        		+ "<h4>New user details is tabulated below.</h4> \r\n"
	        		+ " <table style=\"border: 1px solid black; border-collapse: collapse;font: 18px;\">\r\n"
	         		+ "     \r\n"
	         		+ "      <tr>\r\n"
	         		+ "          <td style=\"border: 1px solid black; border-collapse: collapse\">User Id</td>\r\n"
	         		+ "          <td style=\"border: 1px solid black; border-collapse: collapse;font-style: italic\">&nbsp;"+userId +"&nbsp;</td>\r\n"
	         		+ "      </tr>\r\n"
	         		+ "      <tr >\r\n"
	         		+ "          <td style=\"border: 1px solid black; border-collapse: collapse\">New Password &nbsp; </td>\r\n"
	         		+ "          <td style=\"border: 1px solid black; border-collapse: collapse;font-style: italic\">&nbsp;123456&nbsp;</td>\r\n"
	         		+ "      </tr>\r\n"
	         		+ "  </table> <br/><br/><br/>"
	         		+ "<span style=\"font-weight: bold\">Thanks,</span><br/>"
	         		+ "<span style=\"font-weight: bold\">ECoR/IT Centre/HQ</span><br/>"
	         		+ "<span style=\"font-weight: bold\">Bhubaneswar</span>";
	         
	         
	         
	         
	         message.setContent(htmlString , "text/html");
	         // Send email.
	         transport.connect(); 
	         Transport.send(message);
	         transport.close();
	         System.out.println("Mail successfully sent");
	      }
	      catch (MessagingException mex)
	      {	    	  
	    	  mailStatus = 0;
	         mex.printStackTrace();
	      }
	      
	      return mailStatus;
	   }
		
	 
	}

