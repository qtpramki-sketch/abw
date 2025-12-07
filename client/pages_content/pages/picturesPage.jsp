<%-- 
    Document   : picturesPage
    Created on : Mar 20, 2013, 4:40:57 PM
    Author     : babu
--%>
<title>Ariel International Center</title>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<c:set value="${pageContext.request.contextPath}" var="pathValue" />
<!DOCTYPE html>
<style>
 #menu{
    margin-top: -18px;important!
    }
    .coninfo{
    margin-top: -8px;important!
    
    }  
.highslide-gallery {
	height: 187px;
	padding-bottom: 11px;
	padding-top: 40px;
	padding-left: 25px;
}
</style>
<script type="text/javascript" src="${pathValue}/resources/js/highslide-with-gallery.js"></script>
<link rel="stylesheet" type="text/css" href="${pathValue}/resources/css/highslide.css" />
<script type="text/javascript">
	var path1 = "${pathValue}";
	hs.graphicsDir = path1 + '/resources/graphics/';
	hs.align = 'center';
	hs.transitions = [ 'expand', 'crossfade' ];
	hs.outlineType = 'rounded-white';
	hs.fadeInOut = true;
	hs.numberPosition = 'caption';
	hs.dimmingOpacity = 0.75;

	// Add the controlbar
	if (hs.addSlideshow)
		hs.addSlideshow({
			//slideshowGroup: 'group1',
			interval : 5000,
			repeat : true,
			useControls : true,
			fixedControls : 'fit',
			overlayOptions : {
				opacity : .75,
				position : 'bottom center',
				hideOnMouseOut : false
			}
		});
</script>
<script type="text/javascript" src="${pathValue}/resources/js/jquery.min.js"></script>
<link rel="stylesheet" type="text/css" href="${pathValue}/resources/css/projectModal.css">
</script>
<script type='text/javascript' src="${pathValue}/resources/js/common.js"></script>
<script type='text/javascript' src="${pathValue}/resources/js/projectModal.js"></script>
<script type='text/javascript' src="${pathValue}/resources/js/modernizr.custom.13303.js"></script>
<script type='text/javascript' src="${pathValue}/resources/js/jquery.shockwave.js">
	/***********************************************
	 * Shockwave 3D slideshow script- © Dynamic Drive (www.dynamicdrive.com)
	 * This notice MUST stay intact for legal use
	 * Visit http://www.dynamicdrive.com/ for this script and 100s more.
	 ***********************************************/
</script>
<script type='text/javascript' src="${pathValue}/resources/js/jquery.shockwave.effects.js"></script>
<script type="text/javascript">
	var path2 = "${pathValue}";
	var imagesDataArray = [ //For demos, define a single set of images to be used in all of the demos below
	{
		src : path2 + '/resources/officeimages/DSC01589s.jpg',
		description : ''
	},  ];

	var imagesDataArray1 = [ //For demos, define a single set of images to be used in all of the demos below
	{
		src : path2 + '/resources/officeimages/lobby/DSC_7677s.jpg',
		description : ''
	} ];

	var imagesDataArray2 = [ //For demos, define a single set of images to be used in all of the demos below
			{
				src : path2 + '/resources/officeimages/event/16s.jpg',
				description : ''
			}

	];

	/*
	 var imagesDataArray3 = [ //For demos, define a single set of images to be used in all of the demos below
	 {
	 src: path2+'/resources/officeimages/YLN/City+Skyline+View+from+Rooftops.jpg',
	 description: ''
	 },
	 {
	 src: path2+'/resources/officeimages/YLN/YLN+event-1s.jpg',
	 description: ''
	 },
	 {
	 src: path2+'/resources/officeimages/YLN/YLN+event-2s.jpg',
	 description: ''
	 },
	 {
	 src: path2+'/resources/officeimages/YLN/YLN+event-3s.jpg',
	 description: ''
	 }
	 ]; */

	var imagesDataArray4 = [ //For demos, define a single set of images to be used in all of the demos below

	{
		src : path2 + '/resources/officeimages/wedding/IMG_0186.jpg',
		description : ''
	}

	];

	var imagesDataArray5 = [ //For demos, define a single set of images to be used in all of the demos below
	                       
		
		
         {
             src: path2+'/resources/officeimages/roof/image3.JPG',
             description: ''
          }

	];

	jQuery(function() {

		$('#unhookshow').shockwave(imagesDataArray, {
			'slider-type' : 'UnhookedSlider',
			'random-time-to-unhook' : 1500, // in ms
			'free-fall-time' : 150, // ms
			'autostart-slideshow' : false,
			'maximum-slideshow-cycles' : 1,
			'slideshow-delay' : 2000,
			'duration' : 100,
			'tiles-in-x' : 8,
			'tiles-in-y' : 8,
			'show-permanent-description' : false,
			'standard-control-buttons-area' : $('#unhookbuttons'),
			'viewport-dimension' : {
				width : 161,
				height : 107
			}
		});

		$('#unhookshow1').shockwave(imagesDataArray1, {
			'slider-type' : 'UnhookedSlider',
			'random-time-to-unhook' : 1500, // in ms
			'free-fall-time' : 150, // ms
			'autostart-slideshow' : false,
			'maximum-slideshow-cycles' : 1,
			'slideshow-delay' : 2000,
			'duration' : 100,
			'tiles-in-x' : 5,
			'tiles-in-y' : 5,
			'show-permanent-description' : false,
			'standard-control-buttons-area' : $('#unhookbuttons1'),
			'viewport-dimension' : {
				width : 161,
				height : 107
			}
		});

		$('#unhookshow2').shockwave(imagesDataArray2, {
			'slider-type' : 'UnhookedSlider',
			'random-time-to-unhook' : 1500, // in ms
			'free-fall-time' : 150, // ms
			'autostart-slideshow' : false,
			'maximum-slideshow-cycles' : 1,
			'slideshow-delay' : 2000,
			'duration' : 100,
			'tiles-in-x' : 5,
			'tiles-in-y' : 5,
			'show-permanent-description' : false,
			'standard-control-buttons-area' : $('#unhookbuttons2'),
			'viewport-dimension' : {
				width : 161,
				height : 107
			}
		});

		$('#unhookshow4').shockwave(imagesDataArray4, {
			'slider-type' : 'UnhookedSlider',
			'random-time-to-unhook' : 1500, // in ms
			'free-fall-time' : 150, // ms
			'autostart-slideshow' : false,
			'maximum-slideshow-cycles' : 1,
			'slideshow-delay' : 2000,
			'duration' : 100,
			'tiles-in-x' : 5,
			'tiles-in-y' : 5,
			'show-permanent-description' : false,
			'standard-control-buttons-area' : $('#unhookbuttons4'),
			'viewport-dimension' : {
				width : 161,
				height : 107
			}
		});

		$('#unhookshow5').shockwave(imagesDataArray5, {
			'slider-type' : 'UnhookedSlider',
			'random-time-to-unhook' : 1500, // in ms
			'free-fall-time' : 150, // ms
			'autostart-slideshow' : false,
			'maximum-slideshow-cycles' : 1,
			'slideshow-delay' : 2000,
			'duration' : 100,
			'tiles-in-x' : 5,
			'tiles-in-y' : 5,
			'show-permanent-description' : false,
			'standard-control-buttons-area' : $('#unhookbuttons5'),
			'viewport-dimension' : {
				width : 161,
				height : 107
			}
		});

	})
</script>
<br />
<div class="nav" style="width: 65% !important; float: left;">
	<b><a href="homePage.html" style="color: #0c3d70;" title="Home">Home</a> / Pictures</b>
</div>
<style>
.followblikn {
	text-align: center;
	float: left;
	margin-left: 23px;
	font-size: 16px;
	color: #015769;
}

.not-active {
	pointer-events: none;
	cursor: default;
}

.toggleLink {
	display: inline;
}
</style>
<a class="toggleLink" href="https://instagram.com/arielinternational" style="border-style: none; float: right;" target="_blank">
	<div class="sdf" style="height: 50px; width: 280px; float: right;">
		<img src="${pathValue}/resources/images/insta.png" style="margin-top: 0px; float: left; width: 45px;">
		<p class="followblikn" id="blinkThis" style="margin-top: 12px; margin-left: 5px;">Click here for Instagram pictures</p>
	</div>
</a>
<div class="para">
	<div class="header">PICTURES</div>
	</br>
	<table width="100%">
		<tr width="100%">
			<td width="20%">
				<div class="highslide-gallery">
					<a id="thumb1" href="${pathValue}/resources/officeimages/DSC01589.JPG" class="highslide" onclick="return hs.expand(this, { slideshowGroup: 1 } )">
						<div id='unhookshow'></div>
					</a>
					<div id='unhookbuttons'></div>
					<span class="heading" style="margin-left: 55px;">Building </span>
					<div class="highslide-caption">Ariel Ventures Office1</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/DSC01585.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 1 })"></a>
						<div class="highslide-caption">Ariel Ventures Office2</div>
						<a href="${pathValue}/resources/officeimages/DSC01584.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 1 })"></a>
						<div class="highslide-caption">Ariel Ventures Office3</div>
						<a href="${pathValue}/resources/officeimages/DSC01576.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 1 })"></a>
						<div class="highslide-caption">Ariel Ventures Office4</div>
						<a href="${pathValue}/resources/officeimages/DSC01578.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 1 })"></a>
						<div class="highslide-caption">Ariel Ventures Office5</div>
						<a href="${pathValue}/resources/officeimages/DSC01566.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 1 })"></a>
						<div class="highslide-caption">Ariel Ventures Office6</div>
						<a href="${pathValue}/resources/officeimages/DSC01567.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 1 })"></a>
						<div class="highslide-caption">Ariel Ventures Office7</div>
						<a href="${pathValue}/resources/officeimages/DSC01569.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 1 })"></a>
						<div class="highslide-caption">Ariel Ventures Office8</div>
						<a href="${pathValue}/resources/officeimages/DSC01870.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 1 })"></a>
						<div class="highslide-caption">Ariel Ventures Office9</div>
					</div>
				</div>
			</td>
			<td width="20%">
				<div class="highslide-gallery">
					<a id="thumb1" href="${pathValue}/resources/officeimages/lobby/DSC_7677.jpg" class="highslide" onclick="return hs.expand(this, { slideshowGroup: 2 } )">
						<div id='unhookshow1'></div>
					</a>
					<div id='unhookbuttons1'></div>
					<span class="heading" style="margin-left: 55px;">Lobby </span>
					<div class="highslide-caption"></div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/lobby/DSC_7678.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 2 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/lobby/DSC_7680.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 2 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/lobby/DSC_7681.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 2 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/lobby/DSC_7684.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 2 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/lobby/DSC_7685.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 2 })"></a>
						<div class="highslide-caption"></div>
					</div>
				</div>
			</td>
			<td width="20%">
				<div class="highslide-gallery">
					<a id="thumb1" href="${pathValue}/resources/officeimages/event/16.jpg" class="highslide" onclick="return hs.expand(this, { slideshowGroup: 3 } )">
						<div id='unhookshow2'></div>
					</a>
					<div id='unhookbuttons2'></div>
					<span class="heading" style="margin-left: 45px;">Event Center </span>
					<div class="highslide-caption"></div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/event/17.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/event/18.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						
						<a href="${pathValue}/resources/officeimages/event/IMG_7639.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/event/IMG_7640.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/event/IMG_7643.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/event/IMG_7645.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						
						
						
						
						<a href="${pathValue}/resources/officeimages/event/5.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/event/2.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/event/7.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/event/9.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/event/12.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/event/13.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/event/14.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/event/15.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/YLN/City+Skyline+View+from+Rooftop.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/YLN/YLN+event-1.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/YLN/YLN+event-2.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/YLN/YLN+event-3.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 1.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 2.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 3.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 4.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 5.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<%-- <a href="${pathValue}/resources/aicImages/New 6.jpg" class="highslide" 
		onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
	<div class="highslide-caption"></div> --%>
						<a href="${pathValue}/resources/aicImages/New 7.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 8.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 9.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 10.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 11.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 12.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 13.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 14.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 15.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 16.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 17.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 18.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 19.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 20.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 21.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 22.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 23.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 24.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 26.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 27.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 28.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/aicImages/New 29.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
						
						
						
						
						<div class="hidden-container">
							<a href="${pathValue}/resources/officeimages/roof/IMG_2011.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
							<div class="highslide-caption"></div>
							<div class="hidden-container">
								<a href="${pathValue}/resources/officeimages/roof/IMG_2012.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
								<div class="highslide-caption"></div>
								<a href="${pathValue}/resources/officeimages/roof/IMG_2023.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
								<div class="highslide-caption"></div>
							</div>
						</div>
						<a href="${pathValue}/resources/officeimages/event/image2.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 3 })"></a>
						<div class="highslide-caption"></div>
			</td>
			<td width="20%">
				<div class="highslide-gallery">
					<a id="thumb1" href="${pathValue}/resources/officeimages/wedding/IMG_0186.jpg" class="highslide" onclick="return hs.expand(this, { slideshowGroup: 5 } )"> <!--<img src="${pathValue}/resources/officeimages/YLN/event2.jpg" alt="Highslide JS"
		title="Click to enlarge" />-->
						<div id='unhookshow4'></div>
					</a>
					<div id='unhookbuttons4'></div>
					<span class="heading" style="margin-left: 40px;">Weddings </span>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_0175.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_0180.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_0187.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_2270.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_2285.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_2319.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_2320.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div> <%-- <div class="hidden-container">
    <a href="${pathValue}/resources/officeimages/wedding/IMG_3243.JPG" class="highslide" 
	onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
	<div class="highslide-caption"></div>
</div> --%>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/lobby entry.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_0038.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_0040.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_0100.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_0101.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_0152.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_0038.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/IMG_0040.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption"></div>
				</div>
				<div class="hidden-container">
					<a href="${pathValue}/resources/officeimages/wedding/267.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
					<div class="highslide-caption">0</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/wedding/270.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption">1</div>
						<a href="${pathValue}/resources/officeimages/wedding/333.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/379.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/380.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/381.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/382.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/383.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/384.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/379.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<!--       	<a href="${pathValue}/resources/officeimages/wedding/386.jpg" class="highslide" 
		onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
	<div class="highslide-caption"></div>-->
						<a href="${pathValue}/resources/officeimages/wedding/387.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<%-- <div class="highslide-caption"></div>
            <a href="${pathValue}/resources/officeimages/wedding/389.jpg" class="highslide" 
		onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
	<div class="highslide-caption"></div>
	<a href="${pathValue}/resources/officeimages/wedding/390.jpg" class="highslide" 
		onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
	<div class="highslide-caption"></div>
            <a href="${pathValue}/resources/officeimages/wedding/391.jpg" class="highslide" 
		onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
	<div class="highslide-caption"></div>

	<a href="${pathValue}/resources/officeimages/wedding/392.jpg" class="highslide" 
		onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
	<div class="highslide-caption"></div> --%>
						<a href="${pathValue}/resources/officeimages/wedding/393.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/394.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/395.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/396.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/397.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/398.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/399.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/400.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/401.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/402.jpg" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/403.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/404.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/405.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/406.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/407.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/408.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<%-- <a href="${pathValue}/resources/officeimages/wedding/409.JPG" class="highslide" 
		onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
	<div class="highslide-caption"></div> --%>
						<a href="${pathValue}/resources/officeimages/wedding/410.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/411.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/412.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
						<a href="${pathValue}/resources/officeimages/wedding/IMG_1437.JPG" class="highslide" onclick="return hs.expand(this,	{ thumbnailId: 'thumb1', slideshowGroup: 5 })"></a>
						<div class="highslide-caption"></div>
					</div>
				</div>
			</td>
			<td width="20%">
				<div class="highslide-gallery">
					<a id="thumb5" href="${pathValue}/resources/officeimages/roof/image3.JPG " class="highslide" onclick="return hs.expand(this, { slideshowGroup: 7 } )">
						<div id='unhookshow5'></div>
					</a>
					<div id='unhookbuttons5'></div>
					<span class="heading" style="margin-left: 50px;">Roof Top </span>
					<div class="highslide-caption"></div>
					<%-- <div class="hidden-container">
    <a href="${pathValue}/resources/officeimages/roof/IMG_2011.JPG" class="highslide" 
		onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
	<div class="highslide-caption"></div>
</div> --%>
					<%-- <div class="hidden-container">
    <a href="${pathValue}/resources/officeimages/roof/IMG_0005.jpg" class="highslide" 
		onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
	<div class="highslide-caption"></div>
</div> --%>

				<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/image4.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/image5.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_1665.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>



				<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/Rooftop skyline.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
							<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_3131.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_0186.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>

					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_0175.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_0180.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_0187.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_0100.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_0101.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_0152.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_0040.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_0005.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_0038.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
				
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_2011.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_2012.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_2023.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/josh&ann_Wedding_roof.jpg" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/rooftop1.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/rooftop2.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
					<div class="hidden-container">
						<a href="${pathValue}/resources/officeimages/roof/IMG_4421.JPG" class="highslide" onclick="return hs.expand(this, { thumbnailId: 'thumb5', slideshowGroup: 7 })"></a>
						<div class="highslide-caption"></div>
					</div>
				</div>
				</div>
			</td>
		</tr>
	</table>
</div>
<br />
<script>
function callMenu(){
	window.top.hidePopWin();
}
</script>
