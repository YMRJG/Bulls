function FieldEventHandler() {}
FieldEventHandler.onFocusGained = function() {
	var object = event.srcElement;
	if(FieldController.isReadOnly(object)) {
	} 
	else {
		var dataType = FieldController.getColumnInfoAttr(object, "input_type");
		var value = ValueController.getNotFormattedValue(object.value, dataType);
		
		if(ValueController.validateValue(value, dataType, FieldController.getAdditionalCondition(object,dataType)) == 1) {
			object.value = value;
		} else {
			object.value = value;
			
		}
		
		if(object.type != "select-one" && object.tagName != "TEXTAREA" ) object.select();
		
		//object.select();
		//object.style.backgroundColor = fieldClickColor;
	}
}
/*
FieldEventHandler.onFocusLost = function() {
	var object = event.srcElement;
	if(FieldController.isReadOnly(object)) {
	} else {
*/	
FieldEventHandler.onFocusLost = function() {
	var object = event.srcElement;
	if(FieldController.isReadOnly(object)) {
		
		return;
		/* 왜 있는지 확인해야 할꺼 같다..... */
		/*
		if(object.id.charAt(0) == 'm') {
			object.style.backgroundColor = "#FFFFFF";
		} else {
			object.style.backgroundColor = "transparent";
		}
		*/
	} 
		
		
			
	var dataType = FieldController.getColumnInfoAttr(object, "input_type");
	var additionalCondition = FieldController.getAdditionalCondition(object, dataType);
	switch(ValueController.validateValue(ValueController.getNotFormattedValue(object.value, dataType), dataType, additionalCondition)) {
		case 1 :
			//alert("FieldEventHandler.onFocusLost");
			if(dataType == "textarea") {
				object.value = ValueController.getFormattedValue(object.value, dataType, additionalCondition);
			} else {
				object.value = ValueController.getFormattedValue(object.value, dataType, additionalCondition);
			}
			/* 2003-11-06 맨 앞의 space 못들어가게			
			if(typeof(eval("ValueController.maskPattern." + ValueController.dataTypeMapping(dataType))) != "undefined") {
				object.value = ValueController.getFormattedValue(object.value, dataType, additionalCondition);
				break;
			} else {
				break;
			}
			*/
		case 2 :
			break;
		case 3 :
			object.value = "";
			break;
	}
	
	if(object.id.charAt(0) == 'm') {
		object.style.backgroundColor = "#FFFFFF";
	} else {
		object.style.backgroundColor = "transparent";
	}
	
	var metaid = object.meta_id;
	var meta = document.getElementById(metaid);
	
	if (meta == null) return;
	
	var SheetNo = PayScreen.getSheetNo(object.id);
	
	if (SheetNo != 1){
		var RowCnt = PayScreen.getRowCnt(object.id);
		var editable_end = PayScreen.getScreenInfo(SheetNo, "editable_end");
		
		var PayMode = PayF.getDetailValue(SheetNo, RowCnt, "Pay_MODE");
		
		if (PayMode == STATUS_INSERT && editable_end == meta.name){ 
			ele = document.getElementById(PayF.getStringId(SheetNo, parseInt(RowCnt) + 1, meta.name));
			if (ele == null) PayTable.RowInsertMain(SheetNo);
			
			return;
		}
		
	}
	
	var LastTabIndex = PayScreen.getScreenInfo(SheetNo, "LastTabIndex");
	
	/*
	if (parseInt(LastTabIndex) == object.tabIndex){
		var FirstTabIndexId = PayScreen.getScreenInfo(SheetNo, "FirstTabIndexId");
		var Firstele = document.getElementById(FirstTabIndexId);
		
		//alert(FirstTabIndexId);
		
		Firstele.focus();
	}
	*/
	
}

FieldEventHandler.getKeyJudge = function(dataType, flag) {
	if(dataType == "number")  {
		return IntegerJudge;
	} else if(dataType == "amount") {
		return FloatJudge;
	} else if(dataType == "date") {
		return DateJudge;
	} else if(dataType == "jumin") {
		return RegisterNoJudge;
	} else if(dataType == "biz_no") {
		return BizRegisterNoJudge;
	} else if(dataType == "zip_code") {
		return ZipNoJudge;
	} else if(dataType == "code") {
		CodeJudge.setIsNumber(flag);
		return CodeJudge;
	} else {
		TextJudge.setIsNumber(flag);
		return TextJudge;
	}
}
FieldEventHandler.onKeyPressed = function() {
	var object = event.srcElement;
	var dataType = FieldController.getColumnInfoAttr(object, "input_type");
	var isNumber = FieldController.getColumnInfoAttr(object, "isNumber");
	var flag = this.getKeyJudge(dataType, isNumber).judgeKeyCode(event.keyCode);
	if(!flag) {
		event.keyCode = 0;
	}
	if(!allowLowerCase) {
		if(event.keyCode >=97 && event.keyCode <=122) {
			event.keyCode = event.keyCode - 32;
		}
	}
}