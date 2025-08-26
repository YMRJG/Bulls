function logout(){
	var ts = timestamp();
	sessionStorage.clear();
	location.href="/logout.asp";
}

function setup(){
	if($("#setupLayer:hidden").length == 0){
		$("#autoIdSetupLayer").hide();
		$("#scheduleCtrModuleLayer").hide();
	}
	$("#setupLayer").toggle(500);
}
$("document").ready(function(){
	if("MK_TEST"=="MK_EMP"){
		$(".mkAdmin").remove();
	}else{
		$(".mkAdmin").show();
	}
	
	// 메뉴 on off	
	$("#leftToggleOn").click(function(){
		$(this).hide();
		$("#leftToggleOff").show();
		$("#leftToggle").hide();
		$(".contents").css("margin-left", "0px");
	});
	
	$("#leftToggleOff").click(function(){
		$(this).hide();
		$("#leftToggleOn").show();
		$("#leftToggle").show();
		$(".contents").css("margin-left", "216px");
	});


});

function tutorialClear(){
	openLayerPopup("/erpweb/united/tutorialClear.apro", "");
}
