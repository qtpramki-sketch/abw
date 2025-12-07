<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
    "http://www.w3.org/TR/html4/loose.dtd" >
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>
<c:set value="${pageContext.request.contextPath}" var="pathValue" />
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>

<%-- <link rel="stylesheet" type="text/css" href="${pathValue}/resources/css/table.css" />
 --%>
</head>
<style>

element.style {
    height: 254px;
    margin-bottom: 43px;
    width: 600px;
}
element.style {
    height: 332px;
    left: 343px;
    position: fixed;
    top: 0;
    width: 622px;
}
.leftbod{border-left: 1px solid #05394A !important;}
.backlist{text-align: right;
margin-right: 15px;}
.CSS_Table_Example tr:hover td {
    background: transparent -moz-linear-gradient(center top , #DCF0F6 5%, #D1E3F5 100%) repeat scroll 0% 0%;
}
.CSS_Table_Example tr:first-child td {
    background: #086864 -moz-linear-gradient(center top , #0D5B75 5%, #0E3F4D 100%) repeat scroll 0% 0%;}
.CSS_Table_Example {
    margin: 0px;
    padding: 0px;
    width: 100%;
    box-shadow: 10px 10px 5px #888;
     border: 2px solid #075A75;
    border-radius: 0px;
    margin: 0px auto;
}

   
 
.CSS_Table_Example td {
    -moz-border-bottom-colors: none;
    -moz-border-left-colors: none;
    -moz-border-right-colors: none;
    -moz-border-top-colors: none;
    background: #56aaff -moz-linear-gradient(center top , #56aaff 5%, #82c0ff 100%) repeat scroll 0 0;
    border-color: #000000;
    border-image: none;
    border-style: solid;
    border-width: 0 0 1px;
    color: #000000;
    font-family: Arial,Helvetica,sans-serif;
    font-size: 12px;
    padding: 2px;
    text-align: left;
}
element.style {
    height: 320px;
    left: 343px;
    overflow: auto;
    position: fixed;
    top: 0;
    width: 622px;
}
element.style {
    height: 100px;
    left: 343px;
    overflow: auto;
    position: fixed;
    top: 0;
    width: 622px;
}
element.style {
    height: 494px;
    margin-bottom: -69px;
    width: 600px;
}
table {border: none;}
.CSS_Table_Example td {background:none;}
</style>
<body>
<%-- <div class="backlist">
					<span><img src="${pathValue}/resources/images/admin/skip_backward.png" style="width: 24px;
float: right;
text-align: right;"></span> <a href="EnquiryListPage.html"> <label>Back to List</label><i
						class="ic-back"></i>
					</a>

				</div> --%>
<%-- <c:out value="${enquiryViewList}">${enquiryViewList}</c:out>
 --%>
 <c:forEach var="team" items="${eventViewList}">
		<div class="CSS_Table_Example" style="width: 600px;
height: 314px;

margin-bottom: 0px;">
			<table width="100%" cellspacing="0" cellpadding="2" border="0" align="center">
				<tr style="background-color: #005580"> 
					<td style="color: black;font-weight: bold !important;" >
				User Event List
					</td>
					<td   style="color: black;font-weight: bold !important;">
						
					</td>
				
				</tr>
				<tr>
					<td heigth="5">
						First Name:
					</td>
					<td  class="leftbod" heigth="5">
							<label class="control-label" for="selectContent">${team.firstName }</label>
					</td>
					
				</tr>
				<tr>
					<td >
						Last Name:
					</td>
					
					<td class="leftbod">
					<label class="control-label" for="selectContent">${team.lastName }</label>
					</td>
				</tr>
				<tr>
					<td >
						Email:
					</td>
					<td class="leftbod">
					<label class="control-label" for="selectContent">${team.emailaddr }</label>

					</td>
					
				</tr>
				<tr>
					<td >
						Phone:
					</td>
					<td class="leftbod">
					<label class="control-label" for="selectContent">${team.phone }</label>

					</td>
					
				</tr>
				<tr>
					<td >
						Event Type:
					</td>
				
					<td class="leftbod">
					<label class="control-label" for="selectContent">${team.evenName }</label>
					</td>
					
				</tr>
				<tr>
					<td >
						Occurence:
					</td>
				
					<td class="leftbod">
					<label class="control-label" for="selectContent">${team.occurence }</label>
					</td>
					
				</tr>
				<tr>
					<td >
						Room Name:
					</td>
				
					<td class="leftbod">
					<label class="control-label" for="selectContent">${team.roomName }</label>
					</td>
					
				</tr>
				<tr>
					<td >
						Start Date:
					</td>
					<td class="leftbod">
					<label class="control-label" for="selectContent"><fmt:formatDate pattern="MM/dd/yyyy" value="${team.fromDate}"/>${team.fromDate}</label>

					</td>
					
				</tr>
				<tr>
					<td >
End Date:
					</td>
					<td class="leftbod">
					<label class="control-label" for="selectContent"><fmt:formatDate pattern="MM/dd/yyyy" value="${team.toDate}"/>${team.toDate}</label>
					</td>
					
				</tr>
				<tr>
					<td >
						Start Time:
					</td>
					<td class="leftbod">
					<label class="control-label" for="selectContent">${team.startTime}</label>
					</td>
					
				</tr>
				<tr>
			
					<td >
					 End Time:
					</td>
					<td class="leftbod">
					<label class="control-label" for="selectContent">${team.endTime }</label>
					</td>
		
				
				</tr>
				
			</table>
		</div>
 </c:forEach>
 
</body>
</html>