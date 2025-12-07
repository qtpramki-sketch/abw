<%-- 
    Document   : registersList
    Created on : Mar 22, 2013, 5:39:24 PM
    Author     : babu
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<c:set var="pathValue1" value="${pageContext.request.contextPath}"/>
<link href="${pathValue1}/resources/nyroModal/styles/nyroModal.css" rel="stylesheet" type="text/css" media="all">
<script type="text/javascript" src="${pathValue1}/resources/js/jquery-1.10.2.min.js"></script>
<script type="text/javascript" src="${pathValue1}/resources/nyroModal/js/jquery.nyroModal.custom.min.js"></script>
<!--[if IE 6]>
	<script type="text/javascript" src="${pathValue1}/resources/nyroModal/js/jquery.nyroModal-ie6.min.js"></script>
<![endif]-->
<style>
#logo1
{display:none !important;

}
#templatemo_header
{
height:156px !important;
}
/* #logo
{
/* padding-top: 10px !important; */
/* width: 3000px !important;
height: 3000px !important; */
/* position: relative !important; */
} */

a.info {
	position: relative;
	left: 0px;
	display: block;
}

a.info table {
	display: none;
}
a.info table tr {
	word-wrap: break-word;
}
.newtable tr:last-child
{
  border-bottom: none !important;
}
a.info:hover table {
	display: block;
	position: absolute;
	top: -60px;
	width: auto;
	background-color: #cff;
	color: #000;
	text-align: center;
	padding: 10px;
	margin-left: 35px;
	margin-top: 46px;
	border-collapse: collapse;
}
a.info:hover table td {
width:auto;
}
a.info:hover table th {
 width:150px; 
}
a.info:hover span:after {
	content: '';
	position: absolute;
	bottom: -11px;
	width: 10px;
	height: 10px;
	/* border-bottom: 5px solid #0cf;
	border-right: 5px solid #0cf; */
	border : 5px solid #0cf;
	background: #cff;
	left: 50%;
	margin-left: -5px;
	-moz-transform: rotate(45deg);
	-webkit-transform: rotate(45deg);
	transform: rotate(45deg);
}
</style>

<script type="text/javascript">
$(function(){
	
	//$('#view').nyroModalManual();
	$('.nyroModal').nyroModal();
	/* if($(location).attr('hostname') != 'www.arielinternationalcenter.com')
		{*/
	//	$('.sendMail').attr('href', 'javascript:void(0);');
/* 		$('.update').attr('href', 'javascript:void(0);');
		//$('.delete').attr('href', 'javascript:void(0);');
		/* } */ 
	/* $('.update').click(function(){
		if(!confirm('Are you sure you want update this Payment status?'))
			{
			return false;
			}
	}); */
	$('td .delete').click(function(){
		
		var td = $(this).closest('tr').find('td:first');
		var pId = $(this).attr('id');
		//alert("delete:"+pId);
		if(confirm('Are you sure you want to delete?'))
			{
			 window.location = 'EventparticipantsList.html?participantId='+pId+"&mode=delete";
			return false;
			}
	});
	$('td .checkUpdate').click(function(){
		
		var td = $(this).closest('tr').find('td:first');
		var pId = $(this).attr('id');
		//alert("Update:"+pId);
		if(confirm('Are you sure you want update this Payment status?'))
			{
			 window.location = 'EventparticipantsList.html?participantId='+pId+"&mode=checkUpdate";
			return false;
			}
	});
	
$('td .sendMail').click(function(){
		
		var td = $(this).closest('tr').find('td:first');
		var pId = $(this).attr('id');
		//alert("sendMail:"+pId);
		if(confirm('Are you sure you want to Resend Mail?'))
			{
			 window.location = 'EventparticipantsList.html?participantId='+pId+"&mode=sendMail";
			return false;
			}
	});
	
/* 	$('.sendMail').click(function(){
		if(!confirm('Are you sure you want to Resend Mail?'))
		{
		return false;
		}
    }); */
		
});
function excelRead(){
    //alert("download in Excel");
    var docname = document.EventsregList;
    docname.action =  "EventsparticipantsExcelReadNew.html";
    docname.submit();
    //document.forms[0].action = "EventsregExcelRead.html";
    //document..forms[0].submit();
}
</script>

<br/><br/>
<!-- <div align="right" style="padding-right: 10px; "><a href="logoutPage.html" style="font-size:11px;color:#0000FF;font-weight:bold;">Logout</a></div> -->
<!-- <br/>
<div class="nav">
    <b> Admin / Registered Users List </b>
</div> -->

<div class="para">
    <form:form method="post" id="EventsregList" name="EventsregList">
                    <div id="main" class="mod-con">
      <div id="portfolio-page" class="container">
        <div class="main-con">
            <!-- <div align="right" style="padding-right: 10px"><a href="loginout.html">Logout</a></div>
            <div class="title-nav">
                     <font size="3" color="#000000 "><div style="text-align: left;"><b>Event Registrations List</b></div></font>
                     
                    </div> -->
       
	<div style="text-align: right; margin-right: 79px;"><input type="button" value="Excel Download" class="tbn" title="Download Excel" onclick ="excelRead();"></div>
			<br>
	  <table width="100%" border="0" align="center" cellpadding="0" cellspacing="0">
            <tr>
            <td class="lineSeparator">
            <c:if test="${ !empty participantsSummery }">
            <table border="0" cellspacing="1" cellpadding="2" width="100%">
            <tr align="center" class="th" style="height: 25px;">
            <th>Payment Mode</th>
            <th>No of Registered Persons</th>
            <th>No of Paid Attendees</th>
            <th>Payment Received</th>
            <th>No of Unpaid</th>
            <th>Payment  Yet to be Received</th>
            </tr>
            <c:set value="0" var="totalPersons"/>
            <c:set value="0" var="eligiblePersons"/>
            <c:set value="0" var="neligiblePersons"/>
            <c:set value="0" var="totalRecievedAmt"/>
            <c:set value="0" var="totalPendingAmt"/>
            <fmt:setLocale value="en_US" scope="session"/>
            
            <c:forEach var="regList" items="${participantsSummery}" varStatus="rowStatus">
            <fmt:formatNumber value="${regList.pricePerAttendee}" type="currency" var="rAmt"/>
            <fmt:formatNumber value="${regList.totalPrice}"   type="currency" var="pAmt"/>
            <tr style="background-color:#FFFFFF">
            <td >${regList.firstName}</td>
            <td >${regList.noAttendess} <c:set value="${totalPersons+regList.noAttendess}" var="totalPersons"/></td>
            <td >${regList.middleName} <c:set value="${eligiblePersons+regList.middleName}" var="eligiblePersons"/></td>
            <td >${rAmt} <c:set value="${totalRecievedAmt+regList.pricePerAttendee}" var="totalRecievedAmt"/> </td>
            <td >${regList.lastName} <c:set value="${neligiblePersons+regList.lastName}" var="neligiblePersons"/></td>
            <td >${pAmt}<c:set value="${totalPendingAmt+regList.totalPrice}" var="totalPendingAmt"/></td>
            </tr>
            </c:forEach>
            <tr style="background-color:#FFFFFF">
            <td ><b style="font-weight: bold; color:red;">Total</b></td>
             <td ><b style="font-weight: bold; color:red;">${totalPersons}</b></td>
<%--             <td ><b style="font-weight: bold; color:red;">${totalPersons} ( Adult(s) : ${totalAdult} / Kid(s) : ${totalKids} )</b></td>
 --%>            <td ><b style="font-weight: bold; color:red;">${eligiblePersons}</b></td>
            <td ><b style="font-weight: bold; color:red;"><fmt:formatNumber value="${totalRecievedAmt}"  type="currency" /></b></td>
            <td ><b style="font-weight: bold; color:red;">${neligiblePersons}</b></td>
            <td ><b style="font-weight: bold; color:red;"><fmt:formatNumber value="${totalPendingAmt}" type="currency" /></b></td>
            </tr>
            </table>
            </c:if>
            </td>
<!--                 <td align="right" valign="bottom">
                    &nbsp;&nbsp;<input type="button" value="Excel Download" class="tbn" title="Download Excel" onclick ="excelRead();">
                </td> -->
            </tr> 
            <tr>
                <td colspan='2'>
                   &nbsp;&nbsp;
                </td>
            </tr>
         <tr>
                <td class="lineSeparator" bgcolor="#c1c99a" colspan='2'>
                    

                    <table  width="100%" align="center" border="0" cellspacing="1" cellpadding="2">
                        <tr align="center" class="th" style="height: 25px;">
                            <!-- <th >S.No.</th> -->
                            
                           <!--  <th align="left">&nbsp;&nbsp;&nbsp;&nbsp;Attendee Name &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; &nbsp; Attendee E-mail</th>
                            <th >&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Phone&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th>
                          -->   
                          <th width="15%">Attendee Name</th>
                          <th width="15%">Attendee E-mail</th>
                          <th width="10%">Phone</th>
                          <th width="10%">Confirmation Id</th>
                          <th width="10%">No of Persons</th>
<!--                            <th width="10%">Member Type</th>
 -->                             <th width="15%">Comments</th>
                            <th width="10%" >Booked On</th>
                            <th width="10%">Event Date</th>
                            
                            <th style= "margin-right: 79px;" width="10%">Payment Type</th>
                            <th width="5%">Payment Status</th>
                           
                            <th width="5%">View</th> 
                            <th width="7%">Mail Status</th>
                            <th width="7%">Resend</th>
                            <th width="5%">Delete</th>
                            
                        </tr>
                        
                        <c:if test="${!empty participantsList}">
                        <c:forEach var="regList" items="${participantsList}" varStatus="rowStatus">
                        <tr style="background-color:#FFFFFF">
                            <%-- <td ><p>${rowStatus.index+1}</p></td> --%>
                            <%-- 
                             <td border="1" style="padding: 0px;">
                            <a href="#" style="text-decoration: none" class="info">${regList.noAttendess}
                            
                            <table  class="newtable" style="width: 350px; border-collapse: collapse;" align="left" >

                          
                          <c:set value="0" var="totalPersonsInList"/>
                          
                          <c:forEach var="attendee" items="${regList.eventAttendeeDetailsList}" varStatus="status">
                          <tr  style="background-color:#FFFFFF;border-bottom: 1px solid rgb(31, 61, 92);" >
                          <c:set value="${status.index + 1}" var="totalPersonsInList"/>
                             <td align="center">${status.index + 1}</td> 
                            <td align="left" style="width: 125px;" >${attendee.firstName}  ${attendee.lastName}</td>
                            <td align="left" >${attendee.email}</td>
                            <td align="center" >
                            ${empty attendee.organization ? '--' : attendee.organization }
                            </td>
                          </tr>
                         </c:forEach> 
                            </table>
                           <!--  </a> -->
                            
                            </td> --%>
                            
                            
                            <td  style="width:400px;">${regList.firstName}&nbsp;${regList.lastName}</td>
                            <td  style="width:400px;">${regList.email}</td>
                            
                            <td  style="width:400px;">${regList.phoneA}-${regList.phoneB}-${regList.phoneC}</td>
                             <td>${regList.participantId}</td>
                            <td align="left" >
                            
                            ${regList.noAttendess}</td>
                           <%--  <td>
                            <c:set var="BookingDTO" value="${bookingDTOMap.get(regList.participantId)}"/>
                           Adult(s)&nbsp; : &nbsp;&nbsp;${BookingDTO.adult}<br>
                           Kid(s)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;:&nbsp;&nbsp;&nbsp;${BookingDTO.kids}
                            </td> --%>
                             <td >
                            
                            ${empty regList.title ? ' ' : regList.title }
                            </td> 
                            <td ><fmt:formatDate pattern="MMM dd yyyy" value="${regList.regdate}" /></td>
                             <%-- <td>${regList.firstName} ${regList.lastName}</td> --%>
                             
                            <td>
                            <fmt:formatDate pattern="MMM dd yyyy" value="${dateMap[regList.participantId]}" />
							
                           </td>
                            <td>${regList.paymentTypeId.paymentTypedesc}</td>
                            <td>
                            <c:choose>
                            <c:when test="${regList.paymentStatusId.paymentStatusId eq 1}">
                            <a href="javascript:void(0)" id="${regList.participantId}" class="checkUpdate">${regList.paymentStatusId.statusDesc}</a>
                            </c:when>
                            <c:otherwise>
                            ${regList.paymentStatusId.statusDesc}
                            </c:otherwise>
                            </c:choose>
                            </td>
                           
                            <td>
                            <c:if test="${regList.paymentStatusId.paymentStatusId eq 2 && regList.paymentTypeId.paymentTypeId eq 3}">
                            <a href="EventtransactionDetails.html?participantId=${regList.participantId}&mode=txnDetails" id="view" class="nyroModal">
                            <img src="${pathValue1}/resources/images/detail_icon.png" alt="View Payment Details" title="View Payment Details" width="22" height="22" />
                            </a>
                            </c:if>
                            </td> 
                            
                            <td>${regList.mailStatus}</td>
                            
                            <td><a href="javascript:void(0)" id="${regList.participantId}" class='sendMail'><img src="${pathValue1}/resources/images/mail_icon.png" alt="send Mail" title="Resend Mail" width="22" height="22" /></a></td>
                            
                              
                            <td><c:if test="${regList.paymentStatusId.paymentStatusId eq 1}"><a href="javascript:void(0)" id="${regList.participantId}" class='delete'><img src="${pathValue1}/resources/images/delete_icon.png" alt="Delete" title="Delete" width="22" height="22" /></a></c:if></td>
                       </tr>
                       
                        </c:forEach>
                        </c:if>
                        <c:if test="${empty participantsList}"><tr style="background-color:#FFFFFF"><td colspan="12" algn="center"><p>No Registrations Available</p></tr></td></c:if>
                    </table></td></tr>                   
                       
                        
                        </table>
               
        </div></div></div>
</form:form>
<br><br>
</div>
