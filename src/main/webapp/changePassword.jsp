<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title> Add User </title>
	<link rel="stylesheet" href="changePassword.css">
	 <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>
	 <!-- <script type="text/javascript" src="./js/jquery.min.js"></script>   -->
</head>
<body>
<div class="wrapper">
	<div style="display: flex;justify-content: space-between;">
		 <b>Change Password</b> <span id="spanStatusUpdate"></span>
	</div>
    <form action="#">
      <p id="paraPassword" style="margin-top: 15px;">(Password must be of length 3-12)</p>
      <div class="input-box-top">
        <input id="txtOldPassword" type="password" maxlength="12" placeholder="Enter old password" required>
        <input id="txtNewPassword" type="password" maxlength="12" placeholder="Enter new password" required>
        <input id="txtConfirmPassword" type="password" maxlength="12" placeholder="Enter confirm password" required>
      </div>
      <div class="input-box button">
        <input type="button" value="SUBMIT" onclick="changePassword()">
        <input type="button" value="CLEAR" onclick="clearForm()">
      </div>
    </form>
  </div>
</body>

<script type="text/javascript">

function changePassword()
{
	var userId = '<%=session.getAttribute("userId")%>';
	if(userId.length > 0){
		
		var oldPassword = $("#txtOldPassword").val().trim();
		var newPassword = $("#txtNewPassword").val().trim();
		var confirmPassword = $("#txtConfirmPassword").val().trim();
		
		  	if(oldPassword.length <= 0) {
				alert("Please enter old password");
			}
		  	else if(oldPassword.length < 3) {
				alert("Password must be of length 3-12 ");
			}
			else if(newPassword.length <= 0) {
				alert("Please enter new password");
			}
			else if(newPassword.length < 3) {
				alert("New password must be of length 3-12");
			}
			else if(confirmPassword.length <= 0) {
				alert("Please enter comfirm password");
			}
			else if(confirmPassword.length < 3) {
				alert("Confirm password must be of length 3-12");
			}
			else if(newPassword != confirmPassword) {
				alert("New password and confirm password is not same");
			}
			else if(oldPassword == newPassword) {
				alert("Old password and new password can't be same.");
			}
			else{
				
				 $.post("LoginUserServlet",{operation:"changePassword",oldPassword:oldPassword, newPassword:newPassword, userId:userId}, function(response, status) {
				     
					 var $statusPara = $("#spanStatusUpdate");
					 var intresponse = parseInt(response);  
					 if(intresponse == 0){		
						 
					        alert("Old password does not match.");
					 }
					 else if(intresponse == 1){				
						 
						 $statusPara.text ("Password changed successfully....");
					     $statusPara.css("color", "green");
					     clearForm();
					 }
					 else if(intresponse > 1){			
						 
						 $statusPara.text ("  Error occured. Please try again later....");
						 $statusPara.css("color", "red");
					 }
					 else{
						 
						 $statusPara.text ("  Error occured. Please try again later....");
						 $statusPara.css("color", "red");

					 }
					
				  }) 				    
			}
	}
	
}

function clearForm()
{	 
	 $("#txtOldPassword").val("");
	 $("#txtNewPassword").val("");
	 $("#txtConfirmPassword").val("");
	 
 }
	  

</script>

</html>