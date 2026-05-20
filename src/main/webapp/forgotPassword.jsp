<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<!-- <script type="text/javascript" src='../Jquery/jquery-3.7.1.min.js'></script> -->
 <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>  
<link rel="stylesheet" href="forgotPassword.css">
<link rel="stylesheet" href="./css/loader.css">
<title>Forgot Password</title>
</head>
<body>

<div id="wrapperDiv">    
    <div id="loginDiv">
       <div id="childDiv">
       <form action="" id="forgotPasswordForm" style="">	
       			<p id="loginPara">Forgot Password</p>
       			<div class="elementDiv" >
       			<p class="lablePara"> User Id:</p>
	        	<input style="" id="userIdTxt" type="text" placeholder="Enter User Id" class="textf" />
       			</div>
       			
	       		<div class="elementDiv">
	       		<p class="lablePara">Registered Email-Id:</p>
	           <input style="" id="emailTxt" type="text" placeholder="Enter Registered Email Id" class="textf" />
	           <button type="button" id="btnLogin" onclick="submitClicked(this)" style="cursor: pointer; ">SUBMIT</button>
	           
	           <!-- <input type="button" value="SUBMIT" id="btnLogin" class="button--loading" onclick="submitClicked(this)"> -->
	           <p id="status">    </p>
	           
	           
	       		</div>
       </form>
           
       </div>
        
    </div>
    
</div>

<script type="text/javascript">

$(document).ready(function(){
	
	/* $("#forgotPasswordForm :input").prop("disabled", true); */
})


 function submitClicked(ele)
{
	$("#status").text("");
	let userId =  document.getElementById("userIdTxt").value.trim();
	let emailId =  document.getElementById("emailTxt").value.trim();
	if(userId.length==0){
		alert("Enter User-Id !!");
	}
	else if(emailId.length==0){
		alert("Enter registered Email-Id !!");
	}
	else{
		$("#btnLogin").text('');
		$("#btnLogin").addClass("loader");
		$("#forgotPasswordForm :input").prop("disabled", true);
		$.post("LoginUserServlet",{operation:"forgotPassword", userId:userId,emailId:emailId}, function(response, status) {
			$("#forgotPasswordForm :input").prop("disabled", false);
			$("#btnLogin").text("SUBMIT");
			$("#btnLogin").removeClass("loader");
			var color = "red";			
			var repsonseText = "Unknown error occured please try later !!";
			if (response == "-1"){
				repsonseText = "Some error occured please try later !!";				
		    }else if(response == "0"){		    	
		    	repsonseText = "Either User-Id Or Email-Id is wrong !!";		    
		    }
		    else if(response == "1"){		    	
		    	repsonseText = "New password sent to your registered Email-Id successfully!!";
		    	color = "green";
		    }
		    else if(response == "2"){		    	
		    	repsonseText = "Unable to sent mail please try later !!";		    
		    }
			
			clearForm();
			$("#status").text(repsonseText);
			$("#status").css("color", color);
			
		  }) 
	}
	
} 
 
function clearForm(){
	
	$("#userIdTxt").val("");
	$("#emailTxt").val("");
	
}

</script>

</body>
</html>