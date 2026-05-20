<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Activate/Deactivate User</title>
<link rel="stylesheet" href="updateUser.css">
<script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>
</head>
<body>

<div class="wrapper">
	<div style="display: flex;justify-content: space-between;">
		 <b>Activate/Deactivate User</b> <span id="spanStatusUpdate"></span>
	</div>
	<div class="input-box">
		<select name="userid" id="USERIDS" class="common-input" onchange="userIdChanged(this)">
            <option value="-1" selected>--select user--</option>
        </select>  
        <input type="button" value="GO" style="width: 100px" onclick="goClicked()">
	</div>
 	
    <form action="#">
      <div class="input-box-top">
        <input id="txtUserName" type="text" placeholder="Enter name" oninput="this.value = this.value.toUpperCase()" required disabled="disabled">
        <input id="txtUserDesignation" type="text" placeholder="Enter designation" oninput="this.value = this.value.toUpperCase()" required disabled="disabled">
      </div>
     <div class="input-box">
        <input id="txtUserId" type="text" placeholder="Enter user ID" required disabled="disabled">
        <input id="txtUserMobile" type="tel" maxlength="10" onkeypress="return onlyNumberKey(event)" placeholder="Enter mobile number" required disabled="disabled">
      </div>
      <div class="input-box">
        <input id="txtUserEmail" type="text" placeholder="Enter user email"  oninput="this.value = this.value.toLowerCase()" required disabled="disabled">
        <input id="txtIsUserActive" type="text" placeholder=""  hidden="true">
      </div>
<!--
      <p id="paraPassword">(Password must be of length 3-12)</p>
      <div class="input-box-top">
        <input id="txtUserPassword" type="password" maxlength="12" placeholder="Enter password" required>
        <input id="txtUserConfirmPassword" type="text" maxlength="12" placeholder="Confirm password" required>
      </div>
-->
      <div class="input-box button">
        <input id="btnActivateDeactivate" type="button" value="SUBMIT" onclick="activateDeactivateUser()">
       <!--  <input type="button" value="CLEAR" onclick="clearForm()"> -->
      </div>
    </form>
  </div>
</body>

<script type="text/javascript">

$(document).ready(function(){
	
	var userId = '<%=session.getAttribute("userId")%>';
	if(userId.length> 0){
		$.post("LoginUserServlet",{operation:"getAllActiveDeactiveUserExceptCurrentUser",userId:userId}, function(response, status) {
		     
			$("#USERIDS option[value != -1]").remove();
		      var $select = $("#USERIDS");
		      $.each(response, function(index,item){
		      	var text = item.userName+" : " + item.userId;
		      	var value = item.userId;
		          $("<option>").val(value).text(text).appendTo($select);	        	
		      })		
					
			 })
	}
	
	 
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
		        var userActiveOrDeactive = item.isUserActive;
		        var isUserActive = parseInt(userActiveOrDeactive);
		        				        	
		        $("#txtUserName").val(userName);
		        $("#txtUserDesignation").val(userDesig);
		        $("#txtUserId").val(userId);
		        $("#txtUserMobile").val(userMobile);
		    	$("#txtUserEmail").val(userEmail);
		    	$("#txtIsUserActive").val(userActiveOrDeactive);
		    	
		    	if(isUserActive == 1)
		    		$("#btnActivateDeactivate").val("Deactivate");
		    	else
		    		$("#btnActivateDeactivate").val("Activate");
		    })		
				
		})
		
	}else {
		
		alert("Select user.");
	}	
}

function activateDeactivateUser()
{
	 var userId = $("#USERIDS").val();
	 if(userId != "-1")
	{
		 var status = $("#txtIsUserActive").val();
		 if(status == "1")
			 status = "0";
		 else
			 status = "1";
			 
		 $.post("LoginUserServlet",{operation:"changeUserStatus",userId:userId,status:status}, function(response, status) {
		     
			 var $statusPara = $("#spanStatusUpdate");
			 var intresponse = parseInt(response);  
			 if(intresponse > 0){
				 
				 $statusPara.text ("User details updated successfully....");
			     $statusPara.css("color", "green");
			     clearForm();
			 }
			 else{
				 
				 $statusPara.text ("Error occured. Please try again later....");
				 $statusPara.css("color", "red");

			 }
			
		  }) 	
	}
	 else{
		 alert("Select user.");
	 }
	
}

/* function onlyNumberKey(evt) {
    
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
}*/

function userIdChanged(ele)
{
	var userId =  $(ele).val();
	if(userId == "-1")
	{
		clearForm();
	}
}

function clearForm()
{
	 $("#USERIDS").val("-1").attr("selected","selected"); 
	 $("#txtUserName").val("");
	 $("#txtUserDesignation").val("");
	 $("#txtUserId").val("");
	 $("#txtUserMobile").val("");
	 $("#txtUserEmail").val("");
	 $("#btnActivateDeactivate").val("SUBMIT");
 }
	  

</script>


</html>