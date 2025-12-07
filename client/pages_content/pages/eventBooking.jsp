<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html>
<head>
<%-- <%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %> --%>
<%@ include file="taglib_includes.jsp"%>
<%@ page isELIgnored="false"%>
<!-- Start of CSS link for Bootstrap  Popup Modal  -->
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/resources/css/bootstrap_modal/bootstrap-theme.css" />
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/resources/css/bootstrap_modal/bootstrap-theme.min.css" />
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/resources/css/bootstrap_modal/bootstrap.min.css" />

<!-- Start of CSS link for Bootstrap Form Validation  -->
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/resources/css/bootstrap_validation/formValidation.css" />
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/resources/css/bootstrap_validation/bootstrap.css" />
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/resources/css/bootstrap_validation/bootstrap-datetimepicker.css" />
<link rel="stylesheet" type="text/css"
	href="<%=request.getContextPath()%>/resources/css/bootstrap_validation/bootstrap-datetimepicker-standalone.css" />
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/resources/css/bootstrap_validation/bootstrap-datetimepicker.min.css" />
<link rel="stylesheet" href="http://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.4.0/css/font-awesome.min.css">

<!--main  page css  -->
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/resources/css/templatemo_style2.css" />

<!-- CSS for autocompete  -->
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/resources/css/easy_autocomplete/easy-autocomplete.css" />

<!-- CSS for select2  -->
<link rel="stylesheet" type="text/css" href="<%=request.getContextPath()%>/resources/css/select2/select2.css" />

<style type='text/css'>
#calendar {
	width: 100%;
	margin: 0 auto;
}

.rowContainer {
	
}

#menu a {
	text-transform: uppercase;
	font: 400 12px/16px Arial, Helvetica;
	text-decoration: none;
	display: block;
	text-align: center;
	padding: 0px 9px 4px;
}

#menu a:hover {
	text-transform: uppercase;
	font: 400 12px/16px Arial, Helvetica;
	text-decoration: none;
	display: block;
	text-align: center;
	padding: 0px 9px 4px;
}

.form-control-rad {
	width: 20px;
}

.control-label {
	text-align: left;
	width: 14%;
}

.form-group {
	float: left;
	width: 100%;
}

.modal-backdrop {
	height: 0px !important;
}

#calendar {
	width: 99%;
	float: right;
	margin: 0.5%;
}

.ui-autocomplete {
	z-index: 100;
}

.easy-autocomplete {
	width: 260px !important;
}

.inlinecal {
	margin: 40px auto;
	width: 240px;
	background: #F8F8F8;
	border-radius: 2px;
	border: 1px solid #E0E0E0;
	margin-bottom: 10px;
}

h2 {
	font-size: 22px !important;
	margin: 0px 0px 8px !important;
	padding: 0px;
	color: #FF6000 !important;
}

.col-lg-2 {
	width: 16.6667%;
	padding-right: 0px;
}

.headingpop {
	font-size: 18px;
	margin: 0px;
	/* line-height: 0px; */
	color: #FFF !important;
	float: left;
}

.control-label1 {
	width: 16%;
	text-align: right;
}

#templatemo_wrapper {
	width: 90%;
	margin: 0px auto;
	background: none repeat scroll 0% 0% #FFFFFF !important;
	box-shadow: 0px 7px 9px 0px #07313E;
}

.control-label2 {
	width: 12%;
	text-align: right;
}

.modal-header .close {
	margin-top: -11px !important;
}

.modal-header {
	background: none repeat scroll 0% 0% rgb(7, 98, 123) !important;
}

.close {
	color: #FB0202 !important;
	text-shadow: 0px 1px 0px #EF0000 !important;
	opacity: 1 !important;
}

.modal-open .modal {
	background: rgba(0, 0, 0, 0.71);
	border-radius: 4px 4px 0px 0px;
}

.form-group {
	margin-bottom: 12px !important;
}

.field-error .control-label,.field-error .help-block,.field-error .form-control-feedback
	{
	color: #ff0039;
}

/* .field-success .control-label,
.field-success .help-block,
.field-success .form-control-feedback {
    color: #2780e3;
} */
.select2-container {
	width: 255px !important;
}

.inlineca2 {
	float: left;
	width: 240px;
	border-radius: 2px;
	border: 1px solid #eee;
}

body {
	margin: 0px;
	padding: 0px;
	color: #00485A !important;
	font-family: Calibri, Helevetica, Arial, sans-serif;
	font-size: 14px;
	line-height: 1.5em;
	background: #3B738F;
	/* background: #02405F; */
}

.input-group-addon {
	padding: 9px 12px;
}

input,button,select,textarea {
	height: 34px;
}

.clagrop {
	top: 12px;
width: auto;
float: left;
border: 1px solid #B0A9A9 !important;
display: -moz-groupbox !important;
}

.incss {
	width: 30%;
	margin:0px auto;
}

.input-group-addon {
	cursor: pointer;
	background: none;
}

.date-gru {

}

.prev {
	float: left;
	margin-top: 12px;

	border: 1px solid #ADADAD;
margin-left: -2px;
}

#viewId,#sRoomId {
	width: 58%;
	height: 35px;
	border-radius: 4px;
	border: 1px solid #C0C0C0;
	margin-top: 10px;
}

.form-heading {
	text-align: center;
	vertical-align: middle;
	height: 16px;
}

.fc-header-right {
	width: auto !important;
}

.datetab {
	float: right;
	width: 15%;
	margin-right: 1%;
	margin-top: -23px;
}

.btn:hover,.btn:focus,.btn:active,.btn.active,.open>.dropdown-toggle.btn
	{
	color: #333;
	background-color: #E6E6E6;
	border-color: #ADADAD;
}

.btn {
	color: #333;
	background-color: #FFF;
	border-color: #CCC;
}

.btn-group {
	float: right;
	margin-top: 11px;
	margin-right: 1%;
}

.fc-header-title h2 {
	font-size: 22px !important;
	margin: 0px 0px 8px !important;
	padding: 0px;
	color: #FFF !important;
}

.titSpan {
font-family: inherit;
font-size: 16px;
float: left;
margin-top: 3px;
width: auto;
}

.butnext {
margin-top: -38px;
height: 34px;
border: medium none;
top: 0px;
float: right;
margin-right: -22px;
}

.input-group-addon:first-child {
	border: none !important;
}

.inlineca3 {
	float: left;
	width: 21% !important;
}
.clagrop .input-group-addon {
    cursor: pointer;
    float: left;
    border-radius: 0px;
    padding: 6.5px;
    margin-left: -1px !important;
}
.sear-cal {
	float: left;
	margin-right: 10%;
}
.bootstrap-datetimepicker-widget table thead tr:first-child th {
    cursor: pointer;
    border: medium none;
}
</style>





</head>
<body>
	<div class="set1" style="height: 740px;">
		<!-- <div class="inlinecal"> -->

		<div class="inlinecal2">
			<div class="form-set" style="display: none;">
				<label class="form-heading">Select a Building </label> <select name="buildingId" id="sBuildingId">
					<option value="0">Select a Building</option>
					<c:forEach items="${buildingList}" var="buildingList">
						<option value="${buildingList.buildingId}">${buildingList.buildingName}</option>
					</c:forEach>
				</select>
			</div>
		</div>
		<div class="inlinecal2">
			<div class="form-set" style="display: none;">

				<label class="form-heading">Select a Floor </label> <select name="floorId" id="sFloorId">
					<option value="0">Select a Floor</option>
					<c:forEach items="${floorList}" var="floorList">
						<option value="${floorList.floorId}">${floorList.floorName}</option>
					</c:forEach>
				</select>
			</div>
		</div>
		<div class="inlineca3">
			<div class="form-set">
				<label class="form-heading" style="height: 30px; width: 2%;">
				</label> <select name="sRoomId" id="sRoomId">
					<option value="0">All</option>
					<c:forEach items="${roomList}" var="roomList">
						<option value="${roomList.roomId}">${roomList.roomName}</option>
					</c:forEach>
				</select>
			</div>
		</div>
	
		<div class="incss">
		<div class="centbox">
			<button id="prev" class="col-md-1" style="background-color: rgb(255, 255, 255);
border: 1px solid rgb(158, 158, 158);width: 42px;
border-radius: 4px 0px 0px 4px;top: 12px;">
				
<i class="fa fa-angle-left" style="font-size: 20px;"></i>
			</button>
			<button id="today" class="prev">
				Today
			</button>
			
			<div class="clagrop input-group date date-gru " id="inputDate" style="left: -1px;background-color: rgb(255, 255, 255);">
				<span class="input-group-addon"> <span class='titSpan' id='title'></span>
				</span> <input type="hidden" id="inputDateText" />
			</div>
			
            <button id="next" class="col-md-1" style="top: 12px;
height: 34px;
width: 42px;float: left;margin-left: -3px;border: 1px solid rgb(158, 158, 158);
border-radius: 0px 4px 4px 0px;background-color: rgb(255, 255, 255);">			
<i class="fa fa-angle-right" style="font-size: 20px;"></i>
			</button>
			</div>
		</div>
		
		<div class="btn-group" data-toggle="buttons">
			
			<button class="btn btn-primary active" id="1" name="viewId">
				<input type="radio" name="options"> Day 
			</button>
			<button class="btn btn-primary" id="2" name="viewId">
				<input type="radio" name="options"> Week 
			</button>
			<button class="btn btn-primary" id="3" name="viewId">
				<input type="radio" name="options"> Month 
			</button>
			
		</div>
		</div>


	</div>
	</div>
	<div id='calendar'></div>
	<div class="modal" id="popupModal" tabindex="-1" role="dialog" aria-labelledby="myModalLabel">
		<div class="modal-dialog modal-lg">
			<form:form modelAttribute="modelObject" id="formId" action="eventBooking.html" method="post">
				<form:hidden path="eventDatesInfo.eventDatesId" id="eventDatesId" />
				<form:hidden path="eventDatesInfo.eventId.eventId" id="eventId" />
				<form:hidden path="eventDatesInfo.eventId.personalId.personalId" id="personalId" />
				<form:hidden path="floorId" id="floorId" />
				<form:hidden path="buildingId" id="buildingId" />
				<form:hidden path="selectedRooms" id="selectedRoomIds" />
				<div class="modal-content">
					<div class="modal-header">
						<h2 class="headingpop">Event Booking Form</h2>
						<button type="button" class="close" data-dismiss="modal" aria-label="Close">
							<span aria-hidden="true">&times;</span>
						</button>
						<h4 class="modal-title"></h4>
					</div>
					<div class="modal-body">
						<fieldset>

							<div class="form-group" id="regTypeDiv">
								<label class="col-lg-3 control-label">Select Type</label>
								<div class="col-lg-4">
									<form:radiobutton path="userType" class="form-control-rad" checked="checked"  id="newId" value="1" label="New" />
									<form:radiobutton path="userType" class="form-control-rad" value="2" id="enquiryId" label="Enquired" />
								</div>
								<div id="searchDiv">
									<label class="col-lg-3 control-label">Search</label>
									<div class="col-lg-4">
										<input type="text" class="form-control" id="searchText"></input>
									</div>
								</div>
							</div>

							<div class="form-group">
								<label class="col-lg-3 control-label">First name</label>
								<div class="col-lg-4">
									<form:input path="eventDatesInfo.eventId.personalId.firstName" class="form-control" id="firstName" />
								</div>
								<label class="col-lg-3 control-label">Last name</label>
								<div class="col-lg-4">
									<form:input path="eventDatesInfo.eventId.personalId.lastName" class="form-control" id="lastName" />
								</div>
							</div>

							<div class="form-group">
								<label class="col-lg-3 control-label">Phone number</label>
								<div class="col-lg-4">
									<form:input path="eventDatesInfo.eventId.personalId.phone" class="form-control" id="phone" />
								</div>
								<label class="col-lg-3 control-label">Email address</label>
								<div class="col-lg-4">
									<form:input path="eventDatesInfo.eventId.personalId.email" class="form-control" id="email" />
								</div>
							</div>


							<div class="form-group">
								<label class="col-lg-3 control-label">Event Type </label>
								<div class="col-lg-4">
									<form:select path="eventDatesInfo.eventId.eventTypeId.eventTypeId" class="form-control" id="eventTypeId">
										<form:option value="">Select a Event Type</form:option>
										<c:forEach items="${eventTypeList}" var="eventTypeList">
											<form:option value="${eventTypeList.eventTypeId}">${eventTypeList.eventName}</form:option>
										</c:forEach>
									</form:select>
								</div>
								<div id="otherDiv">
									<label class="col-lg-3 control-label">Others</label>
									<div class="col-lg-4">
										<form:textarea path="eventDatesInfo.eventId.otherEvent" style="resize:none;" class="form-control" id="otherEvent" />
									</div>
								</div>
							</div>

							<div class="form-group">
								<label class="col-lg-3 control-label">Occurence Type</label>
								<div class="col-lg-4">
									<form:select path="eventDatesInfo.eventId.occurenceTypeId.occurenceTypeId" id="occurenceTypeId" class="form-control">
										<c:forEach items="${occurenceTypeList}" var="occurenceTypeList">
											<form:option value="${occurenceTypeList.occurenceTypeId}">${occurenceTypeList.occurenceName }</form:option>
										</c:forEach>
									</form:select>
								</div>
								<label class="col-lg-3 control-label">Room </label>
								<div class="col-lg-4">
									<form:select path="eventDatesInfo.roomId.roomId" id="roomId" class="form-control" multiple="true" size="10">
										<c:forEach items="${roomList}" var="roomList">
											<form:option value="${roomList.roomId}">${roomList.roomName}</form:option>
										</c:forEach>
										</form:select>
								</div>
							</div>


							<div class="form-group">
								<label class="col-lg-3 control-label">From Date</label>
								<div class="col-lg-4">
									<div class="input-group date" id="fromDate">
										<form:input path="eventDatesInfo.eventId.fromDate" id="fromDateText" class="form-control" />
										<span class="input-group-addon"><span class="glyphicon glyphicon-calendar"></span></span>
									</div>
								</div>
								<div id="toDateDiv">
									<label class="col-lg-3 control-label">To Date</label>
									<div class="col-lg-4">
										<div class="input-group date" id="toDate">
											<form:input path="eventDatesInfo.eventId.toDate" class="form-control" id="toDateText" />
											<span class="input-group-addon"><span class="glyphicon glyphicon-calendar"></span></span>
										</div>
									</div>
								</div>
							</div>


							<div class="form-group">
								<label class="col-lg-3 control-label">Start Time</label>
								<div class="col-lg-4">
									<div class="input-group date" id="startTime">
										<form:input path="eventDatesInfo.eventId.startTime" id="startTimeText" class="form-control" />
										<span class="input-group-addon"><span class="glyphicon glyphicon-time"></span></span>
									</div>
								</div>
								<label class="col-lg-3 control-label">End Time</label>
								<div class="col-lg-4">
									<div class="input-group date" id="endTime">
										<form:input path="eventDatesInfo.eventId.endTime" id="endTimeText" class="form-control" />
										<span class="input-group-addon"><span class="glyphicon glyphicon-time"></span></span>
									</div>
								</div>
							</div>


							<div class="form-group">
								<label class="col-lg-3 control-label">Comments</label>
								<div class="col-lg-4">
									<form:textarea path="eventDatesInfo.eventId.comments" style="resize:none;" class="form-control" id="comments" />

								</div>
							</div>
						</fieldset>
					</div>
					<div class="modal-footer">
						<button type="submit" name="submitButton" id="submitButton" class="btn btn-primary">Submit</button>
						<button type="button" class="btn btn-default" data-dismiss="modal">Close</button>

					</div>
				</div>
			</form:form>
		</div>
	</div>
</body>

<script type="text/javascript" src="<%=request.getContextPath()%>/resources/js/jquery-1.10.2.min.js"></script>

<!-- Start of Script files for Full calendar   -->
<script type='text/javascript' src="<%=request.getContextPath()%>/resources/js/fullCalendar/common/_loader.js"></script>



<!-- Start of Script files for Bootstarp popup Modal   -->
<script type='text/javascript' src="<%=request.getContextPath()%>/resources/js/bootstrap_modal/bootstrap.min.js"></script>

<!-- Start of Script files for Bootstarp Form Validation with datetimepicker   -->
<script type='text/javascript' src="<%=request.getContextPath()%>/resources/js/bootstrap_validation/formValidation.js"></script>
<script type='text/javascript' src="<%=request.getContextPath()%>/resources/js/bootstrap_validation/bootstrap.js"></script>
<script type='text/javascript' src="<%=request.getContextPath()%>/resources/js/bootstrap_validation/moment.js"></script>
<script type='text/javascript' src="<%=request.getContextPath()%>/resources/js/bootstrap_validation/bootstrap-datetimepicker.min.js"></script>
<script type='text/javascript' src="<%=request.getContextPath()%>/resources/js/bootstrap_validation/bootstrap.min.js"></script>
<script type='text/javascript' src="<%=request.getContextPath()%>/resources/js/bootstrap_validation/moment-datepicker.js"></script>
<script type='text/javascript' src="<%=request.getContextPath()%>/resources/js/jquery.alphanum.js"></script>




<!-- Module Script files    -->
<script type='text/javascript' src="<%=request.getContextPath()%>/resources/js/module/admin/bookingPage.js"></script>

<!-- Script for autocomplete  -->
<script type='text/javascript' src="<%=request.getContextPath()%>/resources/js/easy_autocomplete/jquery.easy-autocomplete.js"></script>

<!-- Script for select2  -->
<script type='text/javascript' src="<%=request.getContextPath()%>/resources/js/select2/select2.js"></script>



</html>