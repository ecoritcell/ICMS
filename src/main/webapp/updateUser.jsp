<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Update User</title>
<link rel="stylesheet" href="updateUser.css">
<script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>
</head>
<body>

<div class="wrapper">
	<div style="display: flex;justify-content: space-between;">
		 <b>Update User Details</b> <span id="spanStatusUpdate"></span>
	</div>
	<div class="input-box">
		<select name="userid" id="USERIDS" class="common-input">
            <option value="-1" selected>--select user--</option>
        </select>  
        <input type="button" value="GO" style="width: 100px" onclick="goClicked()">
	</div>
 	
    <form action="#">
     <p id="paraAllField" style="margin-top: 10px;color: red;">(All fields are mandatory)</p>
      <div class="input-box-top">
        <input id="txtUserName" type="text" placeholder="Enter name" oninput="this.value = this.value.toUpperCase()" required>
        <input id="txtUserDesignation" type="text" placeholder="Enter designation" oninput="this.value = this.value.toUpperCase()" required>
      </div>
     <div class="input-box">
        <input id="txtUserId" type="text" placeholder="Enter user ID" required disabled="disabled">
        <input id="txtUserMobile" type="tel" maxlength="10" onkeypress="return onlyNumberKey(event)" placeholder="Enter mobile number" required>
      </div>
      <div class="input-box">
        <input id="txtUserEmail" type="text" placeholder="Enter user email"  oninput="this.value = this.value.toLowerCase()" required>
      </div>
<!--
      <p id="paraPassword">(Password must be of length 3-12)</p>
      <div class="input-box-top">
        <input id="txtUserPassword" type="password" maxlength="12" placeholder="Enter password" required>
        <input id="txtUserConfirmPassword" type="text" maxlength="12" placeholder="Confirm password" required>
      </div>
-->
      <div class="input-box button">
        <input type="button" value="SUBMIT" onclick="updateUser()">
        <input type="button" value="CLEAR" onclick="clearForm()">
      </div>
    </form>
  </div>
</body>

<script type="text/javascript">

$(document).ready(function(){
	
	$.post("LoginUserServlet",{operation:"getAllActiveUserList"}, function(response, status) {
	     
		  $("#USERIDS option[value != -1]").remove();
      var $select = $("#USERIDS");
      $.each(response, function(index,item){
      	var text = item.userName+" : " + item.userId;
      	var value = item.userId;
          $("<option>").val(value).text(text).appendTo($select);	        	
      })		
			
	 })
	 
})

function goClicked()
{
	 var userId = $("#USERIDS").val();
	 if(userId != "-1")
	{
		 $("#spanStatusUpdate").text ("");
		 $.post("LoginUserServlet",{operation:"getUserDetails",userId:userId}, function(response, status) {
		     
		    $.each(response, function(index,item){
		    	
		    	var userId = item.userId;
		    	var userDesig = item.userDesig;
	        	var userName = item.userName;
		        var userMobile = item.userMobile;
		        var userEmail = item.userEmail;
		        				        	
		        $("#txtUserName").val(userName);
		        $("#txtUserDesignation").val(userDesig);
		        $("#txtUserId").val(userId);
		        $("#txtUserMobile").val(userMobile);
		    	$("#txtUserEmail").val(userEmail);
		    })		
				
		})
		
	}else {
		
		alert("Select user.");
	}	
}

function updateUser()
{
	var userName = $("#txtUserName").val().trim();
	var userDesig = $("#txtUserDesignation").val().trim();
	var userId = $("#txtUserId").val().trim();
	var userMobile = $("#txtUserMobile").val().trim();
	var userEmail = $("#txtUserEmail").val().trim();
/* 	var userPassword = $("#txtUserPassword").val().trim();
	var userConfirmPassword = $("#txtUserConfirmPassword").val().trim(); */
	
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
		/* else if(userPassword.length <= 0) {
			alert("Please enter password");
		}
		else if(userConfirmPassword.length <= 0) {
			alert("Please enter comfirm password");
		}
		else if(userPassword != userConfirmPassword) {
			alert("Password and confirm password is not same");
		} */
		else{
			
			 $.post("LoginUserServlet",{operation:"updateUserDetails",userName:userName, userDesig:userDesig, userId:userId, userMobile:userMobile, userEmail:userEmail}, function(response, status) {
			     
				 var $statusPara = $("#spanStatusUpdate");
				 var intresponse = parseInt(response);  
				 if(intresponse == -1){						 
				        alert("Mobile number already exist.");
				 }
				 else if(intresponse == -2){						 
				        alert("Email-Id already exist.");
				 }
				 else if(intresponse > 0){
					 
					 $statusPara.text ("User details updated successfully....");
				     $statusPara.css("color", "green");
				     clearForm();
				     var newtext = userName+" : " + userId;
				     var toBeUpdateOption = "#USERIDS option[value = \""+userId+"\"]";
				     console.log(toBeUpdateOption);
				     $(toBeUpdateOption).text(newtext);
				 }
				 else{
					 
					 $statusPara.text ("Error occured. Please try again later....");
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
	 $("#USERIDS").val("-1").attr("selected","selected");
	 $("#txtUserName").val("");
	 $("#txtUserDesignation").val("");
	 $("#txtUserId").val("");
	 $("#txtUserMobile").val("");
	 $("#txtUserEmail").val("");
/* 	 $("#txtUserPassword").val("");
	 $("#txtUserConfirmPassword").val("");
 */	 
 }
	  

</script>


</html>