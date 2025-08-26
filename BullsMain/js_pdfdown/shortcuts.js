// 팝업 종료
shortcut.add("esc", function(){
	var objPopup = $("[id^=dynamicLayerID_]");
	if(objPopup.size() != 0){		
		closeLayerPopup(objPopup.last());
	}
})
