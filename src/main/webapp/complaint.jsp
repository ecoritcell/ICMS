<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
     <meta name="viewport" content="width=device-width, initial-scale=1">
     <link rel="stylesheet" href="./css/complaint.css">
    <title>complaint</title>
    <!-- <script type="text/javascript" src="./js/jquery.min.js"></script> -->
    <script type="text/javascript" src="https://ajax.googleapis.com/ajax/libs/jquery/3.4.0/jquery.min.js"></script> 
    
</head>
<body style="">
   
   <div id="wrapper-div" >
       
       <div class="row-div">
           
            <p class="header-lable"> REGISTER YOUR COMPLAINT</p>   
            <p id="status" class = "status-lable"> </p>   
            <p class="field-lable"> DIVISION</p>   
            <select name="DIVISION" id="DIVISION">
                <option value="-1" selected>--select--</option>
             </select>                            
             <p class="field-lable"> SECTION</p>    
            <select name="section" id="SECTION" >
                  <option value="-1" selected>--select--</option>
            </select>      
             <p class="field-lable"> USER ID</p>      
            <select name="userid" id="USERID" >
                  <option value="-1" selected>--select--</option>
            </select>     
            <p class="field-lable"> REMARKS</p>      
            <textarea name="remarks" id="REMARKS">
                     Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.
            </textarea>
            <input id="btnSubmit" class = "buttonDesign" type="submit" value="SUBMIT">
            <input id="btnClear" class = "buttonDesign" type="button" value="CLEAR">
      </div>       
   </div>




<script type="text/javascript">
$(document).ready(function(){

	//alert("jquery called");
	$.post("DivisionServlet",function(response, status) {
	        
			$("#DIVISION option[value != -1]").remove();
	        var $select = $("#DIVISION");
	        $.each(response, function(index,item){
	            $("<option>").val(item.unitCode).text(item.unitDesc).appendTo($select);	        	
	        })
	    })
	
	
	 $.post("SectionServlet", function(response, status) {
						
					$("#SECTION option[value != -1]").remove();
			        var $select = $("#SECTION");
			        $.each(response, function(index,item){
			            $("<option>").val(item.sectionCode).text(item.sectionDesc).appendTo($select);	        	
			        })
	 })
	
	 $("#DIVISION").change(function(){
		 
		 $("#SECTION").val("-1").attr("selected","selected");
		 $("#USERID").val("-1").attr("selected","selected"); 
		 $("#USERID option[value != -1]").remove();
	}) 
	    
	
	 $("#SECTION").change(function(){
		 
			  var divCode = $("#DIVISION").val();
			  divCode = parseInt(divCode);
			  var secCode = $(this).val();
			  console.log("var divCode" + divCode);
			  console.log("var secCode" + secCode);
			  if (divCode == -1 || secCode ==  "-1") {
				  $("#USERID").val("-1").attr("selected","selected"); 
				  $("#USERID option[value != -1]").remove();
			} else {

				$("#USERID option[value != -1]").remove();
				 $.post("UserServlet",{divisionCode:divCode,sectionCode:secCode}, function(response, status) {
			        var $select = $("#USERID");
			        $.each(response, function(index,item){
			            $("<option>").val(item.userId).text(item.userId).appendTo($select);	        	
			        })
			    }) 
			}
	}) 
	
	
	
	$("#btnSubmit").click(function(){
		
		var unitCode = $("#DIVISION").val();
		var unitDesc = $("#DIVISION :selected").text();
		var secCode = $("#SECTION").val();
		var secDesc = $("#SECTION :selected").text();
		var userId = $("#USERID").val();
		var remarks = $("#REMARKS").val().trim();
		
		  if (unitCode == "-1") {
				   alert("Select Divsion"); 				  
			} 
		  else if(secCode == "-1") {
				alert("Select Section");
			}
			else if(userId == "-1") {
				alert("Select User");
			}
			else if(remarks.length == 0) {
				alert("Please enter remarks");
			}
			else{
				
				 $.post("ComplainServlet",{operation:"insert",unitCode:unitCode, unitDesc:unitDesc, secCode:secCode, secDesc:secDesc, userId:userId, remarks:remarks}, function(response, status) {
				     
					 var $statusPara = $("#status");
					 if(response != "-1"){						 
					        $statusPara.text ("Your complaint is registered with Complaint Id : " + response);
					        $statusPara.css("color", "green");
					 }
					 else {
						 $statusPara.text ("Error occured. Please try again later....");
						 $statusPara.css("color", "red");
					 }
				        
					  clearForm();
				    }) 				    
			}
	})
	
	
	$("#btnClear").click(function(){
		
		clearForm();
	})
	
	function clearForm()
	{
		 $("#DIVISION").val("-1").attr("selected","selected");
		 $("#SECTION").val("-1").attr("selected","selected");
		 $("#USERID").val("-1").attr("selected","selected");
		 $("#USERID option[value != -1]").remove();
		 $("#REMARKS").val("");		
	}
	
});
</script>

    
</body>

</html>