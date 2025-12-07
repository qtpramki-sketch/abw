<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib  prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ include file="noscript.jsp"%>
<c:set var="pathValue1" value="${pageContext.request.contextPath}" />
<c:set var="pathValue2" value="${requestScope['javax.servlet.forward.servlet_path']}" />
<html>
<head>

<meta http-equiv="x-ua-compatible"  content="IE=edge">
</head>
<c:set var="versionNow" value="<%=java.lang.Math.round(java.lang.Math.random() * 100000000)%>" />



<link href="${pathValue1}/resources/nyroModal/styles/nyroModal.css?v=${versionNow}" rel="stylesheet" type="text/css" media="all">

<script type="text/javascript" src="<%=request.getContextPath()%>/resources/js/jquery-1.10.2.min.js?v=${versionNow}"></script>


<script type="text/javascript" src="${pathValue1}/resources/nyroModal/js/jquery.nyroModal.custom.min.js?v=${versionNow}"></script>

 

<link href="${pathValue1}/resources/css/participantRegForm.css?v=${versionNow}" rel="stylesheet" type="text/css" media="all">
<script type="text/javascript"
	src="${pathValue1}/resources/js/jquery.blockUI.js?v=${versionNow}"></script>
<script type="text/javascript"
	src="${pathValue1}/resources/js/jquery.alphanum.js?v=${versionNow}"></script>
<script type="text/javascript"
	src="${pathValue1}/resources/js/jquery.autotab.min.js?v=${versionNow}"></script>
<script type="text/javascript"
	src="${pathValue1}/resources/js/jquery.validate.js?v=${versionNow}"></script>
<script type="text/javascript"
	src="${pathValue1}/resources/js/jquery.alphanum.js?v=${versionNow}"></script>
<script type="text/javascript"
	src="${pathValue1}/resources/js/particpantRegFormAbw.js?v=${versionNow}"></script> 


<style type="text/css">

.tbn	
{
	font-family: Arial, Helvetica, sans-serif; 
	font-size: 13px; 
	font-style: normal; 
	font-weight: bold;
	color: #ffffff;
	/* background-image: url(images/tab_back1.gif) */
}
.form-horizontal .control-label {
   /*  float: none;important! */
    float: inline-start;important!
    }
    
    
    .Table
    {
        display: table;
        align : left;
    }
    .Title
    {
        display: table-caption;
        text-align: center;
        font-weight: bold;
        font-size: larger;
    }
    .Heading
    {
        display: table-row;
        font-weight: bold;
        text-align: center;
    }
    .Row
    {
        display: table-row;
    }
    .RRow
    {
      
      width:100%;
      height:30px;
      text-align:center;
      
    }
    .Cell
    {
        display: table-cell;
        //border: solid;
        //border-width: thin;
        padding-left: 5px;
        padding-right: 5px;
         vertical-align: top;
    }
    
    
 /*   .table {
   display: table;
   border-collapse: collapse;
}
 
.table .table-row {
   display: table-row;
}
 
.table .table-cell {
   display: table-cell;
   text-align: left;
   vertical-align: top;
   border: 1px solid black;
}
 */
</style>
<script type="text/javascript">
$(function(){
	
	//$('#view').nyroModalManual();
	
	//$('.nyroModal').nyroModal();
	
	 $('.nyroModal').nyroModal({
                autoSizable: true,
                minWidth: 200,  // Optional: set minimum width
                minHeight: 200  // Optional: set minimum height
            });
	
	
	//$.nmObj({sizes: { initW: 500, initH: 1000 }});
	//$.nmTop().resize(true);


		
});

</script>


<c:choose>
<%-- <c:when test="${eventInfo.status eq 'Y' && eventsDatesInfoList.size() > 0}">
 --%>
 
 <c:when test="${datePriceMapList.size() > 0}">
 <div id="wrapper">
	<div id="page" style="padding-top: 4px;">
	
		<%-- <table width="100%" align="center">
			<tr align="center">
				<td>
				<font size="2" face="Verdana" >
<!-- 				color="#481c07"
 -->					
				${eventInfo.externalLinks}
				</font>
				</td>
			</tr>
		</table>
 --%>


<TABLE>
	
		<TR>
		
		<TD valign="top" style="width: 50%;padding-top: 0px;">

						<c:choose>
						 <c:when test="${eventInfo.eventId==13}">
						<img src="<%=request.getContextPath()%>/resources/images/July4.png" alt="Snow" style="padding-left: 0px; padding-top: 0px;">
						
						${eventInfo.contactEmail}
      					</c:when>	
      					 <c:when test="${eventInfo.eventId==31}">
						<img src="<%=request.getContextPath()%>/resources/images/New_year 2026.jpeg" alt="Snow" style="padding-left: 0px; padding-top: 0px;  max-width: 630px; height: auto;"><br><br>
						<img src="<%=request.getContextPath()%>/resources/images/New_year_menu 2026.jpg" alt="Snow" style="padding-left: 0px; padding-top: 0px; max-width: 630px; height: auto;">
						
						${eventInfo.contactEmail}
      					</c:when>
      					
                      <c:when test="${eventInfo.eventId==24}">
						<img src="<%=request.getContextPath()%>/resources/images/Russell_Thomson_June14th_big.jpg" alt="Snow" style="padding-left: 0px; padding-top: 0px;">
						
						${eventInfo.contactEmail}
      					</c:when>	
      					<c:when test="${eventInfo.eventId==25}">
						<img src="<%=request.getContextPath()%>/resources/images/The_Band_With_No_Name_July5th_big.jpg" alt="Snow" style="padding-left: 0px; padding-top: 0px;">
						
						${eventInfo.contactEmail}
      					</c:when>					
						  <c:when test="${eventInfo.eventId==26}">
						<img src="<%=request.getContextPath()%>/resources/images/Latin_city_Aug2th_big.jpg" alt="Snow" style="padding-left: 0px; padding-top: 0px;">
						${eventInfo.contactEmail}
      					</c:when>	
      					<c:when test="${eventInfo.eventId==12}">
						<img src="<%=request.getContextPath()%>/resources/images/rooftop_sunset.jpg" alt="Snow" style="padding-left: 0px; padding-top: 0px;">
						${eventInfo.contactEmail}
      					</c:when>				
						  <c:when test="${eventInfo.eventId==27}">
<%-- 						<img src="<%=request.getContextPath()%>/resources/images/Easter.jpeg" alt="Snow" style="padding-left: 0px; padding-top: 0px;">
 --%>						
 						 <img src="<%=request.getContextPath()%>/resources/images/EasterBrunch_Merged.jpg" alt="Snow" style="width: 80%; height: 50%; padding-left: 0px; padding-top: 0px;">
 						 ${eventInfo.contactEmail}
      					</c:when>					
						  <c:when test="${eventInfo.eventId==17}">
<%-- 						<img src="<%=request.getContextPath()%>/resources/images/Mother's day.jpeg" alt="Snow" style="padding-left: 0px; padding-top: 0px;">
 --%>					<img src="<%=request.getContextPath()%>/resources/images/MotherDay_Merged.jpg" alt="Snow" style="width: 90%; height: 50%; padding-left: 0px; padding-top: 0px;">
						
						${eventInfo.contactEmail}
      					</c:when>
      											  <c:when test="${eventInfo.eventId==28}">
						<img src="<%=request.getContextPath()%>/resources/images/Mothers_Rooftop_dinner.jpg" alt="Snow" style="width: 90%; height: 50%; padding-left: 0px; padding-top: 0px;">
						
						${eventInfo.contactEmail}
      					</c:when>
      					
      					 <c:when test="${eventInfo.eventId==19}">
      					 
						<img src="<%=request.getContextPath()%>/resources/images/salsa.jpg" alt="Snow" style="padding-left: 0px; padding-top: 0px; ">
						${eventInfo.contactEmail}
						</c:when>
						<c:when test="${eventInfo.eventId==16}">
						<img src="<%=request.getContextPath()%>/resources/images/JazzatSunset.jpg" alt="Snow" style="padding-left: 0px; padding-top: 0px;width:650px; height:720px; ">
						
						${eventInfo.contactEmail}
      					</c:when>
      					
      					<c:when test="${eventInfo.eventId==30}">
						<img src="<%=request.getContextPath()%>/resources/images/clambake.jpg" alt="Snow" style="padding-left: 0px; padding-top: 0px;width:650px; height:720px; ">
						
						${eventInfo.contactEmail}
      					</c:when>
      						<c:when test="${eventInfo.eventId==32}">
						<img src="<%=request.getContextPath()%>/resources/images/Brunch with Santa Flyer.png" alt="Snow" style="padding-left: 0px; padding-top: 0px;width:650px; height:720px; ">
						
						${eventInfo.contactEmail}
      					</c:when>
      					<c:when test="${eventInfo.eventId==18}">
						<img src="<%=request.getContextPath()%>/resources/images/Aug102024.jpg" alt="Snow" style="padding-left: 0px; padding-top: 0px;width:650px; height:720px; ">
						
						${eventInfo.contactEmail}
      					</c:when>
      					
 <%--      					<c:otherwise>
      					<img src="<%=request.getContextPath()%>/resources/images/rooftop_invitation.jpg" alt="Snow" style="padding-left: 0px; padding-top: 0px;">
      					
      					<br>
<br>

      		${eventInfo.contactEmail}			
      					</c:otherwise> --%>
      					</c:choose>
      				

</TD>
			<TD valign="top" style="width: 50%;padding-top: 0px;">


		<form:form  modelAttribute="participantsModel" method="post" name="registerEvents" cssClass="form-horizontal" id="regForm">
           
           
           <c:set var="showMenuDetails" value="true" scope="request" />
<%-- <c:forEach var="datepriceMap" items="${bookingMap}">
    <c:forEach var="EventsBookingInfo" items="${datepriceMap.value}">
    <c:out value="${EventsBookingInfo.eventsPriceInfo.eventsPriceInfoId}"></c:out>
        <c:if test="${!empty EventsBookingInfo.eventsPriceInfo.eventsPriceMenu}">
            <c:set var="showMenuDetails" value="true" scope="request" />
           
        </c:if>
    </c:forEach>
</c:forEach> --%>
           
			<table width="100%" align="right">
			
			<input type="hidden" id="refresh" value="no">
		
			<input type="hidden" id="pathValue2" value="${pathValue2}">
				<tr>
					<td>
						<TABLE border="0" cellpadding="0" cellspacing="0" width="100%"
							align="center" height="20px">
							<TR height="22px">
								<TD colspan="2" class="title-nav1"><b><font
										color="#ffffff" face="Arial Narrow" size="2">&nbsp;
									Registration Information </font></b></TD>

							</TR>
							<!-- <tr height="10px">
								<td>&nbsp;</td>
							</tr> -->
							<tr>
								<td colspan="2" align="right"> <span class="required">*</span>
									- Mandatory </td>
							</tr>
                            <tr>
                            <td colspan="2">
                            <ul id="errorMessagesBox" style="list-style: none; text-align: left; padding-left: 35%;"></ul>
                            </td>
                            </tr> 
						</TABLE>
					</td>
				</tr>
			</table>

			 <div class="message_list">
				<div class="module_content">

					<div class="form-horizontal">
					
                        <form:hidden path="combinedIds" id="combinedIds" />
						<form:hidden path="eventParticipantsDetails.eventId.eventId"  value="${eventInfo.eventId}" />
						<div id="mainUser">
						<div class="control-group">
							<label class="control-label" for="selectContent"> First
								Name <span class="required">*</span>
							</label>

							<div class="controls">
							<form:input path="eventParticipantsDetails.firstName" id="firstname" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>
						<div class="control-group">
							<label class="control-label" for="selectContent"> Last
								Name <span class="required">*</span>
							</label>

							<div class="controls">
							<form:input path="eventParticipantsDetails.lastName" id="lastname" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>

						

						<div class="control-group">
							<label class="control-label" for="selectContent">Email <span
								class="required">*</span></label>
							<div class="controls">
							<form:input path="eventParticipantsDetails.email" id="email" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>
						<div class="control-group">
							<label class="control-label" for="selectContent"> Phone <span
								class="required">*</span></label>

							<div class="controls" >
							
							    <form:input path="eventParticipantsDetails.phoneA" id="phone1"  maxlength="3" cssClass="box four" />
								-
								<form:input path="eventParticipantsDetails.phoneB" id="phone2" maxlength="3" cssClass="box four" /> 
								-
								<form:input path="eventParticipantsDetails.phoneC" id="phone3" maxlength="4" cssClass="box four" />
							</div>
						</div>
						
					<c:if test="${eventInfo.eventId==32}">
						 <div class="control-group" id="slotGroup">
						
							<label class="control-label" for="selectContent">
							 Brunch time slot <span class="required">*</span>
								</label>
							<div class="controls">
							
							<input type="radio" value="9:00 AM - 11:00 AM" 	name="eventParticipantsDetails.organization"/>9:00 AM - 11:00 AM
							<input type="radio" value="12:00 PM - 2:00 PM" 	name="eventParticipantsDetails.organization"/>12:00 PM - 2:00 PM
							
							</div> 
							</div>
					</c:if>
					
						
						<div class="control-group" id="priceGroup" style="width: 100%;">
                    <label class="control-label" for="selectContent" style="width: 100%; display: block; text-align: left;">
                        Select Event Date(s) <span class="required">*</span>
                    </label>
                    <div class="controls" style="width: 100%;">
                        <table width="100%" align="center" border="0" style="width: 100%; margin-top: 10px;">
                            <tr class="title-nav1" align="center" height="0">
                                <th align="center" width="25%" style="color: #f1e9e9;">Item Name</th>
                                <th align="center" width="12%" style="color: #f1e9e9;">Quantity</th>
                                <th align="center" width="12%" style="color: #f1e9e9;">Per Rate</th>
                                <th align="center" width="15%" style="color: #f1e9e9;">Sub Total</th>
                                <c:if test="${showMenuDetails}">
                                    <th align="center" width="7%" style="color: #f1e9e9;"></th>
                                </c:if>
                            </tr>
	
		
		   <c:forEach var="datepriceMap" items="${datePriceMapList}">
     <tr>
     <c:set var="EventsDatesInfo"  value="${datepriceMap.key}"/>
    <c:set var="eventsPriceInfoList" value="${datepriceMap.value}"/>
    <td style="background-color:#5f66756e" colspan="5" align="left" style="font-style: bold;"	>
           
           <font     
										color="black" >    
          
            <form:checkbox path="dateCheckedItems" id="dateSource_${EventsDatesInfo.eventsDatesInfoId}" value="${EventsDatesInfo.eventsDatesInfoId}" class="dateSource_ComboBoxClass"/> 
            <fmt:formatDate pattern="EEEE, MMM dd yyyy"  value="${EventsDatesInfo.eventsDate}" var="dateString" /><c:out value="${dateString}"/>${EventsDatesInfo.eventsDatesDescription}
		           <c:if test="${not empty EventsDatesInfo.eventsStartTime}">
				    (${EventsDatesInfo.eventsStartTime})
				  </c:if>
            </font>
           
            </td>
            </tr>
       
		
		    <c:forEach var="EventsPriceInfo" varStatus="status" items="${eventsPriceInfoList}"> 
    <c:if test="${EventsPriceInfo.eventsPriceInfoId == 183}">
        <tr>
            <td colspan="5" style="text-align: left;color: red; font-weight: bold;">
                <!-- Content for the additional row can go here -->
                ( Reservations for dinner close by 5/28 )
            </td>
        </tr>
    </c:if>
     <tr>
     <td style="white-space:nowrap;">${EventsPriceInfo.eventsPriceName}</td>
     
               <td align="center">
           
            		<form:select path="eventsPriceInfoList[${status.index}].eventsPriceInfoId" id="priceSource_${EventsDatesInfo.eventsDatesInfoId}_${EventsPriceInfo.eventsPriceInfoId}"  class="priceSource_ComboBoxClass" disabled="true">
	                      <c:forEach var="i" begin="${EventsPriceInfo.eventsPriceStartId}" end="${EventsPriceInfo.eventsPriceEndId}">
	                            <form:option  value="${i}${EventsDatesInfo.eventsDatesInfoId}${EventsPriceInfo.eventsPriceInfoId}" label="${i}"/>
	                      </c:forEach>
	                 </form:select>
	        
        </td>
        <td align="right">
           
               <form:hidden path="eventsPriceInfoList[${status.index}].eventPriceAmount" id="amount_${EventsDatesInfo.eventsDatesInfoId}_${EventsPriceInfo.eventsPriceInfoId}" value="${EventsPriceInfo.eventPriceAmount}"/>
	           <fmt:formatNumber value="${EventsPriceInfo.eventPriceAmount}" type="currency" var="eventPriceAmount"/>
	           <c:out value="${eventPriceAmount}"/>
            
            
        </td>
         <td align="right">
           
            <span><b style="color: red"><span id="subTotal_${EventsDatesInfo.eventsDatesInfoId}_${EventsPriceInfo.eventsPriceInfoId}" class="sum_span"></span></b></span>
          
        </td>
        <c:if test="${showMenuDetails}">
        <td align="right">
        <c:if test="${not empty EventsPriceInfo.eventsPriceMenu}">
				 <a href="PriceMenuDetails.html?eventsDateAndPriceId=${EventsDatesInfo.eventsDatesInfoId},${EventsPriceInfo.eventsPriceInfoId}" id="view"  class="nyroModal">
<%-- 				 <img src="${pathValue1}/resources/images/detail_icon.png" alt="View Menu Details" title="View Menu Details" width="22" height="22" />
 --%>				 <button style="background-color:#8d0606;color: white;"><b>MENU</b></button> 
				</a>
				</c:if>
			</td>
    </c:if>
    </tr>
    
    </c:forEach>
    </c:forEach>
	<tr align="center">	 
		<td align="left" width="15%" ><b>Total</b></td>
		<td align="center" width="10%" ><b style="color: red"> <span id="TotalQuantity"  class="totalPaid" ></span></b></td>
		<td align="center" width="10%" ></td>
		<td align="right" width="7%" ><b style="color: red"> <span id="TotalToBePaid" class="totalPaid"></span></b></td>
		<c:if test="${showMenuDetails}">
		<td align="center" width="10%" ></td>
		</c:if>
		</tr>
		<%-- <c:if test="${eventInfo.eventId==13}">
		<tr>
		<td align="center" width="10%" style="color: red"><b>Note: Dinner Buffet Cost: $95/person, for reservations made after Jun 15</b><td>
		</tr>
		</c:if> --%>
	 </table>
	 </div> 
	 </div>
	  <form:hidden path="eventParticipantsDetails.faxA" id="faxA" />
						
			<c:if test="${not empty eventInfo.teaser}">
    <!-- Displayed only if eventInfo.teaser is not empty -->
    <div class="control-group">
        <label class="control-label" for="title">Comments <span class="required">*</span></label>
        <div class="controls">
<%--             <form:textarea path="eventParticipantsDetails.title" id="title" rows="2" cssStyle="width: 100%; max-width: none;" maxlength="1000" required="${not empty eventInfo.teaser}"></form:textarea>
 --%>
 <form:textarea path="eventParticipantsDetails.title" id="title" rows="4" cols="50" cssClass="fb" maxlength="80"></form:textarea>            ${eventInfo.teaser}
        </div>
    </div>
</c:if>

                       
                       <c:if test="${eventInfo.eventId!=23}">
						 <div class="control-group" id="paymentGroup">
						
							<label class="control-label" for="selectContent">
							 Payment Type <span class="required">*</span>
								</label>
							<div class="controls">
							
							<input type="radio" value="3" checked="checked"	name="eventParticipantsDetails.paymentTypeId.paymentTypeId"	onclick="hideShow('0');" />Payment by Credit Card 
<!-- 							<input type="radio" value="4"	name="eventParticipantsDetails.paymentTypeId.paymentTypeId" 	onclick="hideShow('1');" />Payment by Check / Phone
 -->					
                              </div>
                             </div>
                              </c:if>
							
							
							
							</div>
							
							</div> 
							
								<div class="cardInfo">
								
														<label style="float:left;padding-left:47%;">
							<b>Billing Address</b>
								</label>
								<br>
							<div class="control-group">
							
							<label class="control-label" for="selectContent">Address
								1<span class="required">*</span>
							</label>
							<div class="controls">
						
							<form:input path="eventParticipantsDetails.address1" id="address1" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>



						<div class="control-group">
							<label class="control-label" for="selectContent"> Address
								2</label>
							<div class="controls">
							<form:input path="eventParticipantsDetails.address2" id="address2" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>


						<div class="control-group">
							<label class="control-label" for="selectContent">City <span
								class="required">*</span></label>
							<div class="controls">
							<form:input path="eventParticipantsDetails.city" id="city" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>
						<div class="control-group">
							<label class="control-label" for="selectContent"> State <span
								class="required">*</span></label>
							<div class="controls">

								 <form:select cssClass="selectContent" path="eventParticipantsDetails.stateId.stateId">
                                        <form:option value="" label="Select a State" />
                                        <form:options items="${stateList}" itemValue="stateId" itemLabel="stateName"/>
                                    </form:select>

							</div>
						</div>
						<div class="control-group">
							<label class="control-label" for="selectContent">ZipCode
								<span class="required">*</span>
							</label>
							<div class="controls">
							<form:input path="eventParticipantsDetails.zip" id="zipcode" maxlength="50" size="30" cssClass="fb" />
							</div>
						</div>
													
								 					
				 </div>
				 
							<div align="center">
				<!--<input type="submit" value="Register" id="btnSubmit"  name="btnSubmit">-->
				
				<%-- <c:if test="${eventsDatesInfoList.size() > 0}">  --%>
				<input type="submit" class="tbn" id="submit" value="Register" style= "border-radius:7px; padding: 7px 22px;"/>
					<div align="center" >
					
					
<!-- 	<p style="color: blue"><font size="3">Note: Due to COVID social distancing requirements, reservations for the Rooftop are limited to 125 persons. In case of rain the event will be moved to the 4th floor event center which also has the same great views of the Lake, Lighthouse, Bascule Bridge, Black River and Sunsets.</font></p>
 -->					
 
 <!-- 	<p style="color: blue"><font size="3">Note: Due to COVID social distancing requirements, reservations for the event center are limited to 150 persons.</font></p>
 
	<p style="color: green"><font size="3">You can also book Lake-View hotel rooms & suites for the weekend if you would like to stay and enjoy the restaurants, bars, & retail stores at the hotel & downtown Lorain, as well as walking & biking trails, boat tours, kayaking, or other outdoor activities at Lake Erie, Black River, <br>Lakeview Park, 1 mile pier, or Downtown Lorain, all within 1 mile of the hotel!</font></p>
	
	<p style="color: red"><font size="3">If you have any questions please call the Hotel Reception Desk at 440-246-6669, Radhika at 216-577-2420 or Laurie at 216-202-0593 or email lc@arielonbroadway.com</font></p>
 -->	
 <%-- <div style="color: red;">
 
 </div> --%>
<%-- ${eventInfo.rsvp}
 --%>
<!-- <br>
<br> -->
</div>
				
			<%-- </c:if> --%>
			
			</div>
		
			</div>
							
							
						</div> 

					</div>
				</div>

</form:form>
</TD>


</TR>
<TR>
		
		<TD align="center" colspan="2">
		${eventInfo.rsvp}
		</TD>
</TR>

</TABLE>


			</div>

</div>

		
	<!-- </div>
	</div> -->
	</c:when>
	<c:otherwise>
	<div id="page" align="center">
	<br><br><br><br><img src="${pathValue1}/resources/images/event/closed1.png" alt=""  /><br><br>
	</div>
	<div align="center" >
	
		 <font size="2" face="Verdana" color="red"><b>Reservation Closed, Please call 440-246-6669 if you have any questions.</b></font>				 
	
	
									<!--  <font size="2" face="Verdana" color="red"><b>SOLD OUT</b></font><br><br><br>
	
	<b style="color: red"><font size="4">Please call the Hotel Reception Desk at 440-246-6669, Radhika at 216-577-2420 or Laurie at 216-202-0593 or email lc@arielonbroadway.com for onsite registration, subject to availability of space</font></b>
				<b style="color: red"><font size="4">Please call the hotel at 440-246-6669 or Radhika Reddy at 216-577-2420 for onsite registration, subject to availability of space</font></b>
 -->			</div>
	 <br><br><br><br><br><br>
	</c:otherwise>
	</c:choose>
	</html>
	<script>
	
	
$('input:text').on('keydown',function(e) {
		    
		    if (e.which === 32 &&  e.target.selectionStart === 0) {
		      return false;
		    }  
		  });	
		
			$('input:text').on('keyup',function(e) {
			 		    if ($.trim($(this).val()).length === 0) {
			    	$(this).val("");
			    }  
			  });	
	
			$("input:text").keyup(function () {
					    if (this.value.length == this.maxLength) {
			      var $next = $(this).next('input:text');
			      if ($next.length)
			          $(this).next('input:text').focus();
			      else
			          $(this).blur();
			    }
			});
						
			
			
			
			
			
	</script>
	