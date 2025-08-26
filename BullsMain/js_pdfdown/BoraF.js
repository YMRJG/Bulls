
function BoraDate() {}
BoraDate.splitDate = function(dateString) {
	if(dateString.length == 10 || dateString.length == 7) {
		return dateString.split(DATE_SEPARATOR);
	} else if(dateString.length == 8) {
		return new Array(dateString.substring(0, 4),dateString.substring(4, 6), dateString.substring(6,8));
	} else if(dateString.length == 6) {
		return new Array(dateString.substring(0, 4),dateString.substring(4, 6));
	}
}

BoraDate.addMonth = function(dateString, addValue) {
	var val = this.splitDate(dateString);
	var totalMonth = eval(val[0]) * 12 + eval(val[1]) + addValue;
	val[1] = totalMonth % 12;
	val[0] = String(parseInt(totalMonth / 12));
	if(val[1] == 0) {
		val[1] = 12;
		val[0] = val[0] - 1;
	} 
	val[1] = val[1] > 9 ? String(val[1]) : "0" + String(val[1]);
	totalMonth = val[0] + val[1] + ((val.length > 2) ? (val[2]) : "");
	if(ValueController.validateDate(totalMonth.replace(new RegExp(DATE_SEPARATOR, "g"),""))) {
		return totalMonth;
	} else {
		return this.lastDay(totalMonth);
	}
}

BoraDate.addDate = function(date, type, value) {
	if(type == 'year') {
		date.setYear(date.getFullYear() + value);
	} else if(type == 'month') {
		var totalMonth = date.getFullYear() * 12 + date.getMonth();
		totalMonth = totalMonth + value;
		date.setYear(Math.floor(totalMonth / 12));
		date.setMonth(totalMonth % 12);
	} else if(type == 'date') {
		date.setTime(date.getTime() + 86400000 * value);
	}
	return date;
}

BoraDate.betweenDate = function(dateFrom, dateTo, type, dif) {
	if(dateFrom > dateTo) return false;
	return this.addDate(dateFrom, type, dif) >= dateTo;
}

BoraDate.makeDate = function(value, type) {
	if(!value || value == "") return false;
	if(type == "yyyymmdd" || type == "1") {
		ValueController.maskPattern.date.yyyymmdd[0].test(value);
		return new Date(parseInt(RegExp.$1, 10), parseInt(RegExp.$2, 10) - 1, parseInt(RegExp.$3, 10));
	} else if(type == "yyyymm" || type == "2") {
		ValueController.maskPattern.date.yyyymm[0].test(value);
		return new Date(parseInt(RegExp.$1, 10), parseInt(RegExp.$2, 10) - 1, 1);
	} else if(type == "yyyy" || type == "3") {
		ValueController.maskPattern.date.yyyymm[0].test(value);
		return new Date(parseInt(RegExp.$1, 10), 0, 1);
	} else {
		return false;
	}

}
/*
BoraDate.betweenDateField = function(fromName, toName, type, dif) {
	var fromDate = this.makeDate(UDF.getValue(fromName), FieldController.getColumnInfoAttr(UDF.getField(fromName), "date_type"));
	var toDate = this.makeDate(UDF.getValue(toName), FieldController.getColumnInfoAttr(UDF.getField(toName), "date_type"));
	if(!fromDate || !toDate) return false;
	if(fromDate > toDate) {
		MessageHandler.showMessage("CM85", new Array(UDF.getField(fromName).title, dif));
		return false;
	}
	var flag = this.betweenDate(fromDate, toDate, type, dif);
	if(!flag) {
		if(type == "year") {
			MessageHandler.showMessage("CM82", new Array(UDF.getField(fromName).title, dif));
		} else if(type == "month") {
			MessageHandler.showMessage("CM83", new Array(UDF.getField(fromName).title, dif));
		} else if(type == "date") {
			MessageHandler.showMessage("CM84", new Array(UDF.getField(fromName).title, dif));
		}
	}
	return flag;
}
*/
BoraDate.lastDay = function(dateString) {
	var val = this.splitDate(dateString);
	if(dateString.length == 4) return dateString + "1231";
	var firstDay = this.addMonth(val[0] + DATE_SEPARATOR + val[1] + DATE_SEPARATOR + "01", 1);
	val = this.splitDate(firstDay);
	firstDay = new Date((val[0] + DATE_SEPARATOR+ val[1] + DATE_SEPARATOR + val[2]).replace(new RegExp(DATE_SEPARATOR, "g"),"/"));
	firstDay.setTime(firstDay.getTime() - 86400000);
	return String(firstDay.getFullYear()) + BoraString.format(String(firstDay.getMonth() + 1), 2) + BoraString.format(String(firstDay.getDate()), 2);
}
BoraDate.firstDay = function(dateString) {
	if (dateString == null || dateString == "") return null;
	var val = this.splitDate(dateString);
	if(dateString.length == 4) return dateString + "0101";
	return val[0] + val[1] + "01";
}

function fnReplaceString(ss, regs, rs ){

   var re = new RegExp(regs,"ig");
   
   r = ss.replace(re, rs);     
   
   return(r);                   
}

function fnaddDataToArray(obj, value) {
	obj[obj.length] = value;
}

function move() {
	if(event.srcElement && event.srcElement.tagName == "TEXTAREA") {
 	} else if(isTabKey(event.keyCode)) {
  		event.keyCode = 9;
 	}
}


function initializeScreen() {
	
	INQUIREMODE = true;
	
	BoraScreen.initializeScreenInfo();
	
	//ScreenFieldCheck();
	
	setPKList();
	//setPKReadOnly();
	
	setScreenDefaultValue();  
	setFirstFieldFocus();
	
	INQUIREMODE = false;
	
	afterinitializeScreen();
	
	/*
	setPKList();
	setSeqCodeList();
	var initCondition = null;
	try {
		initCondition = setInitSearchCondition();
	} catch(e) {}
	setPageMeta( "", "" );
	MessageHandler.showMessage("CM49", null, "STATUS");
	ToolbarHandler.setAllButtonAccessibility( true );
	afterTemplateInit();
	
	setFirstFieldFocus();
	if (initCondition != null) sendSearchPacket(initCondition, "RM01");
	else {
	}
	
	*/
}

function afterinitializeScreen() {

	return true;
		
}	

function ScreenFieldCheck()  
{

	var screenList = document.getElementsByTagName("screen");
	var screenListCnt = screenList.length;
		
	for(var ii = 1; ii <= screenListCnt; ii++) {
		
		var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
		var column_counter = BoraScreen.getScreenInfo(ii, "column_counter");
		
		for(var jj = 1; jj <= record_counter ; jj++) {
			
			for(var kk = 0; kk < column_counter; kk++) {
				
		var meta = document.getElementById("S" + ii + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSave');
				var eleId = BoraF.getStringId(ii, jj, metaname);
				//alert(column_counter + " " + kk + " " + metaname + " " + eleId);
				
				
				//alert(eleId);
				//var ele = document.getElementById(eleId);
				
				//if (ele == null || ele == "undefine"){
					
				//	alert("No Data field in ASP -> " & eleId);
					
				//	return false;
				//}
							
			}
		}		
	}
	
	return true;
	
}

function setPKList() {

	//alert("setPKList");
	
	var screenList = document.getElementsByTagName("screen");
	var LastTabIndex = 0;
	var FirstTabIndexId ="";
	
	for(var ii = 1; ii <= screenList.length; ii++) {
		
		var pkList = new Array();
		var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
		var column_counter = BoraScreen.getScreenInfo(ii, "column_counter");

		
		BoraScreen.setScreenInfo(ii, "currentRowCnt", record_counter);
		
		for(var jj = 1; jj <= record_counter; jj++) {
			
			var BoraMode = BoraF.getDetailValue(ii, jj, "BORA_MODE");
		
			for(var kk = 0; kk < column_counter; kk++) {
		var meta = document.getElementById("S" + ii + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSave');
//alert('aa'+metaname);
				if (metaname == ""){
					alert("meta infomation not found -> " + "S" + ii + "_column_info_" + kk);
				}
					
				var field = document.getElementById(BoraF.getStringId(ii, jj, metaname)); 
				var fldvalue = FieldController.getFieldValue(field);
				
				if 	(field == null) alert('metaname'+BoraF.getStringId(ii, jj, metaname));
				
				FieldController.setFieldValue(field, fldvalue, "init");
				FieldController.setDefaultValue(field);

				if (metaisReadOnly != "y") FieldController.setFieldReadOnly(field, false); 
				if (metaisReadOnly == "y") FieldController.setFieldReadOnly(field, true); 
						
				if (BoraMode == STATUS_NORMAL && metaisPK =="y") FieldController.setFieldReadOnly(field, true); 
				if (metaisPK =="y") pkList[pkList.length] = metaname;	
				
				if (metaisReadOnly == "y" || field.tabIndex == -1 || metaisVisible == "n" || FieldController.isReadOnly(field)){
					field.tabIndex = -1;	
				}
				else
				{
					LastTabIndex += 1;
					field.tabIndex = parseInt(LastTabIndex);
					
					if (parseInt(LastTabIndex) == 1){
						FirstTabIndexId = field.id ;
					}
				}	
				
				
			}
		}
		BoraScreen.setScreenInfo(ii, "pk_col_list", pkList);
	}	
	
	var screenList = document.getElementsByTagName("screen");
	
	for(var ii = 1; ii <= screenList.length; ii++) {
		BoraScreen.setScreenInfo(ii, "LastTabIndex", LastTabIndex);
		BoraScreen.setScreenInfo(ii, "FirstTabIndexId", FirstTabIndexId);
	}	
	
}

function setScreenDefaultValue()  
{
	try	{
		
		var screenList = document.getElementsByTagName("screen");
		var screenListCnt = screenList.length;
			
		for(var ii = 1; ii <= screenListCnt; ii++) {
			
			var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
			var column_counter = BoraScreen.getScreenInfo(ii, "column_counter");
			
			for(var jj = 1; jj <= record_counter ; jj++) {
				
				var BoraMode = BoraF.getDetailValue(ii, jj, "BORA_MODE");
				
				if (BoraMode == ""){
					for(var kk = 0; kk < column_counter; kk++) {
					
		var meta = document.getElementById("S" + ii + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSave');
						var eleId = BoraF.getStringId(ii, jj, metaname);
						var ele = document.getElementById(eleId);
						
						if (metaDEFAULT_VALUE != null && metaDEFAULT_VALUE != "undefine" && metaDEFAULT_VALUE != ""){
							FieldController.setFieldValue(ele, metaDEFAULT_VALUE, "edit");	
						}
							
					}
					
					BoraF.setDetailValue(ii, jj, "BORA_MODE","");
					BoraF.setDetailValue(ii, jj, "BORA_CONFIRM","N");
					
				}	
			}
		}
		
		return;
		
	}	
	catch(e) {
		alert('aa1'+e.description);
	}
}


function setPKReadOnly() {
	
	var screenList = document.getElementsByTagName("screen");
	
	//alert("setPKReadOnly");
	
	for(var ii = 1; ii <= screenList.length; ii++) {
		
		var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
		var pk_col_list = BoraScreen.getScreenInfo(ii, "pk_col_list");
		
		for(var jj = 1; jj <= record_counter; jj++) {
			var BoraMode = BoraF.getDetailValue(ii, jj, "BORA_MODE");
			
			if (BoraMode == STATUS_NORMAL){ 
				for(var k = 0;  k < pk_col_list.length ; k++) {
					
					var metaId = BoraF.getStringId(ii, jj, pk_col_list[k]);
					var field = document.getElementById(metaId);
					FieldController.setFieldReadOnly(field, true);
				}
				
			}
				
		}
			
	}
	
}

function setFirstFieldFocus() {
	
	var screenList = document.getElementsByTagName("screen");
	
	for(var ii = 1; ii <= screenList.length; ii++) {
		
		var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
		var column_counter = BoraScreen.getScreenInfo(ii, "column_counter");
		
		for(var jj = 1; jj <= record_counter; jj++) {
				
			for(var kk = 0; kk < column_counter; kk++) {
		var meta = document.getElementById("S" + ii + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSave');
				var field = document.getElementById(BoraF.getStringId(ii, jj, metaname)); 
				var fldvalue = FieldController.getFieldValue(field);
	
				var BoraMode = BoraF.getDetailValue(ii, jj, "BORA_MODE");
				
				if (BoraMode == STATUS_NORMAL){ 
				
					if(field.style.display != "none" && !FieldController.isReadOnly(field) && field.tabIndex != -1) {
							field.focus();
							return;
					} else {
							continue;
					}	
				}
				else{
					if(field.style.display != "none" && !FieldController.isReadOnly(field) && field.tabIndex != -1 && fldvalue == "") {
							field.focus();
							return;
					} else {
							continue;
					}
				}
				
			}
		}
	}	

}

function reArrangeTabIndex(fldObj, flag) {
	
	if(flag) {
		fldObj.oldTabIndex = fldObj.tabIndex;
		fldObj.tabIndex = -1;
	} else {
		//if(fldObj.oldTabIndex) fldObj.tabIndex = fldObj.oldTabIndex;
		fldObj.tabIndex = fldObj.oldTabIndex;	
	}
	
}


function BoraF() {}

getLastRowCnt = function(SheetNo){
	
	return BoraScreen.getScreenInfo(SheetNo, "record_counter");
	
}

getCurrentRowCnt = function(SheetNo){
	
	return BoraScreen.getScreenInfo(SheetNo, "currentRowCnt");
	
}

getSendValue = function(fldname){

	var myReg = /\bS([0-9]+)_(\w+)\b/gi;
	myReg.test(fldname);
	
	var SheetNo = RegExp.$1;
	var fieldName = RegExp.$2;
	
	var RowCnt = BoraScreen.getScreenInfo(SheetNo, "currentRowCnt");

	var dum = "";
	
	var ele = document.getElementById(BoraF.getStringId(SheetNo, RowCnt, fieldName)); 
	
	var meta = document.getElementById(ele.meta_id);
	
	var fldvalue = FieldController.getFieldValue(ele);
	
	if (fldvalue == null) fldvalue = "";
				
	(metainput_type == "amount") ? dum = "" : dum = "'";
	
	if (metainput_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");
	
	if (metaisNumber == "y" && fldvalue == "") fldvalue == "0";
	
	if (fldvalue == "undefine" || fldvalue == null) {
		return "";
	}
	else
	{
		return dum + fldvalue + dum;
	}
}


getValue = function(fldname){

	var myReg = /\bS([0-9]+)_(\w+)\b/gi;
	myReg.test(fldname);
	
	var SheetNo = RegExp.$1;
	var fieldName = RegExp.$2;
	
	var RowCnt = BoraScreen.getScreenInfo(SheetNo, "currentRowCnt");
				
	var fldvalue = BoraF.getDetailValue(SheetNo, RowCnt, fieldName);
	
	if (fldvalue == "undefine" || fldvalue == null) {
		return "";
	}
	else
	{
		return fldvalue;
	}
}

getFieldValue = function(fldname, RowCnt){

	var myReg = /\bS([0-9]+)_(\w+)\b/gi;
	myReg.test(fldname);
	
	var SheetNo = RegExp.$1;
	var fieldName = RegExp.$2;
				
	var fldvalue = BoraF.getDetailValue(SheetNo, RowCnt, fieldName);
	
	if (fldvalue == "undefine" || fldvalue == null) {
		return "";
	}
	else
	{
		return fldvalue;
	}
}


BoraF.getDetailValue = function(SheetNo, RowCnt, fieldName) {
	
	var metaId = this.getStringId(SheetNo, RowCnt, fieldName);
//alert(metaId);	
	return this.getByIdValue(metaId);
}

BoraF.getByIdValue = function(metaId) {
	
	var ele = document.getElementById(metaId);
//alert(metaId);	
	if(ele == null || typeof(ele) == "undefined") return alert("필드id를 확인 하십시요 -> " + metaId);
	
	return FieldController.getElementValue(ele);
}


BoraF.getStringId = function(SheetNo, RowCnt, fieldName) {
	return "S" + SheetNo + "_TROW" + RowCnt + "_" + fieldName;
}

setValue = function(fldname, fldvalue){

	var myReg = /\bS([0-9]+)_(\w+)\b/gi;
	myReg.test(fldname);
	
	var SheetNo = RegExp.$1;
	var fieldName = RegExp.$2;
	
	var RowCnt = BoraScreen.getScreenInfo(SheetNo, "currentRowCnt");
				
	BoraF.setDetailValue(SheetNo, RowCnt, fieldName, fldvalue);
	
	return;
}

setFieldValue = function(fldname, RowCnt, fldvalue){

	var myReg = /\bS([0-9]+)_(\w+)\b/gi;
	myReg.test(fldname);
	
	var SheetNo = RegExp.$1;
	var fieldName = RegExp.$2;
				
	BoraF.setDetailValue(SheetNo, RowCnt, fieldName, fldvalue);
	
	return;
}



BoraF.setDetailValue = function(SheetNo, RowCnt, fieldName, fldvalue) {
	
	var metaId = this.getStringId(SheetNo, RowCnt, fieldName);
	
	this.setByIdValue(metaId, fldvalue);
	
	return;
}

BoraF.setByIdValue = function(metaId, fldvalue) {
	
	var ele = document.getElementById(metaId);
	
	if(ele == null || typeof(ele) == "undefined") return alert("필드id를 확인 하십시요 -> " + metaId);
	
	FieldController.setFieldValue(ele, fldvalue, "edit");
	
	return;
}



function BoraScreen() {}

BoraScreen.initializeScreenInfo = function() {
	//document.body.attachEvent ('onkeydown', move,false);
	document.body.addEventListener('keydown', move,false);
}


BoraScreen.getScreenInfo = function(SheetNo, attributeName) {
	
	var screen = document.getElementById("screen_" + SheetNo );
	
	if (screen == null) return alert("not found SheetNo " + SheetNo);
	
	return screen.getAttribute(attributeName);
	
}

BoraScreen.setScreenInfo = function(SheetNo, attributeName, value) {
	var screen = document.getElementById("screen_" + SheetNo );
	screen.setAttribute(attributeName, value);
}

BoraScreen.getColumnInfo = function(SheetNo, ColNo, attributeName) {
	
	var screen = document.getElementById("S" + SheetNo + "_column_info_" + ColNo );
	
	return screen.getAttribute(attributeName);
	
}

BoraScreen.setColumnInfo = function(SheetNo, attributeName, value) {
	var screen = document.getElementById("screen_" + SheetNo );
	screen.setAttribute(attributeName, value);
}

BoraScreen.getAction = function() {
	var menuReg = /\/([0-9a-zA-Z]+.asp)/;
	menuReg.test(window.location.href);
	return RegExp.$1;
}

BoraScreen.getSheetNo = function(metaid) {
	var pos = metaid.indexOf("_");
	var SheetId = metaid.substr(0, pos);
	
	//return SheetId;
	
	return BoraString.Replace(SheetId, "S", "");
	
}


BoraScreen.getRowCnt = function(metaid) {
	var pos = metaid.indexOf("_TROW");
	var pos1 = metaid.indexOf("_", pos + 1);
	var RowCnt = metaid.substr(pos, pos1 - pos);
	
	return BoraString.Replace(RowCnt, "_TROW", "");
}


BoraScreen.getMasterFieldList = function() {
	if(MASTER_FIELD_LIST == null) {
		MASTER_FIELD_LIST = new Array();
		
		var SheetId = "S" + 1;
		
		var column_counter = this.getScreenInfo(1, "column_counter");
		
		if (column_counter == null || column_counter == "" || column_counter == "0"){
			return null;
		}				
		
		for(var ii = 0 ; ii < column_counter ; ii++) {

			var column_info = document.getElementById(SheetId + "_column_info_" + ii);

			var fieldId = SheetId + "_TROW1_" + column_info.name
			var field = document.getElementById(fieldId);
			
			if (field == null || typeof(field) == "undefined" ){
				 alert("Field Id Not found -> " + fieldId);
			}
			else	 
			{
				field.meta = column_info;
			
				fnaddDataToArray(MASTER_FIELD_LIST, field);
				
			}	
			
		}	
		
	}
	
	return MASTER_FIELD_LIST;
}


function BoraString() {}

BoraString.startWith = function(source, target) {
	if(source == null || target == null) return false;
	return source.indexOf(target) == 0;
}

BoraString.Replace = function(ss, regs, rs ){

   var re = new RegExp(regs,"ig");
   
   r = ss.replace(re, rs);     
   
   return(r);                   
}

BoraString.ltrim = function(str) {
        var s = new String(str); 
        if (s.substr(0,1) == " ") 
                return this.ltrim(s.substr(1)); 
        else 
                return s.toString();
} 

BoraString.rtrim = function(str) {
        var s = new String(str); 
        if(s.substr(s.length-1,1) == " ") 
                return this.rtrim(s.substring(0, s.length-1)) 
        else 
                return s.toString();
} 

BoraString.trim = function(str) {
        return this.ltrim(this.rtrim(str)); 
} 

BoraString.format = function(value, length) {
	var ii = 0;
	var formatValue = "";
	for(; ii < length - value.length ; ii++) {
		formatValue = formatValue + "0";
	}
	formatValue = formatValue + value;
	return formatValue;
}

BoraString.removeString = function(sourceValue, targetValue) {
	var re = new RegExp(targetValue,"ig");
	return sourceValue.replace(re, "");
}




function BoraSheet() {}

BoraSheet.selectAll = function() {
	
	var ele = event.srcElement;
	var eletTBLName = ele.id.substr(0,2) + "_TABLE";
	
	var eleTBL = document.getElementById(eletTBLName);
	
	var Chkid = ele.id.substr(0,2) + "_TROW";
	
	for(var ii = 1 ; ii < eleTBL.rows.length ; ii++) {
		
		var eleChk = document.getElementById(Chkid + ii + "_BORA_CONFIRM");
		eleChk.checked = event.srcElement.checked;
	}
	
}


function beforeRowInsert(SheetNo) {
	return true;
}

function afterRowInsert(SheetNo) {
	return true;
}

function RowCopy(SheetNo){
	
	var rcnt = BoraScreen.getScreenInfo(SheetNo, "record_counter");
	
	for(var i=1;i<=rcnt;i++){
		var BoraConfirm = getFieldValue("S" + SheetNo + "_BORA_CONFIRM",i);
		var BoraMode = getFieldValue("S" + SheetNo + "_BORA_MODE",i);
		if(BoraConfirm =="Y" && BoraMode == STATUS_NORMAL){
			
			BoraScreen.setScreenInfo(SheetNo,"currentRowCnt", i);
			
			BoraTable.RowCopy(SheetNo);
			
			setFieldValue("S" + SheetNo + "_BORA_CONFIRM",i,"N");
		}
	}
}

function BoraTable() {}


BoraTable.RowCopy = function(SheetNo)  
{

	var beforeRowCnt = BoraScreen.getScreenInfo(SheetNo,"currentRowCnt");
	//alert(beforeRowCnt);
	BoraTable.RowInsertMain(SheetNo);
	
	var record_counter = BoraScreen.getScreenInfo(SheetNo,"record_counter");
	var column_counter = BoraScreen.getScreenInfo(SheetNo, "column_counter");
	
	for(var kk = 0; kk < column_counter; kk++) {
		var meta = document.getElementById("S" + SheetNo + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isSave');

		var bef = document.getElementById(BoraF.getStringId(SheetNo, beforeRowCnt, metaname));
		var aft = document.getElementById(BoraF.getStringId(SheetNo, record_counter, metaname));

		var beffldvalue = FieldController.getFieldValue(bef);
		
		if (metaname != "BORA_CONFIRM" && metaname != "BORA_MODE" && metaname != "BORA_SER"){
			FieldController.setFieldValue(aft, beffldvalue, "edit")
		}	
	}
	
}

BoraTable.RowInsert = function(SheetNo)  
{
	if (!beforeRowInsert(SheetNo)) return;
	
	BoraTable.RowInsertMain(SheetNo);
	
	afterRowInsert(SheetNo);
	
}

BoraTable.RowInsertMain = function(SheetNo)  
{
	try	{
		
		INQUIREMODE = true;
		
		var SheetId = "S" + SheetNo;
		var TableId = SheetId + "_TABLE";
		
		var eleTBL = document.getElementById(TableId);
		
		if (eleTBL ==null || typeof(eleTBL) == "undefined") {
			alert("존재하지 않는 테이블 입니다 -> " + TableId);
			return;
		}
		
		var LastRowCnt = eleTBL.rows.length - 1;
		
		if (LastRowCnt < 1){
			alert("행이 존재하지 않는 테이블 입니다 -> " + TableId);
			return;
		}
//alert('TableId : '+ TableId);		
		var InsertRowCnt = LastRowCnt + 1;
		
		var LastRowId = SheetId + "_TROW" + LastRowCnt;
		var InsertRowId = SheetId + "_TROW" + InsertRowCnt;
		
		var eleLastRow = document.getElementById(LastRowId);

		var eleInsertRow = eleTBL.insertRow()
				
		eleInsertRow.className = eleLastRow.className;
		eleInsertRow.id = InsertRowId;
		
		var TdId = InsertRowId + "_TD_";
		
		for(var ii = 0 ; ii < eleLastRow.childNodes.length ; ii++) {
			
			var child_info = eleLastRow.childNodes[ii];
			
			var oCol = eleInsertRow.insertCell();
			
			var column_name = BoraScreen.getColumnInfo(SheetNo, ii, "name");
			
			//alert(column_name);
			
			oCol.id = TdId + column_name;
			 
			oCol.name = oCol.id;
				
			oCol.className = child_info.className;

			oCol.style.display = child_info.style.display;
			oCol.style.textAlign = child_info.style.textAlign;
			//oCol.value="A070";
				
			oCol.innerHTML = child_info.outerHTML;
			//유준상 디버깅
			//alert('aa : '+oCol.innerHTML);
			for (var jj = 0 ; jj < child_info.childNodes.length ; jj++) {
				
				var colummn_info = child_info.childNodes[jj];		
				var cell_info = oCol.childNodes[jj];		
				
				
				cell_info.id = InsertRowId + "_" + column_name;
				cell_info.name = SheetId + "_" + column_name;
		
				if (cell_info.name.indexOf("BORA_CONFIRM") != -1){
					FieldController.setFieldValue(cell_info, 0, "create")
				}
				else
				
				if (cell_info.name.indexOf("BORA_SER") != -1){
					FieldController.setFieldValue(cell_info, parseInt(cell_info.value) + 1, "create")
				}
				
				else
				
				if (cell_info.name.indexOf("BORA_MODE") != -1){
					FieldController.setFieldValue(cell_info, "", "create")
				}
				
				else {
					FieldController.setFieldValue(cell_info, "", "create")
					FieldController.setFieldReadOnly(cell_info, false); 
					
					var isReadOnly = BoraScreen.getColumnInfo(SheetNo, ii, "isReadOnly");
					
					if (isReadOnly == "y"){
						FieldController.setFieldReadOnly(cell_info, true); 
					}	
					
					if (colummn_info.type == "select-one") cell_info.firstChild.selected = true;
					
					var metaid = colummn_info.getAttribute("meta_id");
//alert('aa'+colummn_info.getAttribute("meta_id"));
					if (metaid != null){
					
						var metaEle = document.getElementById(metaid);
						var metaEleDEFAULT_VALUE = metaEle.getAttribute("DEFAULT_VALUE");
						
						if (metaEleDEFAULT_VALUE != null && metaEleDEFAULT_VALUE != "undefine" && metaEleDEFAULT_VALUE != ""){
							FieldController.setFieldValue(cell_info, metaEleDEFAULT_VALUE, "edit");	
						}
					}
					
				}
			}
		}
		
		BoraScreen.setScreenInfo(SheetNo, "record_counter", InsertRowCnt);
		BoraScreen.setScreenInfo(SheetNo, "currentRowCnt", InsertRowCnt);
		
		var column_counter = BoraScreen.getScreenInfo(SheetNo, "column_counter");
		var LastTabIndex = BoraScreen.getScreenInfo(SheetNo, "LastTabIndex");
				
		for(var kk = 0; kk < column_counter; kk++) {
		var meta = document.getElementById("S" + SheetNo + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isSave');
			var ele = document.getElementById(BoraF.getStringId(SheetNo, InsertRowCnt, metaname));
			
			//if (metaisReadOnly != "y" && ele.tabIndex != -1){
			//if (metaisReadOnly != "y" ){
			//		LastTabIndex += 1;
			//		ele.tabIndex = parseInt(LastTabIndex);
			//	}	
				
			if (metaisReadOnly == "y" || metaisVisible == "n" || metaname == "BORA_CONFIRM" || metaname == "BORA_MODE" ||metaname == "BORA_SER"){
				ele.tabIndex = -1;	
			}
			else
			{
				LastTabIndex += 1;
				ele.tabIndex = parseInt(LastTabIndex);
			}		
		}
		
		var screenList = document.getElementsByTagName("screen");
	
		for(var ii = 1; ii <= screenList.length; ii++) {
			BoraScreen.setScreenInfo(ii, "LastTabIndex", LastTabIndex);
		}
		
		for(var kk = 0; kk < column_counter; kk++) {
		var meta = document.getElementById("S" + SheetNo + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + SheetNo + "_column_info_" + kk).getAttribute('isSave');
			var ele = document.getElementById(BoraF.getStringId(SheetNo, InsertRowCnt, metaname)); 
			var elereadOnly = ele.getAttribute("readOnly");
			var eletabIndex = ele.getAttribute("tabIndex");
			
			if (elereadOnly == false && eletabIndex != -1 && metaisVisible == "y"){
				
				ele.focus();
				break;
			}			
		}
		
		INQUIREMODE = false;
						
		return;
		
	}	
	catch(e) {
		alert('aa2'+e.description);
	}
}

function beforeOpNew() {
	return true;
}


function OpNew()  
{
	try	{
		
		if(!beforeOpNew()) return;
		
		INQUIREMODE = true;
		
		var LastTabIndex = 0;
		var screenList = document.getElementsByTagName("screen");
		var screenListCnt = screenList.length;
		var FirstTabIndexId = "";
			
		for(var ii = 1; ii <= 1; ii++) {
			
			var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
			var column_counter = BoraScreen.getScreenInfo(ii, "column_counter");
			
			for(var jj = 1; jj <= record_counter; jj++) {
				
				for(var kk = 0; kk < column_counter; kk++) {
				
					var BoraMode = BoraF.getDetailValue(ii, jj, "BORA_MODE");
					
		var meta = document.getElementById("S" + ii + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSave');
					var ele = document.getElementById(BoraF.getStringId(ii, jj, metaname));
					
					if (metaisReadOnly != "y") FieldController.setFieldReadOnly(ele, false); 
					if (metaisReadOnly == "y") FieldController.setFieldReadOnly(ele, true); 
					
					if (metaisReadOnly == "y" || metaisVisible == "n" || metaname == "BORA_CONFIRM" || metaname == "BORA_MODE" ||metaname == "BORA_SER"){
						ele.tabIndex = -1;	
					}
					else
					{
						LastTabIndex += 1;
						ele.tabIndex = parseInt(LastTabIndex);
						
						if (parseInt(LastTabIndex) == 1){
							FirstTabIndexId = ele.id;
						}
					}	
					
					if (metaisSearchKey != "y"){
						if (ele.type == "checkbox"){
							FieldController.setFieldValue(ele, "N", "create");
						}
						else 
						if (metaname == "BORA_SER"){
							FieldController.setFieldValue(ele, jj, "create");
						}	
						else{
							FieldController.setFieldValue(ele, "", "create");
						}
						
						if (ele.type == "select-one") ele.firstChild.selected = true;
						
						if (metaDEFAULT_VALUE != null && metaDEFAULT_VALUE != "undefine" && metaDEFAULT_VALUE != ""){
							FieldController.setFieldValue(ele, metaDEFAULT_VALUE, "edit");	
						}
					}
						
				}
			}
		}
		
		if (screenListCnt > 1) {
			
			for(var ii = 2; ii <= screenListCnt; ii++) {
			
				var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
				
				if (record_counter > 1){
					var TableId = "S" + ii + "_TABLE";
					var eleTBL = document.getElementById(TableId);
					
					if (eleTBL != null && typeof(eleTBL) != "undefined") {
						for(var jj = record_counter; jj > 1; jj--) {
						
							eleTBL.deleteRow(jj);
						}
					}
					
					BoraScreen.setScreenInfo(ii, "record_counter", "1");
					BoraScreen.setScreenInfo(ii, "currentRowCnt", "1");
				}
				
				var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
				var column_counter = BoraScreen.getScreenInfo(ii, "column_counter");
				for(var jj = 1; jj <= record_counter; jj++) {
				
					for(var kk = 0; kk < column_counter; kk++) {
					
						var BoraMode = BoraF.getDetailValue(ii, jj, "BORA_MODE");
						
		var meta = document.getElementById("S" + ii + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSave');
						var ele = document.getElementById(BoraF.getStringId(ii, jj, metaname));
						
						if (ele.type == "checkbox"){
							FieldController.setFieldValue(ele, "N", "create");
						}
						else 
						if (metaname == "BORA_SER"){
							FieldController.setFieldValue(ele, jj, "create");
						}	
						else{
							FieldController.setFieldValue(ele, "", "create");
						}
						
						if (ele.type == "select-one") ele.firstChild.selected = true;
						if (metaisReadOnly != "y") FieldController.setFieldReadOnly(ele, false); 
						if (metaisReadOnly == "y") FieldController.setFieldReadOnly(ele, true); 
						
						if (metaisReadOnly == "y" || metaisVisible == "n" || metaname == "BORA_CONFIRM" || metaname == "BORA_MODE" ||metaname == "BORA_SER"){
					
							ele.tabIndex = -1;	
						}
						else
						{
							LastTabIndex += 1;
							ele.tabIndex = parseInt(LastTabIndex);
							
							if (parseInt(LastTabIndex) == 1){
								FirstTabIndexId = ele.id;
							}
						}
								
						if (metaDEFAULT_VALUE != null && metaDEFAULT_VALUE != "undefine" && metaDEFAULT_VALUE != ""){
							FieldController.setFieldValue(ele, metaDEFAULT_VALUE, "edit");	
						}
						
					}
				}		
			}
		}
		
		var screenList = document.getElementsByTagName("screen");
	
		for(var ii = 1; ii <= screenList.length; ii++) {
			BoraScreen.setScreenInfo(ii, "LastTabIndex", LastTabIndex);
			BoraScreen.setScreenInfo(ii, "FirstTabIndexId", FirstTabIndexId);
		}	
			
		var ele = document.getElementById("PAGE_NABIGATOR");
		if (ele != null) ele.style.display = "none";
		
		setFirstFieldFocus();
		
		INQUIREMODE = false;

		afterOpNew();
								
		return;
		
	}	
	catch(e) {
		alert('aa3'+e.description);
	}
}

function afterOpNew() {
	return true;
}


function beforeSendData() {
	return true;
}

function SendData()  
{
	if(!confirm("저장 하시겠습니까?")) return;

	var record_counter = BoraScreen.getScreenInfo(1, "record_counter");
	var column_counter = BoraScreen.getScreenInfo(1, "column_counter");
	
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isSave');
		
		var BoraMode = BoraF.getDetailValue(1, 1, "BORA_MODE");
		//alert('BoraMode'+BoraMode);
		(metaisNumber == "y") ? dum = "" : dum = "'";
		
		if (metaisPK == "y") {
			var ele = document.getElementById(BoraF.getStringId(1, 1, metaname)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (fldvalue == null) fldvalue ="";
						
			(metainput_type == "amount") ? dum = "" : dum = "'";
			if (metainput_type == "amount" ) fldvalue = BoraString.Replace(fldvalue.toString(),",","");
			
			if (metaisNumber == "y" && (fldvalue == "" || fldvalue == null)) fldvalue = "0";
			
			if (BoraMode == STATUS_INSERT && metaisAutoKey == "y"){
				fldvalue = "AUTOKEY";
			}
			if (BoraMode == "" && metaisAutoKey == "y"){
				fldvalue = "AUTOKEY";
			}	
			else	
			if(metaisPK == "y" || metaisMandatory =="y") {
				if ((metaisNumber == "y" && (fldvalue == "" || fldvalue == "0")) || (metaisNumber != "y" && fldvalue == "")){   
				alert("필수항목을 입력하십시요1(" +  metatooltip + ")");
				ele.focus();
				return;
				}
			}
			
		}	
	}		
	
	var SendValue =  "";
		
	var screenList = document.getElementsByTagName("screen");
	
	for(var ii = 1; ii <= screenList.length; ii++) {
		
		var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
		var column_counter = BoraScreen.getScreenInfo(ii, "column_counter");
		var pk_col_list = BoraScreen.getScreenInfo(ii, "pk_col_list");
		
		for(var jj = 1; jj <= record_counter; jj++) {
			
			var RecordValue =  "";
			var BoraConfirm = "Y";//BoraF.getDetailValue(ii, jj, "BORA_CONFIRM");
			var BoraMode = BoraF.getDetailValue(ii, jj, "BORA_MODE");
			var BoraSER = BoraF.getDetailValue(ii, jj, "BORA_SER");
			//alert('conf:'+BoraConfirm+'/mode:'+BoraMode);
			if (BoraConfirm == "Y" && (BoraMode == STATUS_UPDATE||BoraMode == STATUS_INSERT)){
				
				var ColumnValue = ""
				var PKValue = ""
				
				for(var kk = 0; kk < column_counter; kk++) {
					
					var dum = "";
						
		var meta = document.getElementById("S" + ii + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSave');
					
					(metainput_type == "amount") ? dum = "" : dum = "'";
					
					if (metaisPK == "y") {
						var ele = document.getElementById(BoraF.getStringId(ii, jj, metaname)); 
						var fldvalue = FieldController.getFieldValue(ele);
						
						if (BoraMode == STATUS_INSERT && metaisAutoKey == "y"){
							fldvalue = "AUTOKEY";
						}	

						if (metainput_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");
						
					}	
			
					
					if (metaisSave == "y" ) {
						var ele = document.getElementById(BoraF.getStringId(ii, jj, metaname)); 
						var fldvalue = BoraString.trim(FieldController.getFieldValue(ele));
						//alert('aa'+ele);
						if (fldvalue == null) fldvalue ="";

						if (BoraMode == STATUS_INSERT && metaisAutoKey == "y"){
							fldvalue = "AUTOKEY";
						}	
						
						if (BoraMode == STATUS_NORMAL && metaisAutoKey == "y"){
							fldvalue = "AUTOKEY";
						}	
				
						(metainput_type == "amount") ? dum = "" : dum = "'";
						
						if (metainput_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");
						
						if (metainput_type == "amount" && (fldvalue == "" || fldvalue == null)) fldvalue = "0";
						
						if(metaisPK == "y" || metaisMandatory =="y") {
							if ((metaisNumber == "y" && (fldvalue == "" || fldvalue == "0")) || (metaisNumber != "y" && fldvalue == "")){   
								alert("필수항목을 입력하십시요2(" +  metatooltip + ")");
								ele.focus();
								return;
							}
						}
						
					}
					
				}	
			}
		}	

	}
	//alert('aa');
	if(!beforeSendData()) return;
	//alert('bb');

	var record_counter = BoraScreen.getScreenInfo(1, "record_counter");
	var column_counter = BoraScreen.getScreenInfo(1, "column_counter");
	
	var masterPK = "";
	
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isSave');		
		var BoraMode = BoraF.getDetailValue(1, 1, "BORA_MODE");
		
		(metaisNumber == "y") ? dum = "" : dum = "'";
		
		if (metaisPK == "y") {
			var ele = document.getElementById(BoraF.getStringId(1, 1, metaname)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (fldvalue == null) fldvalue ="";
						
			(metainput_type == "amount") ? dum = "" : dum = "'";
			if (metainput_type == "amount" ) fldvalue = BoraString.Replace(fldvalue.toString(),",","");
			
			if (metaisNumber == "y" && (fldvalue == "" || fldvalue == null)) fldvalue = "0";
			
			if (BoraMode == STATUS_INSERT && metaisAutoKey == "y"){
				fldvalue = "AUTOKEY";
			}
			if (BoraMode == "" && metaisAutoKey == "y"){
				fldvalue = "AUTOKEY";
			}	
			else	
			if(metaisPK == "y" || metaisMandatory =="y") {
				if ((metaisNumber == "y" && (fldvalue == "" || fldvalue == "0")) || (metaisNumber != "y" && fldvalue == "")){   
				alert("필수항목을 입력하십시요3(" +  metatooltip + ")");
				ele.focus();
				return;
				}
			}
						
			masterPK += "^" + metaDBFIELD_NAME + "|" + dum + fldvalue + dum;	
		}	
	}		
	//alert('aa2');	
	var SendValue =  "";
		
	var screenList = document.getElementsByTagName("screen");
	
	for(var ii = 1; ii <= screenList.length; ii++) {
//alert('aa:'+screenList.length);		
		var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
		var column_counter = BoraScreen.getScreenInfo(ii, "column_counter");
		var pk_col_list = BoraScreen.getScreenInfo(ii, "pk_col_list");
//alert('record_counter'+record_counter);
		for(var jj = 1; jj <= record_counter; jj++) {
			
			var RecordValue =  "";
			var BoraConfirm = "Y";//BoraF.getDetailValue(ii, jj, "BORA_CONFIRM");
//alert(ii+'/'+jj+'/'+BoraConfirm);
			var BoraMode = BoraF.getDetailValue(ii, jj, "BORA_MODE");
			var BoraSER = BoraF.getDetailValue(ii, jj, "BORA_SER");
//alert(jj+'aa'+BoraConfirm+'bb'+BoraMode+'cc'+STATUS_UPDATE);//aaNbbccUPD
			if (BoraConfirm == "Y" && (BoraMode == STATUS_UPDATE||BoraMode == STATUS_INSERT)){
				
				var ColumnValue = ""
				var PKValue = ""
				//alert('yy2'+column_counter);
				for(var kk = 0; kk < column_counter; kk++) {
					
					var dum = "";
						
		var meta = document.getElementById("S" + ii + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSave');		
					//alert('metaname'+metaname);

					(metainput_type == "amount") ? dum = "" : dum = "'";
					
					if (metaisPK == "y") {
						var ele = document.getElementById(BoraF.getStringId(ii, jj, metaname)); 
						var fldvalue = FieldController.getFieldValue(ele);
						
						if (BoraMode == STATUS_INSERT && metaisAutoKey == "y"){
							fldvalue = "AUTOKEY";
						}	

						if (metainput_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");
						
						PKValue += "^" + metaDBFIELD_NAME + "|" + dum + fldvalue + dum;	
					}	
			
//alert('metaisSave'+metaisSave);
					if (metaisSave == "y" ) {
						var ele = document.getElementById(BoraF.getStringId(ii, jj, metaname)); 
						var fldvalue = BoraString.trim(FieldController.getFieldValue(ele));
						
						if (fldvalue == null) fldvalue ="";

						if (BoraMode == STATUS_INSERT && metaisAutoKey == "y"){
							fldvalue = "AUTOKEY";
						}	
						
						if (BoraMode == STATUS_NORMAL && metaisAutoKey == "y"){
							fldvalue = "AUTOKEY";
						}	
				
						(metainput_type == "amount") ? dum = "" : dum = "'";
						
						if (metainput_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");
						
						if (metainput_type == "amount" && (fldvalue == "" || fldvalue == null)) fldvalue = "0";
						
						if(metaisPK == "y" || metaisMandatory =="y") {
							if ((metaisNumber == "y" && (fldvalue == "" || fldvalue == "0")) || (metaisNumber != "y" && fldvalue == "")){   
							alert("필수항목을 입력하십시요4(" +  metatooltip + ")");
							ele.focus();
							return;
							}
						}
						
						if (FieldController.isFormTagChanged(ele)) {
						/*
							if(BoraMode == STATUS_INSERT){
								if(fldvalue != "" && fldvalue != null) 
									ColumnValue += "^" + metaDBFIELD_NAME + "|" + dum + fldvalue + dum;	
							}
							else 
						*/
						
							if(BoraMode == STATUS_UPDATE && metaisPK != "y"){
									ColumnValue += "^" + metaDBFIELD_NAME + "|" + dum + fldvalue + dum;	
							}	
							//alert('ColumnValue'+ColumnValue);
						}
						
						if(BoraMode == STATUS_INSERT){
								if ((fldvalue != "" && fldvalue != null) || (metaisAutoKey == "y"))
									ColumnValue += "^" + metaDBFIELD_NAME + "|" + dum + fldvalue + dum;	
						}
							
						//if (BoraMode == STATUS_INSERT && metaisAutoKey == "y"){
						//	ColumnValue += "^" + metaDBFIELD_NAME + "|" + dum + fldvalue + dum;	
						//}	
						
					}
				}
			
				if (ii == 1) PKValue = "";
				
				if (ii != 1 && PKValue == ""){
					
					alert("PK Field is Not Define in SheetNo -> " + ii);
					return; 
				}
//alert('yy1'+ColumnValue);
				if (BoraMode == STATUS_UPDATE && ColumnValue != ""){
					RecordValue += ii + "##Sheet";
					RecordValue += BoraSER + "##RecordNo";
					RecordValue += BoraMode + "##Mode";
					RecordValue += masterPK + PKValue + "##PK";
					RecordValue += ColumnValue;
				}
				else	
				if (BoraMode == STATUS_INSERT && ColumnValue != ""){
					RecordValue += ii + "##Sheet";
					RecordValue += BoraSER + "##RecordNo";
					RecordValue += BoraMode + "##Mode";
					RecordValue += masterPK + PKValue + "##PK";
					if (ii != 1){
				 		RecordValue += masterPK;
				 	}
				 	
				 	RecordValue += ColumnValue;
				 		
				}
				 	
				if (RecordValue != "") SendValue += RecordValue + "##End";
				
				//if (BoraString.trim(SendValue) != "") alert(SendValue);	
					
			}	
		}
	}	
	//alert('aa3'+SendValue);	
	if (BoraString.trim(SendValue) == ""){
	
		alert ("변경된 자료가 없습니다");
		setFirstFieldFocus();
		return 
	}
		
//	if(!confirm("저장 하시겠습니까?")) return;

	if (SystemAlertDisplay) alert('aa4'+SendValue);
	
	var me = BoraScreen.getAction();
	
	sender.target ="result";
	//sender.target ="_blank";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.BoraSDef.value = SendValue;
	sender.BoraFunc.value = "SAVE";
	sender.event.value = "";
	sender.BoraPgm.value = me;
	sender.action = BoraString.Replace(me, ".asp", "" ) + "_Write.asp";
	sender.submit();


}		

function afterSendData() {
	return true;
}



function beforeDeleteData() {
	return true;
}

function DeleteData()  
{
	//if(!confirm("삭제 하시겠습니까?")) return;

	if(!beforeDeleteData()) return;
	
	var screenList = document.getElementsByTagName("screen");
	
	if (screenList.length == 1) return;
	
	var record_counter = BoraScreen.getScreenInfo(1, "record_counter");
	var column_counter = BoraScreen.getScreenInfo(1, "column_counter");
	
	var masterPK = "";
	
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isSave');		
		
		(metainput_type == "amount") ? dum = "" : dum = "'";
		
		if (metaisPK == "y") {
			var ele = document.getElementById(BoraF.getStringId(1, 1, metaname)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (metainput_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");
			
			masterPK += "^" + metaDBFIELD_NAME + "|" + dum + fldvalue + dum;	
		}	
	}		
	
	var SendValue =  "";
		
	var screenList = document.getElementsByTagName("screen");
	
	for(var ii = screenList.length; ii >= 2; ii--) {
		
		var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
		var column_counter = BoraScreen.getScreenInfo(ii, "column_counter");
		var pk_col_list = BoraScreen.getScreenInfo(ii, "pk_col_list");
		
		for(var jj = 1; jj <= record_counter; jj++) {
			
			var RecordValue =  "";
			var BoraConfirm = BoraF.getDetailValue(ii, jj, "BORA_CONFIRM");
			var BoraMode = BoraF.getDetailValue(ii, jj, "BORA_MODE");
			var BoraSER = BoraF.getDetailValue(ii, jj, "BORA_SER");
			
			if (BoraConfirm == "Y" && (BoraMode != STATUS_INSERT)){
				
				var ColumnValue = ""
				var PKValue = ""
				
				for(var kk = 0; kk < column_counter; kk++) {
					
					var dum = "";
						
		var meta = document.getElementById("S" + ii + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSave');		
					
					(metainput_type == "amount") ? dum = "" : dum = "'";
					
					if (metaisPK == "y") {
						var ele = document.getElementById(BoraF.getStringId(ii, jj, metaname)); 
						var fldvalue = FieldController.getFieldValue(ele);
						
						if (metainput_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");
						
						PKValue += "^" + metaDBFIELD_NAME + "|" + dum + fldvalue + dum;	
					}	
					
				}
			
				if (ii == 1) PKValue = "";
				if (ii != 1 && PKValue == ""){
					
					alert("PK Field is Not Define in SheetNo -> " + ii);
					return; 
				}
				
				RecordValue += ii + "##Sheet";
				RecordValue += BoraSER + "##RecordNo";
				RecordValue += "DEL" + "##Mode";
				RecordValue += masterPK + PKValue + "##PK";
				RecordValue += "^|";
			 	
				if (RecordValue != "") SendValue += RecordValue + "##End";
				//if (SendValue != "") alert(SendValue);	
					
			}	
		}
	}	
	
	if (SendValue == ""){
		alert ("삭제할 자료가 없습니다");
		setFirstFieldFocus();
		return 
	}
	
	if (SystemAlertDisplay) alert('aa5'+SendValue);
	
	if(!confirm("삭제 하시겠습니까?")) return;

	var me = BoraScreen.getAction();
	
	sender.target ="result";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.BoraSDef.value = SendValue;
	sender.BoraFunc.value = STATUS_DELETE;
	sender.BoraPgm.value = me;
	sender.event.value = "";
	sender.action = BoraString.Replace(me, ".asp", "" ) + "_Write.asp";
	sender.submit();


}		

function afterDeleteData() {
	
	SearchData();
	return true;
}

function beforeMasterDeleteData() {
	return true;
}

function MasterDeleteData()  
{
	//if(!confirm("삭제 하시겠습니까?")) return;

	if(!beforeMasterDeleteData()) return;
	
	var screenList = document.getElementsByTagName("screen");
	
	var record_counter = BoraScreen.getScreenInfo(1, "record_counter");
	var column_counter = BoraScreen.getScreenInfo(1, "column_counter");
	
	var masterPK = "";
	var masterMsg = "";
	
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isSave');		

		(metainput_type == "amount") ? dum = "" : dum = "'";
		
		if (metaisPK == "y") {
			var ele = document.getElementById(BoraF.getStringId(1, 1, metaname)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (metainput_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");
			
			masterPK += "^" + metaDBFIELD_NAME + "|" + dum + fldvalue + dum;	
			masterMsg += fldvalue + " /";	
		}	
	}		
	
	var SendValue =  "";
		
	var screenList = document.getElementsByTagName("screen");
	
	if (screenList.length == 1){
		if(!confirm("삭제 하시겠습니까?")) return;
	}
	else	
	{
		var msg = "화면의 모든 자료가 삭제 됩니다. " + "\n";
		msg += "삭제 하시겠습니까?" + "\n\n";;
		msg += masterMsg + "\n";
		
		if(!confirm(msg)) return;
	}
	
	for(var ii = screenList.length; ii >= 1; ii--) {
		
		var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
		var column_counter = BoraScreen.getScreenInfo(ii, "column_counter");
		var RecordValue = "";
		
		RecordValue += ii + "##Sheet";
		RecordValue += "1" + "##RecordNo";
		RecordValue += "DEL" + "##Mode";
		RecordValue += masterPK + "##PK";
		RecordValue += "^|";
	 	
		SendValue += RecordValue + "##End";
	}	
	
	if (SystemAlertDisplay) alert('aa6'+SendValue);
	
	var me = BoraScreen.getAction();
	
	sender.target ="result";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.BoraSDef.value = SendValue;
	sender.BoraFunc.value = STATUS_DELETE;
	sender.BoraPgm.value = me;
	sender.event.value = "";
	sender.action = BoraString.Replace(me, ".asp", "" ) + "_Write.asp";
	sender.submit();


}		

function afterMasterDeleteData() {
	return true;
}

function TableCheckAll()  
{
	//alert("TableCheckAll()");
	
	var screenList = document.getElementsByTagName("screen");
	
	for(var ii = 1; ii <= screenList.length; ii++) {
		
		var ele = document.getElementById("S" + ii + "_TABLE_CHECK_ALL"); 
		if (ele != null) {
			ele.checked = false;
		}
		
		var record_counter = BoraScreen.getScreenInfo(ii, "record_counter");
		var column_counter = BoraScreen.getScreenInfo(ii, "column_counter");
		
		for(var jj = 1; jj <= record_counter; jj++) {
			
			var BoraConfirm = BoraF.getDetailValue(ii, jj, "BORA_CONFIRM");
			var BoraMode = BoraF.getDetailValue(ii, jj, "BORA_MODE");
			
			if (BoraConfirm == "Y" && (BoraMode == STATUS_UPDATE||BoraMode == STATUS_INSERT)){
				
				for(var kk = 0; kk < column_counter; kk++) {
		var meta = document.getElementById("S" + ii + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + ii + "_column_info_" + kk).getAttribute('isSave');		

					var ele = document.getElementById(BoraF.getStringId(ii, jj, metaname)); 
					var fldvalue = BoraString.trim(FieldController.getFieldValue(ele));
					
					if (metaname == "BORA_CONFIRM") ele.checked = false;
					if (metaname == "BORA_MODE") ele.value = STATUS_NORMAL;
					
					FieldController.setDefaultValue(ele);
					
					if (metaisPK == "y") FieldController.setFieldReadOnly(ele, true);
					
				}
			}
		}				
	}	
		
}		

function beforeSearchData() {
	return true;
}

function SearchData(PageNo)  
{
	//if(!confirm("조회 하시겠습니까?")) return;

	if(!beforeSearchData()) return;
	
	var record_counter = BoraScreen.getScreenInfo(1, "record_counter");
	var column_counter = BoraScreen.getScreenInfo(1, "column_counter");
	
	var SearchKeyList = "";
	var SearchKeyDBList = "";
	var SearchKeyValue = "";
		
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isSave');		
		(metainput_type == "amount") ? dum = "" : dum = "'";
		//alert('aa'+metainput_type);
		if (metaisSearchKey == "y") {
			var ele = document.getElementById(BoraF.getStringId(1, 1, metaname)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (metainput_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");
			if (fldvalue == "0") fldvalue = "";
			
			SearchKeyList += "^" + metaname + "|" + fldvalue;	
			SearchKeyDBList += "^" + metaDBFIELD_NAME + "|" + fldvalue;
			
			SearchKeyValue += fldvalue;	
			
		}	
	}				
	
	/*
	if (SearchKeyValue == ""){
		setFirstFieldFocus();	
		alert("조회 조건을 입력 하십시요");
		return;
	}
	*/
	
	if (parseInt(PageNo) >= 1) SearchKeyList += "^BoraCurrentPage|" + PageNo;
	
	SearchKeyList += "^BoraSelfCall|" + "Y" ;
	SearchKeyList += "^";
	
	//alert(SearchKeyList);
	
	var me = BoraScreen.getAction();
	
	sender.target ="_self";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.BoraSDef.value = "";
	sender.BoraFunc.value = "Search";
	sender.initCondition.value = SearchKeyList;
	sender.event.value = "";
	sender.BoraPgm.value = me;
	sender.action = me;
	sender.submit();


}		

function afterSearchData() {
	return true;
}

function NavigatorSearch(SearchCondition)  
{
	
	var me = BoraScreen.getAction();
	
	sender.target ="_self";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.BoraSDef.value = "";
	sender.BoraFunc.value = "Search";
	sender.initCondition.value = SearchCondition;
	sender.event.value = "";
	sender.BoraPgm.value = me;
	sender.action = me;
	sender.submit();

}		

function JumpBack()  
{
	var me = BoraScreen.getAction();
	
	sender.target ="_self";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.BoraSDef.value = "";
	sender.BoraFunc.value = "Back";
	sender.initCondition.value = "";
	sender.event.value = "";
	sender.BoraPgm.value = me;
	sender.action = me;
	sender.submit();
	
}		

function Jump(JumpId)  
{
	//if(!beforeJump()) return;
	
	var record_counter = BoraScreen.getScreenInfo(1, "record_counter");
	var column_counter = BoraScreen.getScreenInfo(1, "column_counter");

	var BeforeKeyList = "";
	var BeforeKeyDBList = "";
	var BeforeKeyValue = "";
		
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		var metaisNumber = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isNumber');
		var metaname = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('name');
		var metaisSearchKey = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isSearchKey');
		var metainput_type = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('input_type');
		var metaDBFIELD_NAME = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('DBFIELD_NAME');
		var metaisReadOnly = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isReadOnly');
		var metaisPK = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isPK');
		var metaisVisible = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isVisible');
		var metaDEFAULT_VALUE = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('DEFAULT_VALUE');
		var metaisAutoKey = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isAutoKey');
		var metaisMandatory = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isMandatory');
		var metatooltip = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('tooltip');
		var metaisSave = document.getElementById("S" + 1 + "_column_info_" + kk).getAttribute('isSave');		
		
		if (metaisSearchKey == "y") {
			var ele = document.getElementById(BoraF.getStringId(1, 1, metaname)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (metainput_type == "amount" )  fldvalue = BoraString.Replace(fldvalue.toString(),",","");
			
			BeforeKeyList += "^" + metaname + "|" + fldvalue;	
			
		}	
	}				
	
	var current_page = BoraScreen.getScreenInfo(1, "current_page");
	if (parseInt(current_page) >= 1) BeforeKeyList += "^BoraCurrentPage|" + current_page;
	
	BeforeKeyList += "^BoraConditionYN|Y";
	BeforeKeyList += "^";
	
	if (SystemAlertDisplay) alert('bb'+BeforeKeyList);
	
	var me = BoraScreen.getAction();
			
	sender.target ="_self";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.BoraSDef.value = "";
	sender.BoraFunc.value = "Jump";
	sender.initCondition.value = "";
	sender.BoraBeforeCondition.value = BeforeKeyList;
	sender.event.value = "";
	sender.BoraBeforePgm.value = me;
	sender.action =  JumpId + ".asp";
	sender.submit();
		
}


function PrintXml(no)  
{
	//if(!beforePrintXml()) return;
	
	var ddCondition = dataProc(no);
	
	if(!ddCondition) {
		return;
	}
	
	SendValue = "";
	SendValue += ddCondition.getDataDictionaryId() + "^^Proc";
	SendValue += ddCondition.getParaValues() + "^^Para";
	
	
	var me = BoraScreen.getAction();
	var ddUrl ="";
	
	ddUrl += BoraString.Replace(me, ".asp", "" ) + "_Xml.asp";
	ddUrl += "?BoraSDef=" + SendValue; 
	
	if (SystemAlertDisplay) alert('aa7'+ddUrl);
	
	//ddUrl = BoraEncode(ddUrl);
	
	var strRpxName = ddCondition.getRpx() + ".rpx";
	
	ViewerReport_New(strRpxName, ddUrl);
	
	//var returnValue = window.open(ddUrl,"_blank","scrollbars=auto,center=yes,border=thin,help=no,status=no,toolbar=no,menubar=yes,resizable=yes");
	
	/*
	sender.target ="_blank";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.BoraSDef.value = SendValue;
	sender.BoraFunc.value = "Exec";
	sender.initCondition.value = "";
	sender.BoraBeforeCondition.value = "";
	sender.event.value = "";
	sender.BoraBeforePgm.value = me;
	sender.action =  BoraString.Replace(me, ".asp", "" ) + "_Xml.asp";
	sender.submit();
	
	*/		
}

function Excel2(no)  
{
	//if(!beforeExcel2()) return;
	
	var ddCondition = dataExcel2(no);
	
	if(!ddCondition) {
		return;
	}
		
	if (ddCondition.getSheet() == "" || !isFinite(ddCondition.getSheet()) || parseInt(ddCondition.getSheet()) == 0) {
		alert("시트번호에 숫자를 지정하십시요");
		return;
	}
	
	SendValue = "";
	SendValue += ddCondition.getDataDictionaryId() + "^^Proc";
	SendValue += ddCondition.getParaValues() + "^^Para";
	SendValue += ddCondition.getRpx() + "^^FormID";
	SendValue += ddCondition.getSheet() + "^^FormSheetNo";
	
	var me = BoraScreen.getAction();
	
	var ddUrl ="";
	
	ddUrl += BoraString.Replace(me, ".asp", "" ) + "_Excel2.asp";
	ddUrl += "?BoraSDef=" + SendValue; 
	//alert(ddUrl);
	if (SystemAlertDisplay) alert('cc'+ddUrl);
	
	var returnValue = window.open(ddUrl,"_blank","scrollbars=auto,center=yes,border=thin,help=no,status=no,toolbar=no,menubar=yes,resizable=yes");
	
	/*
	sender.target ="_blank";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.BoraSDef.value = SendValue;
	sender.BoraFunc.value = "Exec";
	sender.initCondition.value = "";
	sender.BoraBeforeCondition.value = "";
	sender.event.value = "";
	sender.BoraBeforePgm.value = me;
	sender.action =  BoraString.Replace(me, ".asp", "" ) + "_Xml.asp";
	sender.submit();
	
	*/		
}




