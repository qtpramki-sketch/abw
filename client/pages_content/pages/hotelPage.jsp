<%-- 
    Document   : HotelPage
    Created on : Sep 24, 2019, 05:40PM
    Author     : Ramakrishnan
--%>
<title>Ariel Broadway Hotel </title>


<meta name="keywords" content=" Unique Lorain wedding venue, Outdoor rooftop deck, Business meetings and seminars, 56 room hotel, Restaurant and sports bar , Elegant meeting center, Lorain event center, near Cleveland, Lake Erie views, venue, Rooftop Wedding Venue,  Event Center near Cleveland" />
<meta name="description" content="Ariel Broadway Hotel is a unique hotel and Reception Venue with an outdoor Rooftop that provides stunning views of Lake Erie, Lorain Lighthouse, and Black River Landing. Perfect for wedding receptions, business meetings, seminars, non-profit events, and special occasions of all types.">


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
    "http://www.w3.org/TR/html4/loose.dtd">
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set value="${pageContext.request.contextPath}" var="pathValue"/>
<link rel="stylesheet" type="text/css" href="${pathValue}/resources/css/bootstrap.css" media="screen" />
<link href='${pathValue}/resources/css/simplelightbox.css' rel='stylesheet' type='text/css'>

<script type="text/javascript" src="${pathValue}/resources/js/jquery-1.10.2.min.js"></script>
<script src="${pathValue}/resources/js/bootstrap.js"></script>

<br/>

<style>
/*  #menu{
    margin-top: -18px;important!
    }
    .coninfo{
    margin-top: -8px;important!
    
    }  */ 

.followblikn {
	text-align: center;
	float: left;
	margin-left: 23px;
	font-size: 16px;
	color: #015769;
}

.spclass {
	margin: 0px;
	padding: 12px;
	padding-left: 0px;
	color: #084969;
	font-weight: bold;
	text-transform: uppercase;
	padding-top: 1px;
}

.row {
	margin-right: 0px;
	margin-left: 0px;
	padding-left: 50px;
	padding-right: 50px;
}

.col-md-6 {
	max-width: 45.5%;
	height: auto !important;
	position: relative;
}

.col-md-6 {
	padding-right: 62px;
	padding-left: 10px;
}

.pre1 {
	margin-right: 0.5%;
	background: #e0e0e0;
	float: left;
	padding: 0.5%;
}
</style>

<style>
.para p {
	line-height: 19px;
}

.inner li {
	line-height: 21px;
}
</style>

<style>
/* body {
  font-family: Arial;
  margin: 0;
} */

* {
  box-sizing: border-box;
}

img {
  vertical-align: middle;
}

/* Position the image container (needed to position the left and right arrows) */
.container {
  position: relative;
}

/* Hide the images by default */
.mySlides {
  display: none;
}

/* Add a pointer when hovering over the thumbnail images */
.cursor {
  cursor: pointer;
}

/* Next & previous buttons */
.prev,
.next {
  /* cursor: pointer;*/
  position: absolute; 
  top: 70%;
  width: 0px;
  padding: 16px;
 
  color: white;
  font-weight: bold;
  font-size: 20px;
  border-radius: 0 0px 0px 0;
  user-select: none;
  -webkit-user-select: none;
}

/* Position the "next button" to the right */
.next {
  right: 10px;important!
  border-radius: 0px 0 0 0px;
}

/* On hover, add a black background color with a little bit see-through */
.prev:hover,
.next:hover {
  background-color: rgba(0, 0, 0, 0.8);
}

/* Number text (1/3 etc) */
.numbertext {
  color: #f2f2f2;
  font-size: 12px;
  padding: 8px 12px;
  position: absolute;
  top: 0;
}

/* Container for image text */
.caption-container {
  text-align: center;
  /* background-color: #222; */
  padding: 2px 0px;
  color: white;
}

.row:after {
  content: "";
  display: table;
  clear: both;
}

/* Six columns side by side */
/*  .column {
  float: left;
  width: 16.66%;
}  */

/* Add a transparency effect for thumnbail images */
.demo {
  opacity: 0.6;
}

.active,
.demo:hover {
  opacity: 1;
}
</style>
<!-- <div class="nav">
    <b><a href="homePage.html" style="color:#0c3d70;" title="Home">Home</a> / <a href="contactUsPage.html" style="color:#0c3d70" title="Contact Us">Contact</a> / Lynn Selzer </b>
</div> -->
<%-- <div style="float: left; padding-left: 0px;">
 <p class="coninfo"style="color: #823232;font-weight: bold;font-size: 16px;padding-top: 10px;padding-left:350px;padding-bottom: 0px;
margin-left: 1px;">
<a style="color:#ed3011;margin-left: 65px;" href="Reserve.html" title="Ariel Broadway Hotel" target="_blank" rel="noopener noreferrer"> Click here to Book New Year's Eve Event !!!</a><br><br>
		 <img src="${pathValue}/resources/images/Postcard2.jpg"  usemap="#Map" border="0" />
		 
 
 </div>  --%>
<div style="float: left; padding-left: 0px;margin-bottom: 10px;padding-left: 5px;">
<div class="header">ROOM BOOKING
</div>

<table style=" float:left;  padding-left: 21px;">


<TR>
			<TD valign="top" class="inner" style="width: 40%;padding-top: 0px;">
			
				
				<img src="${pathValue}/resources/images/hotel/King_room.jpg" style="width:390px; height:250px;" usemap="#Map" border="0" />
				<h2 style="text-align:center;color: #173356;margin: 0 0 5px;font-size: 16px;font-weight: 700;padding-right: 69px;padding-top: 10px;font-family: Calibri,Arial,Helvetica,sans-serif;">River View King Room Non-Smoking

</h2>	
				
		<!-- <div class="row"><div class="content"><p style=" margin-bottom: 0rem;important!">This River View King Room overlooks the Black River and the Bascule Bridge, and includes a King bed, microwave,
	refrigerator and WiFi.</p></div> -->
<div class="row"><div class="content"><p style=" margin-bottom: 0rem;important!">The Riverview King room has a King bed, microwave and mini refrigerator. Experience beautiful views of the Black River, Black River Landing and the Bascule Bridge.</p></div>
<!-- <a href="selectEvent.html"><input type="submit" class="tbn" id="submit" value="Book Now" style="border-radius:7px;    margin-bottom: 15px;padding: 2px 8px;margin-left: 80px;"></a> -->
<a href="https://direct-book.com/properties/arielbroadwayhoteldirect" title="Lorain Hotel" target="_blank" rel="noopener noreferrer"><input type="submit" class="tbn" id="submit" value="Book Now" style="border-radius:7px;    margin-bottom: 15px; padding: 2px 8px;margin-left:25px;"></a> 

</div>		

				</TD>
			
					<TD valign="top" class="inner" style="width: 40%;padding-top: 0px;">
			
<%-- 				<a href="eventsPage.html"><img src="${pathValue}/resources/images/hotel/Lakeview.jpg" style="width:390px; height:250px;" usemap="#Map" border="0" /></a>	
 --%>				
				<img src="${pathValue}/resources/images/hotel/Lakeview.jpg" style="width:390px; height:250px;" usemap="#Map" border="0" />	
				<h2 style="text-align:center;color: #173356;margin: 0 0 5px;font-size: 16px;font-weight: 700;padding-top: 10px;padding-right: 40px;font-family: Calibri,Arial,Helvetica,sans-serif;">Lake View Double Queen Room Non-Smoking</h2>
				
<!-- 				<div class="row"><div class="content"><p style=" margin-bottom: 0rem;important!">This Lake View Two Queen Guestroom has a beautiful view of Lake Erie, and includes two Queen beds, microwave, refrigerator and WiFi.</p></div>
 -->				
 <!-- <div class="row"><div class="content"><p style=" margin-bottom: 0rem;important!">This Lake View Two Queen Guestroom has a beautiful view of Lake Erie, and includes two Queen beds, microwave, refrigerator and WiFi.</p></div> -->
<div class="row"><div class="content"><p style=" margin-bottom: 0rem;important!">The large Lakeview Double Queen room has two Queen Beds, microwave and mini refrigerator. Experience beautiful views of Lake Erie, the Lorain Lighthouse and spectacular sunsets from the Lakeview QQ rooms.</p></div>
				
				<!-- <a href="selectEvent.html"><input type="submit" class="tbn" id="submit" value="Book Now" style="border-radius:7px;    margin-bottom: 15px;padding: 2px 8px;margin-left: 80px;"></a> -->
				<a href="https://direct-book.com/properties/arielbroadwayhoteldirect" title="Lorain Hotel" target="_blank" rel="noopener noreferrer"><input type="submit" class="tbn" id="submit" value="Book Now" style="border-radius:7px;    margin-bottom: 15px; padding: 2px 8px;margin-left: 95px;"></a> 
		</div>
				</TD>
				<TD valign="top" class="inner" style="width: 33%;padding-top: 0px;">
			
				

<div class="containerr">
  <div class="mySlides">
    <div class="numbertext">1 / 2</div>
    <img src="${pathValue}/resources/images/hotel/Lakeview King Suite2.jpg" style="width:390px;  height:250px;">
  </div>

  <div class="mySlides">
    <div class="numbertext">2 / 2</div>
    <img src="${pathValue}/resources/images/hotel/Lakeview King Suite1.jpg" style="width:390px;  height:250px;">
  </div>


    
  <a class="prev" onclick="plusSlides(-1)">&#10094;</a>
    <a class="next" style= "padding-right:156px;" onclick="plusSlides(1)">&#10095;</a>
  </div>

  <div class="caption-container">
    <p id="caption"></p>
  </div>
<%-- 				<img src="${pathValue}/resources/images/hotel/Lakeview King Suite2.jpg" style="width:390px; height:250px;" usemap="#Map" border="0" />
 --%>				<h2 style="text-align:center;color: #173356;margin: 0 0 5px;font-size: 16px;font-weight: 700;padding-top: 10px;padding-right: 40px;font-family: Calibri,Arial,Helvetica,sans-serif;">Lakeview King Suite Non-Smoking</h2>
				
				<!-- <div class="row"><div class="content"><p style=" margin-bottom: 0rem;important!">This Lake View Two Queen Guestroom has a beautiful view of Lake Erie, and includes two Queen beds, microwave, refrigerator and WiFi.</p></div> -->
				<div class="row"><div class="content"><p style=" margin-bottom: 0rem;important!">The Lakeview King Suite is equipped with a King bed in a private bedroom, and queen sofa bed and kitchenette in the sitting room. Experience beautiful views of Lake Erie, the Lorain Lighthouse, and spectacular sunsets from the Lakeview King Suites.</p></div>
				<!-- <a href="selectEvent.html"><input type="submit" class="tbn" id="submit" value="Book Now" style="border-radius:7px;    margin-bottom: 15px;padding: 2px 8px;margin-left: 80px;"></a> -->
				<a href="https://direct-book.com/properties/arielbroadwayhoteldirect" title="Lorain Hotel" target="_blank" rel="noopener noreferrer"><input type="submit" class="tbn" id="submit" value="Book Now" style="border-radius:7px;    margin-bottom: 15px; padding: 2px 8px;margin-left: 95px;"></a> 
				</div>
				</TD>
				
				
</table>


<div class="header" style="padding-left: 31%;">

  
<p>  For Room Reservations & Front Desk: 440-246-6669 <br>

Ariel Broadway Hotel - Manager 216-202-0593 (Laurie Cadwallader)</p>


</div>

<div  style=" float:left; width: 1000px; padding-left: 21px;    padding-top: 0px;">
 
	<%--  <image class="img2" style = "height:160px;" src="<%=request.getContextPath()%>/resources/images/abw.jpg" alt="Ariel Broadway Hotel" /> --%> 
<div class="header">
	AMENITIES ON THE PREMISES: 
</div>
<ul class="inner">
        		<!-- <li> <a href="https://www.facebook.com/gameonlorain/" title="Facebook" target="_blank">GameOn Lorain</a> - Sports Bar and Restaurant with games, pool tables, air hockey, and over 30 TVs with sports channels, located on the ground floor.</li>
                
                <li><a href="https://www.facebook.com/DodiesDockside/" title="Facebook" target="_blank"> Dodie's Dockside</a> - Italian / Seafood Restaurant and Bar, located on the 1st floor next to the lobby.</li>
        -->
                       <li> <a href="https://www.thegilmorerestaurant.com/" title="The Gilmore Restaurant" target="_blank">The Gilmore</a> - a fine dining restaurant, open for Breakfast, Lunch and Dinner from 8am to midnight, and many different retail shops are located on the 1st floor</li>
        
                <li> Broadway Boutique - Chocolate and Candy Shop, Boutique Gift Shop, located on the 1st floor.</li>
                <li> Cakes by the Lake - Bakery with cakes, cupcakes, pastries, cookies and other gourmet bakery on the 1st floor.</li>
                <li> Lolipops - Gift shop with unique Lorain centric gift items on the 1st floor.</li>
                   <li> Swimming pool and Exercise room, located on the ground floor</li>
    </ul><br>

</div>
<div  style=" float:left; width: 764px; padding-left: 21px;    padding-top: 0px;">

<div class="header">
	HOTEL ROOM PHOTOS</div>
	</div>


<div style="float: left; padding-left: 21px;margin-bottom: 10px;padding-left: 55px;">


<div class="row  gallery" style="margin-bottom: 14px; width: 100%; margin-top: 5px; padding-left: 121px;
padding-right: 25px;">
	<div class="col-md-6 ">
		<%-- <a href="${pathValue}/resources/images/cont/4175 Pearl Outside Existing.jpg" title="4175 PEARL OUTSIDE EXISTING"> <img class="img-responsive" src="${pathValue}/resources/images/event/image005.jpg" title="4175 PEARL OUTSIDE EXISTING" alt="" style="width: 430px; height: 225px;">
		</a> --%>
		<a href="${pathValue}/resources/images/new/img_0639.jpg" title="Lakeview Double Queen"> <img class="img-responsive" src="${pathValue}/resources/images/new/img_0639.jpg" title="Lakeview Double Queen" alt="" style="width: 430px;">
		</a>
		<p class="spclass">Lakeview Double Queen</p>
		<a href="${pathValue}/resources/images/new/img_0643.jpg" title="Lakeview Double Queen"> <img class="img-responsive" src="${pathValue}/resources/images/new/img_0643.jpg" title="Lakeview Double Queen" alt=""style="width: 430px;">
		</a>
		<p class="spclass">Lakeview Double Queen</p>
		<a href="${pathValue}/resources/images/new/Lakeview King Suite2.jpg" title="Lakeview King Suite"> <img class="img-responsive" src="${pathValue}/resources/images/new/Lakeview King Suite2.jpg" title="Lakeview King Suite" alt=""style="width: 430px;">
		</a>
		<p class="spclass">Lakeview King Suite</p>
		
		</div>
		
		
	<div class="col-md-6">
	
		<a href="${pathValue}/resources/images/new/img_0651.jpg" title="River view King"> <img class="img-responsive" src="${pathValue}/resources/images/new/img_0651.jpg" title="River view King" alt="" style="width: 430px;">
		</a>
		<p class="spclass">River view King</p>
				<a href="${pathValue}/resources/images/new/img_0649.jpg" title="River view King"> <img class="img-responsive" src="${pathValue}/resources/images/new/img_0649.jpg" title="River view King" alt="" style="width: 430px;">
		</a>
		<p class="spclass">River view King</p>
		<a href="${pathValue}/resources/images/new/Lakeview King Suite1.jpg" title="Lakeview 
		king Suite"> <img class="img-responsive" src="${pathValue}/resources/images/new/Lakeview King Suite1.jpg" title="Lakeview King Suite" alt=""style="width: 430px;">
		</a>
		<p class="spclass">Lakeview King Suite</p>
				<%-- <a href="${pathValue}/resources/images/new/img_0650.jpg" title="River view King"> <img class="img-responsive" src="${pathValue}/resources/images/new/img_0650.jpg" title="River view King" alt="" style="width: 430px;">
		</a>
		<p class="spclass">River view King</p> --%>
				
	
		<%-- <a href="${pathValue}/resources/images/event/img1.png"> <img class="img-responsive" src="${pathValue}/resources/images/event/img1.png" title="APC Grand Opening 1" alt="" style="width: 430px;">
		</a>
		<p class="spclass">Sign installed South</p> --%>
	</div>
</div>
</div>
</div>


<!-- <script src="https://ajax.googleapis.com/ajax/libs/jquery/2.2.4/jquery.min.js"></script> -->
<script type="text/javascript" src="${pathValue}/resources/js/simple-lightbox.js"></script>
<script>
	$(function(){
		var $gallery = $('.gallery a').simpleLightbox();

		$gallery.on('show.simplelightbox', function(){
			console.log('Requested for showing');
		})
		.on('shown.simplelightbox', function(){
			console.log('Shown');
		})
		.on('close.simplelightbox', function(){
			console.log('Requested for closing');
		})
		.on('closed.simplelightbox', function(){
			console.log('Closed');
		})
		.on('change.simplelightbox', function(){
			console.log('Requested for change');
		})
		.on('next.simplelightbox', function(){
			console.log('Requested for next');
		})
		.on('prev.simplelightbox', function(){
			console.log('Requested for prev');
		})
		.on('nextImageLoaded.simplelightbox', function(){
			console.log('Next image loaded');
		})
		.on('prevImageLoaded.simplelightbox', function(){
			console.log('Prev image loaded');
		})
		.on('changed.simplelightbox', function(){
			console.log('Image changed');
		})
		.on('nextDone.simplelightbox', function(){
			console.log('Image changed to next');
		})
		.on('prevDone.simplelightbox', function(){
			console.log('Image changed to prev');
		})
		.on('error.simplelightbox', function(e){
			console.log('No image found, go to the next/prev');
			console.log(e);
		});
	});
</script>

<script>
var slideIndex = 1;
showSlides(slideIndex);

function plusSlides(n) {
  showSlides(slideIndex += n);
}

function currentSlide(n) {
  showSlides(slideIndex = n);
}

function showSlides(n) {
  var i;
  var slides = document.getElementsByClassName("mySlides");
  var dots = document.getElementsByClassName("demo");
  var captionText = document.getElementById("caption");
  if (n > slides.length) {slideIndex = 1}
  if (n < 1) {slideIndex = slides.length}
  for (i = 0; i < slides.length; i++) {
      slides[i].style.display = "none";
  }
  for (i = 0; i < dots.length; i++) {
      dots[i].className = dots[i].className.replace(" active", "");
  }
  slides[slideIndex-1].style.display = "block";
  dots[slideIndex-1].className += " active";
  captionText.innerHTML = dots[slideIndex-1].alt;
}
</script>
    
<!-- <span style="position:relative; left:875px; top:-5px;"><a href="contactUsPage.html" title="Back"class="more" >Back</a></span></a></span> -->