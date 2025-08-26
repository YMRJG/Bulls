
/*onFocus*/
/*currentRowNo 와 currentRowValue 상수를 새로 수정하자.*/
function ActivateCell() {
	if(event == null || event.type != "focus") {
		return;
	}
	
	var ele = event.srcElement;
	
	var SheetNo = PayScreen.getSheetNo(ele.id);
	
	if (parseInt(SheetNo) > 1) {
		var RowCnt = PayScreen.getRowCnt(ele.id);
		PayScreen.setScreenInfo(SheetNo, "currentRowCnt", RowCnt);
		//alert(PayScreen.getScreenInfo(SheetNo,"currentRowCnt"));
	}
	
	/* 보관
	if(isDetailField(event.srcElement)) {
		var rowIndex = event.srcElement.id.split(d_row_sep)[1];
		var rowNo = SheetHandler.getRowStatus(rowIndex);
		ScreenManager.setScreenInfo("currentRowValue", rowIndex);	//폼객체생성시 부여된 행번호[ rowno which is given when form object is created ]
		ScreenManager.setScreenInfo("currentRowNo", rowNo);	// 시트 status 의 실제 행번호 [practical rowno of sheet status]
	}
	*/
	
	FieldEventHandler.onFocusGained();
}
/*onblur*/
function CheckMask()  {
	FieldEventHandler.onFocusLost();
	var source = event.srcElement;
	//if(isDetailField(source)) SheetHandler.updateRowStatus(SheetHandler.getCurrentRowIndex());
}

function HtmlEditorFocusLost() {
	var source = event.srcElement;
	var hiddenField = source.nextSibling;
	try {
		if(PayString.trim(hiddenField.value) == "" && PayString.trim(source.text) == "") {
		} else {
			hiddenField.value = PayString.trim(source.value);
		}
		
	} catch(e) {
		return;
	}
}

/*onkeypress*/
function CharNotAllowed() {
	FieldEventHandler.onKeyPressed();
}
/*onpaste*/
function fnPaste() {
	
	//if(!allowLowerCase || FieldController.getColumnInfoAttr(event.srcElement, "input_type") == "code") {
	if(!allowLowerCase) {
		window.clipboardData.setData("Text",window.clipboardData.getData("Text").toUpperCase());
	}
	var object = event.srcElement;
	var dataType = FieldController.getColumnInfoAttr(object, "input_type");
	var isNumber = FieldController.getColumnInfoAttr(object, "isNumber");
	var notAllowList = FieldEventHandler.getKeyJudge(dataType, isNumber).getNotAllowed();
	var clipboardData = window.clipboardData.getData("Text");
	for(var ii = 0 ; ii < notAllowList.length ; ii++) {
		//alert(String.fromCharCode(notAllowList[ii]));
		clipboardData = clipboardData.replace(String.fromCharCode(notAllowList[ii]), " ");
	}
	
	object.innerText = window.clipboardData.setData("Text",clipboardData);
}

/*from onpropertychange*/
//function CheckValueChanged() {
//	if(INQUIREMODE) {
//		return;
//	}
//	var source = event.srcElement;
//	if((event.propertyName == "value" || event.propertyName == "checked") && isDetailField(source)) {
//		SheetHandler.updateRowStatus(SheetHandler.getCurrentRowIndex());
//	}
//}

/*from onpropertychange*/
function CheckValueChanged() {
	if(INQUIREMODE) {
		return;
	}
	
	var source = event.srcElement;
	//alert(source.meta_id + " " + source.type + " " + event.propertyName);
	
	if((event.propertyName == "value" || event.propertyName == "checked")) {
		//SheetHandler.updateRowStatus(SheetHandler.getCurrentRowIndex());
		
		if (!FieldController.isFormTagChanged(source)) return;
		
		var metaId = source.id.split("_");
		
		var SheetNo = PayString.Replace(metaId[0], "S","");
		var EventRowCnt = PayString.Replace(metaId[1], "TROW","");
		
		if (source.name != "Pay_MODE" && source.name != "Pay_CONFIRM" && source.name != "Pay_SER"){
			
			var mode = PayF.getDetailValue(SheetNo, EventRowCnt, "Pay_MODE");
			var eleId = PayF.getStringId(SheetNo, EventRowCnt, "Pay_MODE");
			var ele = document.getElementById(eleId); 
			
			var eleConfirmId = PayF.getStringId(SheetNo, EventRowCnt, "Pay_CONFIRM");
			var eleConfirm = document.getElementById(eleConfirmId); 
			
			FieldController.setFieldValue(eleConfirm, "Y", "create");
			
			//alert(mode);
			if (mode == ""){
				FieldController.setFieldValue(ele, STATUS_INSERT, "create");
			}
			else if (mode == STATUS_NORMAL){ 	
				FieldController.setFieldValue(ele, STATUS_UPDATE, "create");
			}
			
			var meta = document.getElementById(source.meta_id); 
			if (meta.ComBoValue != null && meta.ComBoValue != "undefine" && meta.ComBoValue != ""  && source.type == "select-one"){
			//if (source.type == "select-one"){	
				//alert(source.options[source.selectedIndex].text);
				
				var ele = document.getElementById(PayF.getStringId(SheetNo, EventRowCnt, meta.ComBoValue)); 
				FieldController.setFieldValue(ele, source.options[source.selectedIndex].text, "edit");
				
			}
		}	
	
			
	}
}


/*onpropertychange*/
function fnRowCheckChanged() {
	if(INQUIREMODE) return;
	try {
		if(event.propertyName == "checked") {
			var rowIndex = parseInt(event.srcElement.id.split(d_row_sep)[1]);
			rowCheckChanged(rowIndex);
		}
	} catch(e) {
		//alert(e.description);
	}
}
/*onpropertychange*/
function fnRowStatusChanged() {
	if(INQUIREMODE) return;
	try {
		if(event.propertyName == "innerHTML") {
			var rowIndex = parseInt(event.srcElement.id.split(d_row_sep)[1]);
			rowStatusChanged(rowIndex);
		}
	} catch(e) {
		//alert(e.description);
	}
}
/*ondblclick, onkeydown*/
function ShortCut(type) {
	if(event.type == 'keydown') {
//		alert(isKeyCode(2, event.keyCode)) ;
//		alert(event.keyCode) ;
		if(type == 1) {
			//if((event.keyCode == 13 || event.keyCode == 113) && !event.srcElement.readOnly) {//F2 Click
			if(isKeyCode(1, event.keyCode) && !event.srcElement.readOnly) {//F2 Click
				OpenDataDic(event.srcElement.name);
			}
		} else if(type == 2) {  //calculator
			if(isKeyCode(2, event.keyCode) && !event.srcElement.readOnly) { //F7 Click
				window.showModalDialog("standard/calculator.html",event.srcElement,"dialogWidth:215px; dialogHeight: 200px; dialogTop: px; dialogLeft: px; edge: Sunken; center: Yes; help: No; resizable:No ; status:No ; scroll:no ");
			}
		} else if(type == 3) {  //calendar
			if(isKeyCode(3, event.keyCode) && !event.srcElement.readOnly) {//F8 Click
				window.showModalDialog("standard/calendar.html",event.srcElement,"dialogWidth:225px; dialogHeight: 210px; dialogTop: px; dialogLeft: px; edge: Sunken; center: Yes; help: No; resizable:No ; status:No ; scroll:no ");
			}
		}
	} else if(event.type == 'dblclick' || event.type == 'onclick' ) {
		if(type == 1) {
			if(!event.srcElement.readOnly) {//F2 Click
				OpenDataDic(event.srcElement.name);
			}
		}
	}
}

/*onchange*/
function validateDisplay() {
	
	var ddCondition = dataViewerSet(event.srcElement.name);
	var ele = event.srcElement;
	var SheetNo = PayScreen.getSheetNo(ele.id);
	var RowCnt = PayScreen.getRowCnt(ele.id);
	
	var currentRowIndex = PayScreen.getRowCnt(ele.id);
	
	if(ddCondition == null || typeof(ddCondition) == "undefined") {
		return;
	}

	if(ddCondition == null || typeof(ddCondition) == "undefined") {
		/*onchange가 발생하지 않을 수도 있다..*/
		alert("dataview not found in validateDisplay ");
		FieldController.setFieldValue(event.srcElement, "", "edit");
		return;
	}

	var dataType = FieldController.getColumnInfoAttr(event.srcElement, "input_type");
	var vv = FieldController.getNotFormattedValue(event.srcElement);
	var isValid = dataType == "date" ? ValueController.validateValue(vv, dataType, FieldController.getAdditionalCondition(event.srcElement,dataType)) == 1 : true;
	
	if(vv == "" || !isValid) {
		var ddMappings = ddCondition.getMappingPacket();
		var resultArray = new Object();
		codeValidate(event.srcElement.id, ddMappings, resultArray);
		
		return;
	} 
	else {
		
		var CurrentField = ddCondition.getCurrentField();
	
		if (CurrentField == "undefine" || CurrentField == "" || CurrentField == null){
			alert("Current field Not Defined..");
			return;
		}	
		
		var condition = ddCondition.getConditions();
		var query = ddCondition.getQuerys();
		var meta = document.getElementById(event.srcElement.meta_id);
		var dum = (meta.input_type == "amount") ? "" : "'";
		
		var CurrentFieldInfo = (vv == "") ? "" : CurrentField + "|" + dum + vv + dum; 
	
		var SecondField = ddCondition.getSecondField();
	
		var ddUrl ="";
		
		var ddMappings = ddCondition.getMappingPacket();
			
		var ParaInfo = ddCondition.getParas();
		var SortInfo = ddCondition.getSorts();
		var OwnerId = event.srcElement.id;
		var validateType = meta.validateType;
	
		var me = PayScreen.getAction();
	
		ddUrl = PayString.Replace(me, ".asp", "" ) + "_Dic.asp?event=V"; 
		ddUrl += "&CurrentFieldInfo="+ CurrentFieldInfo;
		ddUrl += "&SecondFieldInfo="+ SecondField;
		ddUrl += "&dataViewerID="+ ddCondition.getDataDictionaryId();
		ddUrl += "&formCondition="+ condition;
		ddUrl += "&formQuery=" + query;	
		ddUrl += "&MappingInfo="+ ddMappings;
		ddUrl += "&ParaInfo="+ ParaInfo;
		ddUrl += "&SortInfo="+ SortInfo;
		ddUrl += "&OwnerId="+ OwnerId;
		ddUrl += "&validateType="+ validateType;
		
		window.m_source = ddUrl;

		//alert(ddUrl);
		
		//document.frames['result'].window.location.href = PayEncode(ddUrl);
		document.frames['result'].window.location.href = ddUrl;
		
		//var returnValue = window.showModalDialog(ddUrl,window,"dialogWidth:10px; dialogHeight: 10px; dialogTop:4000px; dialogLeft: 2000px; edge: Sunken; center: Yes; help: No; resizable:Yes ; status:No ; scroll:no ");
		
	}
}

function RowJumpChange(fieldName) {
	
	return false;
}


function beforeRowJumpClick() {
	return true;
}

function RowJumpClick()  
{
	if(!beforeRowJumpClick()) return;
	
	var eSrc = window.event.srcElement;
	
	
	//마스터를 찾지 않는 이유는 조회시트에 모두 포함 해서 조회해야 하기 때문이다
	//alert(eSrc.id + " " + eSrc.name + eSrc.outerText);

	var record_counter = PayScreen.getScreenInfo(1, "record_counter");
	var column_counter = PayScreen.getScreenInfo(1, "column_counter");

	var BeforeKeyList = "";
	var BeforeKeyDBList = "";
	var BeforeKeyValue = "";
		
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		
		if (meta.isSearchKey == "y") {
			var ele = document.getElementById(PayF.getStringId(1, 1, meta.name)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (meta.input_type == "amount" )  fldvalue = PayString.Replace(fldvalue.toString(),",","");
			
			BeforeKeyList += "^" + meta.name + "|" + fldvalue;	
			
		}	
	}				
	
	var SearchKeyList = "";
	var SearchKeyDBList = "";
	var SearchKeyValue = "";
		
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		
		if (meta.isPK == "y") {
			var ele = document.getElementById(PayF.getStringId(1, 1, meta.name)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (meta.input_type == "amount" )  fldvalue = PayString.Replace(fldvalue.toString(),",","");
			
			SearchKeyList += "^" + meta.name + "|" + fldvalue;	
			
		}	
	}				
	
	//var SearchKeyList = "";
	
	var SheetNo = PayScreen.getSheetNo(eSrc.id);
	var RowCnt = PayScreen.getRowCnt(eSrc.id);
	
	if (SheetNo == "" || RowCnt == "") return;
	
	var record_counter = PayScreen.getScreenInfo(SheetNo, "record_counter");
	var column_counter = PayScreen.getScreenInfo(SheetNo, "column_counter");
	
	var current_page = PayScreen.getScreenInfo(SheetNo, "current_page");
	if (parseInt(current_page) >= 1) BeforeKeyList += "^PayCurrentPage|" + current_page;
	
	BeforeKeyList += "^";
	
	if (SystemAlertDisplay) alert(BeforeKeyList);
	
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + SheetNo + "_column_info_" + kk);
		
		if (meta.isSearchKey == "y") {
			var ele = document.getElementById(PayF.getStringId(SheetNo, RowCnt, meta.name)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (meta.input_type == "amount" )  fldvalue = PayString.Replace(fldvalue.toString(),",","");
			
			SearchKeyList += "^" + meta.name + "|" + fldvalue;	
			
		}	
	}				

	/*	 
	if (SearchKeyList == ""){
		alert("조회 조건이 없습니다");
		return;
	}
	*/
	
	SearchKeyList += "^PayConditionYN|Y";;
	SearchKeyList += "^";
	
	if (SystemAlertDisplay) alert(SearchKeyList);
	
	var JumpId = "";
	
	var ddCondition = RowJumpChange(event.srcElement.name);
	
	if(ddCondition) {
		
		JumpId = ddCondition.getDataDictionaryId();	
		
		for(var kk = 0; kk < ddCondition.paras.length; kk++) {
			var changefield = ddCondition.paras[kk].split("|");
			
			SearchKeyList = PayString.Replace(SearchKeyList.toString(), changefield[0] , changefield[1]);
			
			if (SystemAlertDisplay) alert(SearchKeyList);
		
		}
	}
	
	if (JumpId == "" && eSrc.meta_id != null){
		var meta = document.getElementById(eSrc.meta_id); 
	
		if (meta.Jump != null && meta.Jump != ""){
			JumpId = meta.Jump;
		}
	}	
	
		
	if (JumpId != ""){
		var me = PayScreen.getAction();
		
		sender.target ="_self";
		
		sender.screenSeq.value = "";
		sender.func.value = "";
		sender.masterData.value = "";
		sender.PaySDef.value = SheetNo;
		sender.PayFunc.value = "Jump";
		sender.initCondition.value = SearchKeyList;
		sender.PayBeforeCondition.value = BeforeKeyList;
		sender.event.value = "";
		sender.PayBeforePgm.value = me;
		sender.action =  JumpId + ".asp";
		sender.submit();
	}				
		
	
	/*	
	var me = PayScreen.getAction();
	
	sender.target ="_self";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.PaySDef.value = SheetNo;
	sender.PayFunc.value = "Jump";
	sender.initCondition.value = SearchKeyList;
	sender.event.value = "";
	sender.PayPgm.value = me;
	sender.action =  + ".asp";
	sender.submit();
	*/
	
}
