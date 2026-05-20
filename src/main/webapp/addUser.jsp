<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title> Add User </title>
	<link rel="stylesheet" href="addUser.css">
	 <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>
	 <!-- <script type="text/javascript" src="./js/jquery.min.js"></script>   -->
</head>
<body>
<div class="wrapper">
	<div style="display: flex;justify-content: space-between;">
		 <b>Add User</b> <span id="spanStatusUpdate"></span>
	</div>
 	<p id="paraAllField" style="margin-top: 10px;color: red;">(All fields are mandatory)</p>
    <form action="#">
      <div class="input-box-top">
        <input id="txtUserName" type="text" placeholder="Enter name" oninput="this.value = this.value.toUpperCase()" required >
        <input id="txtUserDesignation" type="text" placeholder="Enter designation" oninput="this.value = this.value.toUpperCase()" required>
      </div>
     <div class="input-box">
        <input id="txtUserId" type="text" placeholder="Enter user ID" oninput="this.value = this.value.toUpperCase()" required>
        <input id="txtUserMobile" type="tel" maxlength="10" onkeypress="return onlyNumberKey(event)" placeholder="Enter mobile number" required>
      </div>
      <div class="input-box">
        <input id="txtUserEmail" type="text" placeholder="Enter user email"  oninput="this.value = this.value.toLowerCase()" required>
      </div>
      <p id="paraPassword">(Password must be of length 3-12)</p>
      <div class="input-box-top">
        <input id="txtUserPassword" type="password" maxlength="12" placeholder="Enter password" required>
        <input id="txtUserConfirmPassword" type="text" maxlength="12" placeholder="Confirm password" required>
      </div>
      <div class="input-box button">
        <input type="button" value="SUBMIT" onclick="addNewUser()">
        <input type="button" value="CLEAR" onclick="clearForm()">
      </div>
    </form>
  </div>
</body>

<script type="text/javascript">

function addNewUser()
{
	var userName = $("#txtUserName").val().trim();
	var userDesig = $("#txtUserDesignation").val().trim();
	var userId = $("#txtUserId").val().trim();
	var userMobile = $("#txtUserMobile").val().trim();
	var userEmail = $("#txtUserEmail").val().trim();
	var userPassword = $("#txtUserPassword").val().trim();
	var userConfirmPassword = $("#txtUserConfirmPassword").val().trim();
	
	  if (userName.length <= 0) {
			   alert("Ener Your Name"); 				  
		} 
	  else if(userDesig.length <= 0) {
			alert("Enter Designation");
		}
		else if(userId.length <= 0) {
			alert("Enter user Id");
		}
		else if(userMobile.length <= 0) {
			alert("Please mobile number");
		}
		else if(userMobile.length != 10) {
			alert("Please enter valid mobile number");
		}
		else if(userEmail.length <= 0) {
			alert("Please enter email address");
		}
		else if(!ValidateEmail())
		{
			alert("Enter valid email address!");
			$("#txtUserEmail").focus();
		}
		else if(userPassword.length <= 0) {
			alert("Please enter password");
		}
		else if(userConfirmPassword.length <= 0) {
			alert("Please enter comfirm password");
		}
		else if(userPassword != userConfirmPassword) {
			alert("Password and confirm password is not same");
		}
		else{
			
			 $.post("LoginUserServlet",{operation:"addNewuser",userName:userName, userDesig:userDesig, userId:userId, userMobile:userMobile, userEmail:userEmail, userPassword:userPassword}, function(response, status) {
			     
				 var $statusPara = $("#spanStatusUpdate");
				 var intresponse = parseInt(response);  
				 if(intresponse == -1){						 
				        alert("User id already exist.");
				 }
				 else if(intresponse == -2){						 
				        alert("Mobile number already exist.");
				 }
				 else if(intresponse == -3){						 
				        alert("Email-Id already exist.");
				 }
				 else if(intresponse > 0){
					 
					 $statusPara.text ("User added successfully....");
				     $statusPara.css("color", "green");
				     clearForm();
				 }
				 else{
					 
					 $statusPara.text ("  Error occured. Please try again later....");
					 $statusPara.css("color", "red");

				 }
				
			  }) 				    
		}
}

function onlyNumberKey(evt) {
    
    // Only ASCII character in that range allowed
    var ASCIICode = (evt.which) ? evt.which : evt.keyCode
    if (ASCIICode >= 48 && ASCIICode <= 57)
        return true;
    return false;
}

function ValidateEmail()
{
	var userEmail = $("#txtUserEmail").val().trim();	
	var mailformat = /^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/;
	if(userEmail.match(mailformat))
		return true;
	else
		return false;
}

function clearForm()
{
	 
	 $("#txtUserName").val("");
	 $("#txtUserDesignation").val("");
	 $("#txtUserId").val("");
	 $("#txtUserMobile").val("");
	 $("#txtUserEmail").val("");
	 $("#txtUserPassword").val("");
	 $("#txtUserConfirmPassword").val("");
	 
 }
	  

</script>

</html>