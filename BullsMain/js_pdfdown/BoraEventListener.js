
/*onFocus*/
/*currentRowNo 와 currentRowValue 상수를 새로 수정하자.*/
function ActivateCell() {
	if(event == null || event.type != "focus") {
		return;
	}
	
	var ele = event.srcElement;
	
	var SheetNo = BoraScreen.getSheetNo(ele.id);

	if (parseInt(SheetNo) > 1) {
		var RowCnt = BoraScreen.getRowCnt(ele.id);
		BoraScreen.setScreenInfo(SheetNo, "currentRowCnt", RowCnt);
		//alert(BoraScreen.getScreenInfo(SheetNo,"currentRowCnt", RowCnt));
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
		if(BoraString.trim(hiddenField.value) == "" && BoraString.trim(source.text) == "") {
		} else {
			hiddenField.value = BoraString.trim(source.value);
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
	//alert('aa'+INQUIREMODE);
	if(INQUIREMODE) {
		return;
	}
	
	var source = event.srcElement;
	//alert(source.meta_id + " " + source.type + " " + event.propertyName);
				//alert('aa1'+event);
	////if((event.propertyName == "value" || event.propertyName == "checked")) {
		//SheetHandler.updateRowStatus(SheetHandler.getCurrentRowIndex());
		
		if (!FieldController.isFormTagChanged(source)) return;
		
		var metaId = source.id.split("_");
		
		var SheetNo = BoraString.Replace(metaId[0], "S","");
		var EventRowCnt = BoraString.Replace(metaId[1], "TROW","");
		
		if (source.name != "BORA_MODE" && source.name != "BORA_CONFIRM" && source.name != "BORA_SER"){

			var mode = BoraF.getDetailValue(SheetNo, EventRowCnt, "BORA_MODE");
			var eleId = BoraF.getStringId(SheetNo, EventRowCnt, "BORA_MODE");
			var ele = document.getElementById(eleId); 
			
			var eleConfirmId = BoraF.getStringId(SheetNo, EventRowCnt, "BORA_CONFIRM");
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
				
				var ele = document.getElementById(BoraF.getStringId(SheetNo, EventRowCnt, meta.ComBoValue)); 
				FieldController.setFieldValue(ele, source.options[source.selectedIndex].text, "edit");
				
			}
		}	
	
			
	////}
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
	var SheetNo = BoraScreen.getSheetNo(ele.id);
	var RowCnt = BoraScreen.getRowCnt(ele.id);
	
	var currentRowIndex = BoraScreen.getRowCnt(ele.id);
	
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
	
		var me = BoraScreen.getAction();
	
		ddUrl = BoraString.Replace(me, ".asp", "" ) + "_Dic.asp?event=V"; 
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
		
		//document.frames['result'].window.location.href = BoraEncode(ddUrl);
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
	
//alert(eSrc);	
	//마스터를 찾지 않는 이유는 조회시트에 모두 포함 해서 조회해야 하기 때문이다
	//alert(eSrc.id + " " + eSrc.name + eSrc.outerText);

	var record_counter = BoraScreen.getScreenInfo(1, "record_counter");
	var column_counter = BoraScreen.getScreenInfo(1, "column_counter");

	var BeforeKeyList = "";
	var BeforeKeyDBList = "";
	var BeforeKeyValue = "";
		
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		
		if (meta.isSearchKey == "y") {
			var ele = document.getElementById(BoraF.getStringId(1, 1, meta.name)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (meta.input_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");
			
			BeforeKeyList += "^" + meta.name + "|" + fldvalue;	
			
		}	
	}				
//alert('jump1');		
	var SearchKeyList = "";
	var SearchKeyDBList = "";
	var SearchKeyValue = "";
		
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		var metaname = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('name');
		var metaisPK = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isPK');
		var metainput_type = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('input_type');
		
		if (metaisPK == "y") {
			var ele = document.getElementById(BoraF.getStringId(1, 1, metaname)); 

			var fldvalue = FieldController.getFieldValue(ele);
			
			if (metainput_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");
			
			SearchKeyList += "^" + metaname + "|" + fldvalue;	
		}	
	}				
	
	//var SearchKeyList = "";
//alert('jump2');		
	var SheetNo = BoraScreen.getSheetNo(eSrc.id);
	var RowCnt = BoraScreen.getRowCnt(eSrc.id);
	
	if (SheetNo == "" || RowCnt == "") return;
	
	var record_counter = BoraScreen.getScreenInfo(SheetNo, "record_counter");
	var column_counter = BoraScreen.getScreenInfo(SheetNo, "column_counter");
	
	var current_page = BoraScreen.getScreenInfo(SheetNo, "current_page");
	if (parseInt(current_page) >= 1) BeforeKeyList += "^BoraCurrentPage|" + current_page;
	
	BeforeKeyList += "^";
	
	if (SystemAlertDisplay) alert(BeforeKeyList);
	
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + SheetNo + "_column_info_" + kk);
		var metaisSearchKey = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isSearchKey');
		var metaname = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('name');
		var metainput_type = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('input_type');
		//alert(metaname+':'+metaisSearchKey);
		if (metaisSearchKey == "y") {
			//alert(BoraF.getStringId(SheetNo, RowCnt, metaname));
			var ele = document.getElementById(BoraF.getStringId(SheetNo, RowCnt, metaname)); 
			var fldvalue = FieldController.getFieldValue(ele);

			if (metainput_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");

			SearchKeyList += "^" + metaname + "|" + fldvalue;	
			//alert('aa'+SearchKeyList);
			
		}	
	}				

	/*	 
	if (SearchKeyList == ""){
		alert("조회 조건이 없습니다");
		return;
	}
	*/
//alert('jump3');		
	SearchKeyList += "^BoraConditionYN|Y";;
	SearchKeyList += "^";
	
	if (SystemAlertDisplay) alert(SearchKeyList);
	
	var JumpId = "";
	
	var ddCondition = RowJumpChange(event.srcElement.name);
	
//alert('jump4'+ddCondition);			
	if(ddCondition) {
		
		JumpId = ddCondition.getDataDictionaryId();	
		
		for(var kk = 0; kk < ddCondition.paras.length; kk++) {
			var changefield = ddCondition.paras[kk].split("|");
			
			SearchKeyList = BoraString.Replace(SearchKeyList.toString(), changefield[0] , changefield[1]);
			
			if (SystemAlertDisplay) alert(SearchKeyList);
		
		}
	}

	var metameta = document.getElementById(eSrc.id).getAttribute('meta_id');

	//alert('metaJump'+metameta);

	if (JumpId == "" && metameta != null){
		var metaJump = document.getElementById(metameta).getAttribute('Jump'); 
	//alert('metaJump1'+metaJump);
		if (metaJump != null && metaJump != ""){
			JumpId = metaJump;
		}
	}	
	
	if (JumpId != ""){
		var me = BoraScreen.getAction();
		
		sender.target ="_self";
		
		sender.screenSeq.value = "";
		sender.func.value = "";
		sender.masterData.value = "";
		sender.BoraSDef.value = SheetNo;
		sender.BoraFunc.value = "Jump";
		sender.initCondition.value = SearchKeyList;
		sender.BoraBeforeCondition.value = BeforeKeyList;
		sender.event.value = "";
		sender.BoraBeforePgm.value = me;
		sender.action =  JumpId + ".asp";
		sender.submit();
	}				
		
	
	/*	
	var me = BoraScreen.getAction();
	
	sender.target ="_self";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.BoraSDef.value = SheetNo;
	sender.BoraFunc.value = "Jump";
	sender.initCondition.value = SearchKeyList;
	sender.event.value = "";
	sender.BoraPgm.value = me;
	sender.action =  + ".asp";
	sender.submit();
	*/
	
}
