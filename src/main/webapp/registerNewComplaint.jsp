<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title> Add User </title>
	<link rel="stylesheet" href="registerNewComplaint.css">
	<link rel="stylesheet" href="css/application.css">
	 <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script>
	 <!-- <script type="text/javascript" src="./js/jquery.min.js"></script>   -->
</head>
<body>
	<div id="preloader"></div>
<div class="wrapper">

	<div style="display: flex;justify-content: space-between;">
		 <b id="formHeading">Register Your Complaint</b> <span id="spanStatusUpdate"></span>
	</div>
 	<p id="paraAllField" style="margin-top: 10px;color: red;">(* fields are mandatory)</p>
 	
    <!-- <form action="NewComplainServlet" id="newComplainForm" method="post" enctype="multipart/form-data"> -->
    <form action="#" id="newComplainForm">
    
      <div class="input-box-top">  
      
	      <div class="child-wrapper">
	      	<p class="common-para"> DIVISION <sup>*</sup> </p>   
	      	<select name="DIVISION" id="DIVISION" class="common-input">
	        	<option value="-1" selected>--Select Division--</option>
	        </select>    
	      </div>
	      
	      <div class="child-wrapper">
	      	<p class="common-para"> SECTION <sup>*</sup></p>    
	        <select name="SECTION" id="SECTION" class="common-input">
	        	<option value="-1" selected>--Select Section--</option>
	        </select>      
	      </div>
      </div>

      <div class="input-box-top">  
	      <div class="child-wrapper">
	      	<p class="common-para"> USER ID <sup>*</sup></p>      
            <select name="USERID" id="USERID" class="common-input">
                  <option value="-1" selected>--Select User Id--</option>
            </select>   
	      </div>
	      
	       <div class="child-wrapper" id="otherUserId" hidden="false">
	      	<p class="common-para">ENTER USER ID <sup>*</sup></p>    
	        <input id="txtOtherUserId" name="txtOtherUserId" type="text" placeholder="Enter user id" oninput="this.value = this.value.toUpperCase()" required>    
	      </div>
	      
	      <div class="child-wrapper">
	      	<p class="common-para">USER NAME <sup>*</sup></p>    
	        <input id="txtUserName" name="txtUserName" type="text" placeholder="Enter user name" oninput="this.value = this.value.toUpperCase()" required>    
	      </div>
      </div>
      
      <div class="input-box-top">  
	      <div class="child-wrapper">
	      	<p class="common-para"> MOBILE NUMBER <sup>*</sup></p>
	      	<input id="txtUserMobile" name="txtUserMobile" type="tel" maxlength="10" onkeypress="return onlyNumberKey(event)" placeholder="Enter mobile number" required>
	      </div>
	      
	      <div class="child-wrapper">
	      	<p class="common-para">EMAIL ADDRESS<sup>*</sup></p>    
            <input id="txtUserEmail" name="txtUserEmail" type="text" placeholder="Enter user email"  oninput="this.value = this.value.toLowerCase()" required>    
	      </div>
      </div>      
      
        <div class="input-box-bottom">  
			<p class="common-para">REMARKS<sup>*</sup></p>
			<textarea name="REMARKS" id="REMARKS" class="common-input-txtarea" placeholder="Enter remarks">
            </textarea>	  
      </div>
      
      <div class="input-box-document">  
       		<div class="child-wrapper divCentreAlignment">
       		<div class="childDivCentreAlignment">
       			<p class="common-para">UPLOAD DOCUMENT</p> 
		  		<input type="file" id="myFile" name="myFile" style="margin-top: 5px;" onchange="fileValidation()" accept=".png, .jpg, .jpeg, .pdf" > <span id="fileSize" style="font-size: 16px; font-weight:700;"></span>
       		</div>
	     			
	      	</div>
	      
	      <div class="child-wrapper divCentreAlignment" >
	      <div class="childDivCentreAlignment">
	      		<p style="font-weight: bold;">NOTE:</p>
		      	<p style="color: #F0740D">1.Supported document .jpg, .png and .pdf</p>
		      	<p style="color: #F0740D">2.File Size should be less than 1MB</p>
	      </div>
	      
	      </div>
      </div>
           
      <div class="input-box-submit button">
        <input id="btnSubmit" type="button" value="SUBMIT" onclick="btnSubmitClicked()">
       <!--  <input id="btnSubmit" type="submit" value="SUBMIT"> -->
        <input id="btnClear" type="button" value="CLEAR" onclick="btnClearClicked()">
      </div>
    </form>
  </div>
</body>

<script type="text/javascript">

$(document).ready(function(){

	var loader = document.getElementById('preloader');
	loader.style.display = "none";
	
	$.post("DivisionServlet",function(response, status) {
	        
			$("#DIVISION option[value != -1]").remove();
	        var $select = $("#DIVISION");
	        $.each(response, function(index,item){
	           /*  $("<option>").val(item.unitCode +"#"+item.unitDesc).text(item.unitDesc).appendTo($select); */
	        	 $("<option>").val(item.unitCode).text(item.unitDesc).appendTo($select);
	        })
	    })
	
	
	 $.post("SectionServlet", function(response, status) {
						
					$("#SECTION option[value != -1]").remove();
			        var $select = $("#SECTION");
			        $.each(response, function(index,item){
			           // $("<option>").val(item.sectionCode+"#"+item.sectionDesc).text(item.sectionDesc).appendTo($select);
			        	 $("<option>").val(item.sectionCode).text(item.sectionDesc).appendTo($select);
			        })
	 })
		
	
});

$("#DIVISION").change(function(){
	 
	 $("#SECTION").val("-1").attr("selected","selected");
	 $("#USERID").val("-1").attr("selected","selected"); 
	 $("#USERID option[value != -1]").remove();
	 document.getElementById('otherUserId').hidden = true; 
}) 
   

$("#SECTION").change(function(){
	 
		  var divCode = $("#DIVISION").val();
		  divCode = parseInt(divCode);
		  
		  
		  var secCode = $(this).val();
		  if (divCode == -1 || secCode ==  "-1") {
			  $("#USERID").val("-1").attr("selected","selected"); 
			  $("#USERID option[value != -1]").remove();
			  document.getElementById('otherUserId').hidden = true; 
		} else {

			$("#USERID option[value != -1]").remove();
			 $.post("UserServlet",{divisionCode:divCode,sectionCode:secCode}, function(response, status) {
		        var $select = $("#USERID");
		        $.each(response, function(index,item){
		            $("<option>").val(item.userId).text(item.userId).appendTo($select);	        	
		        })
		        
		        $("<option>").val('0').text('---others---').appendTo($select);
		    }) 
		}
}) 


$("#USERID").change(function(){
	 

		  var userId = $(this).val();
		  if (userId ==  "0") {
			  document.getElementById('otherUserId').hidden = false;
			  document.getElementById('txtOtherUserId').value = "";
		} else {

			document.getElementById('otherUserId').hidden = true; 
		}
}) 


function btnSubmitClicked(){
	
	/* alert("btnSubmitClicked"); */
	var unitCode = $("#DIVISION").val();
	var unitDesc = $("#DIVISION :selected").text(); 
	var secCode = $("#SECTION").val();
	var secDesc = $("#SECTION :selected").text();
	var userId = $("#USERID").val().trim();
	var userName = $("#txtUserName").val().trim();
	var userMobile = $("#txtUserMobile").val().trim();
	var userEmail = $("#txtUserEmail").val().trim();
	var remarks = $("#REMARKS").val().trim();
	
	if(userId == "0") {	
		userId = $("#txtOtherUserId").val().trim();
	}
	
	alert("userId " + userId);
	
	var fileItem="";
	const fi = document.getElementById('myFile');	
    // Check if any file is selected.
    if (fi.files.length > 0) 
    	fileItem = fi.files.item(0);
        	
	  if (unitCode == "-1") {
			   alert("Select Divsion"); 				  
		} 
	  else if(secCode == "-1") {
			alert("Select Section");
		}
		else if(userId == "-1") {
			alert("Select User");
		}
		else if(userId == "0" || userId.length <= 0) {
			alert("Enter user id.");
		}
		else if(userName.length <= 0) {
			alert("Enter user name");
		}
		else if(userMobile.length <= 0) {
			alert("Enter mobile number");
		}
		else if(userMobile.length < 10) {
			alert("Enter valid mobile number");
		}
		else if(userEmail.length <= 0) {
			alert("Enter email address");
		}
		else if(!ValidateEmail()) {
			alert("Enter valid email address");
		}
		else if(remarks.length == 0) {
			alert("Please enter remarks");
		}
		else{
			
			
			var form = $("#newComplainForm")[0];
			//form.submit();
			var data = new FormData(form);

			// If you want to add an extra field for the FormData
	        //data.append("operation", "insert");
        	//data.append("unitCode", unitCode);
	        data.append("DIVISION_DESC", unitDesc);
	        //data.append("secCode", secCode);
	        data.append("SECTION_DESC", secDesc);
	        /*data.append("userId", userId);
	        data.append("userName", userName);
	        data.append("userMobile", userMobile);
	        data.append("userEmail", userEmail);
	        data.append("remarks", remarks); */
 			
			/* $("#btnSubmit").prop("disabled", true); */
			
			$.ajax({
	            type: "POST",
	            enctype: 'multipart/form-data',
	            url: "NewComplainServlet",
	            data: data,
	            processData: false,
	            contentType: false,
	            cache: false,
	            timeout: 600000,
	            success: function (data) {

	            	var $statusPara = $("#spanStatusUpdate");
	            	if(data !="-1")
	            	{
	            		$statusPara.text ("Your complaint is registered with Complaint Id : " + data);
				        $statusPara.css("color", "green");
	            	}
	            	else{
	            		
	            		$statusPara.text ("Error occured. Please try again later....");
						 $statusPara.css("color", "red");
	            	}

	            	clearForm();

	            },
	            error: function (e) {

	            	var $statusPara = $("#spanStatusUpdate");
	            	$statusPara.text ("Error occured. Please try again later....");
					 $statusPara.css("color", "red");
	                console.log("ERROR : ", e);
	                document.getElementById("newComplainForm").reset();
	                clearForm();

	            }
	        }); 			
			
		}
}

function btnClearClicked()
{
	clearForm();
}

function clearForm()
{
	
	 $("#DIVISION").val("-1").attr("selected","selected");
	 $("#SECTION").val("-1").attr("selected","selected");
	 $("#USERID").val("-1").attr("selected","selected");
	 $("#USERID option[value != -1]").remove();
	 /* document.getElementById('otherUserId').hidden = true; */
	 $("#otherUserId").hide();
	 $("#txtUserName").val("");	
	 $("#txtUserMobile").val("");	
	 $("#txtUserEmail").val("");	
	 $("#REMARKS").val("");		
	 $("#myFile").val("");		
	 $("#fileSize").html("");
	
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

function fileValidation(){
	
	const fi = document.getElementById('myFile');
    // Check if any file is selected.
    if (fi.files.length > 0) {
        for (var i = 0; i <= fi.files.length - 1; i++) {
 
        	const fileName = fi.files.item(i).name;        
        	var extension = fileName.split('.').pop();
        	extension = extension.toLowerCase();
        	if(extension == "jpg" || extension == "jpeg" || extension == "png" || extension == "pdf"){
        		
        		const fsize = fi.files.item(i).size;
                const file = Math.round((fsize / 1024));
                // The size of the file.
                if (file >= 1024) {
                	fi.value="";
                    alert("File is too Big, please select a file less than 1mb");
                    document.getElementById('fileSize').innerHTML = "";
                } else {
                   /*  document.getElementById('fileSize').innerHTML = '<b>'
                    + file + '</b> KB'; */
                	 document.getElementById('fileSize').innerHTML = "("+file + " KB)";
                }        		
        	}
        	else{
        		fi.value="";
        		document.getElementById('fileSize').innerHTML = "";
        		alert("File format is not supported.");
        	}
        	
            
        }
    }
}


</script>

</html>