<%-- 
    Document   : neighborhoodPage
    Created on : May 15, 2012, 10:54:47 AM
    Author     : suresh
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pathValue" value="${pageContext.request.contextPath}" />
<br/>

<div class="nav">
    <b><a href="homePage.html" style="color:#0c3d70;" title="Home">Home</a> / Registration Confirmation </b>
</div>

<div class="header">
	Registration Confirmation
</div>
<div style="float: right; padding-right: 25px;" > <input type="button" value="Print" class="tbn" id="print"></div>
<br/>
<div class="para"> 	

           <s:form action="contactPage.html" method="post">

					<b>Thank you for your registration for DOING BUSINESS WITH INDIA
					
					<c:choose>
                        <c:when test="${participants.paymentTypeId.paymentTypeId eq 2}">
                           ! 
                        </c:when>
                        <c:otherwise>
                            and payment!
                        </c:otherwise>
                    </c:choose>
					An email confirmation has been sent to <b>${participants.email}
					<c:forEach items="${participants.eventAttendeeDetailsList}" var="attendee">
                        <c:if test="${attendee.email ne participants.email}">, ${attendee.email}</c:if>
                    </c:forEach>
					</b>
					<br/>
					<table width="100%">
					<tr>
					<td width="25%"><b>Confirmation Number</b></td>
					<td>:&nbsp;&nbsp;${participants.participantId}</td>
					</tr>
					
                    <tr>
					<td width="25%"><b>Number of person(s)</b></td>
					<td>:&nbsp;&nbsp;${participants.noAttendess}</td>
					</tr> 
					<tr>
					<td width="25%"><b>Total Cost</b></td>
					<td>:&nbsp;<fmt:setLocale value="en_US"/><fmt:formatNumber value="${participants.totalPrice}" type="currency" var="amount"/> ${amount}</p></td>
					</tr>
					<tr>
					<td colspan='2'>
					<b>Attendee(s) Details :</b>
					<br/><br/>
					<table width = "80%" align="left" border="1" cellspacing="0" cellpadding="2" id="data-table">
					<tr align="center" class="th" style="height: 25px;">
                            <th>S.No</th>
                            <th>First Name</th>
                            <th>Last Name</th>
                            <th>Email</th>
						    <th>Name of the Organization</th>
                    </tr>
                     <c:forEach items="${participants.eventAttendeeDetailsList}" var="attendee" varStatus="status">
                        <tr >
                            <td align="center" style="background-color:#FFFFFF">${status.index + 1}</td>
                            <td align="left" style="background-color:#FFFFFF">${attendee.firstName}</td>
                            <td align="left" style="background-color:#FFFFFF">${attendee.lastName}</td>
                            <td align="left" style="background-color:#FFFFFF">${attendee.email}</td>
                            <td align="left" style="background-color:#FFFFFF">${attendee.organization}</td>
                        </tr>
                    </c:forEach>
                    
					</table>
					</td>
					</tr>

					
					<tr>
					<td width="25%"><b>Registered by </b></td>
					<td><br/>:&nbsp;&nbsp;<span style="text-transform:capitalize">${participants.firstName}</span> <span style="text-transform:capitalize">${participants.lastName}</span></td>
					</tr>
					<tr valign='top'>
					<td width="25%"><b>Address</b></td>
					<td>:&nbsp;&nbsp;${participants.address1} ${participants.address2}
					<br/>&nbsp;&nbsp;&nbsp;<span style="text-transform:capitalize">${participants.city}</span>
					<br/>&nbsp;&nbsp;&nbsp;${participants.stateId.stateCode} ${participants.zip}
					<br/>&nbsp;&nbsp;&nbsp;United States
					<br/>&nbsp;&nbsp;&nbsp;${participants.email}
					</td>
					</tr> 
					<c:if test="${participants.paymentTypeId.paymentTypeId eq 2}">
					<tr>
					  <td align="left" colspan="2" ><b>YOUR PAYMENT IS PENDING.</b></td>
					</tr>
					<tr>
					    <td colspan="2"><b>PLEASE CALL ${participants.eventId.contactPhone}  TO MAKE A PAYMENT BY <br/>CREDIT CARD OR SEND A CHECK for ${amount} TO THE FOLLOWING ADDRESS</b></td>
					</tr>
					<tr>
						<td colspan="2"><br/><b>Ariel International Center</b><br> ATTN: ${participants.eventId.eventTitle}
							<br> 1163
							EAST 40TH STREET, STE 201,<br> CLEVELAND, OHIO 44114

						</td>
					</tr>
					</c:if>
					<tr>
						<td align="left"  width="25%"><b>Registered on</b></td>
						<td>:&nbsp;&nbsp;<fmt:formatDate pattern="MMM dd yyyy" value="${participants.regdate}" /></td>
					</tr>
					<tr>
						<td align="left" width="25%"><b>Event Name</b></td>
						<td>:&nbsp;&nbsp;${participants.eventId.eventTitle}</td>
					</tr>
					<tr>
						<td align="left" width="25%"><b>Date & Time</b></td>
						<td>:&nbsp;&nbsp;<fmt:formatDate pattern="EEEE, MMMM dd, yyyy" value="${participants.eventId.eventStartDate}" />
						&nbsp; & &nbsp;<fmt:formatDate pattern="hh:mm a" value="${participants.eventId.eventStartDate}" /> To <fmt:formatDate pattern="hh:mm a" value="${participants.eventId.eventEndDate}" /> 
						</td>
					</tr>
					<%-- <tr>
							<td align="left" width="25%"><b>Conference</b></td>
							<td>:&nbsp;&nbsp;<fmt:formatDate pattern="hh:mm a" value="${participants.eventId.eventStartDate}" /> To <fmt:formatDate pattern="hh:mm a" value="${participants.eventId.eventEndDate}" /></td>
					</tr> --%>
					<tr valign='top'>
							<td align="left" width="25%"><b>Location</b></td>
							<td>
							<c:forTokens items="${participants.eventId.eventLocation}" delims="," var="location" varStatus="status">
	                               <c:choose>
	                                   <c:when test="${status.first}">
	                                       :&nbsp;&nbsp;${location},
	                                   </c:when>
	                                   <c:otherwise>
	                                       <br>&nbsp;&nbsp;${location}<c:if test="${!status.last}">,</c:if>
	                                   </c:otherwise>
	                               </c:choose>
	                         </c:forTokens>
							<!-- :&nbsp;&nbsp;Cleveland Convention Center,<br>&nbsp;&nbsp;&nbsp;300 W Lakeside Ave,<br>&nbsp;&nbsp;&nbsp;Cleveland, OH 44113 -->
							</td>
					</tr>
					</table>
					
				<!-- </div> -->
				</s:form>

</div>   
	<br/>
<script type="text/javascript"	src="${pathValue}/resources/js/jquery-1.10.2.min.js"></script>
<script type="text/javascript"	src="${pathValue}/resources/js/jQuery.print.js"></script>	
	<script type="text/javascript">

	var pathName = location.pathname;
	var pagname = pathName.substring(pathName.lastIndexOf('/')+1);
	history.pushState(null, null, pagname);
    window.addEventListener('popstate', function(event) {
    history.pushState(null, null, pagname);
    }); 
	
window.onload = function () { Clear(); }
function Clear() {          
    var historyLength=history.length;
    if (historyLength > 0) history.go(-historyLength);
}
$(function(){
	
	
	$("#print").click(function(){
		$("#page").print({
			addGlobalStyles : true,
		    stylesheet : null,
		    rejectWindow : true,
		    noPrintSelector : "#print",
		    iframe : true,
		    append : null,
		    prepend : null
			});
		
		}); 
		
});
</script>
