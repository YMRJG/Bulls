
function PayDate() {}
PayDate.splitDate = function(dateString) {
	if(dateString.length == 10 || dateString.length == 7) {
		return dateString.split(DATE_SEPARATOR);
	} else if(dateString.length == 8) {
		return new Array(dateString.substring(0, 4),dateString.substring(4, 6), dateString.substring(6,8));
	} else if(dateString.length == 6) {
		return new Array(dateString.substring(0, 4),dateString.substring(4, 6));
	}
}

PayDate.addMonth = function(dateString, addValue) {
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

PayDate.addDate = function(date, type, value) {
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

PayDate.betweenDate = function(dateFrom, dateTo, type, dif) {
	if(dateFrom > dateTo) return false;
	return this.addDate(dateFrom, type, dif) >= dateTo;
}

PayDate.makeDate = function(value, type) {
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
PayDate.betweenDateField = function(fromName, toName, type, dif) {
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
PayDate.lastDay = function(dateString) {
	var val = this.splitDate(dateString);
	if(dateString.length == 4) return dateString + "1231";
	var firstDay = this.addMonth(val[0] + DATE_SEPARATOR + val[1] + DATE_SEPARATOR + "01", 1);
	val = this.splitDate(firstDay);
	firstDay = new Date((val[0] + DATE_SEPARATOR+ val[1] + DATE_SEPARATOR + val[2]).replace(new RegExp(DATE_SEPARATOR, "g"),"/"));
	firstDay.setTime(firstDay.getTime() - 86400000);
	return String(firstDay.getFullYear()) + PayString.format(String(firstDay.getMonth() + 1), 2) + PayString.format(String(firstDay.getDate()), 2);
}
PayDate.firstDay = function(dateString) {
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
	
	PayScreen.initializeScreenInfo();
	
	//ScreenFieldCheck();
	
	setPKList();
	setPKReadOnly();
	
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
		
		var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
		var column_counter = PayScreen.getScreenInfo(ii, "column_counter");
		
		for(var jj = 1; jj <= record_counter ; jj++) {
			
			for(var kk = 0; kk < column_counter; kk++) {
				
				var meta = document.getElementById("S" + ii + "_column_info_" + kk);
				
				var eleId = PayF.getStringId(ii, jj, meta.name);
				//alert(column_counter + " " + kk + " " + meta.name + " " + eleId);
				
				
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
		var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
		var column_counter = PayScreen.getScreenInfo(ii, "column_counter");
		
		PayScreen.setScreenInfo(ii, "currentRowCnt", record_counter);
		
		for(var jj = 1; jj <= record_counter; jj++) {
			
			var PayMode = PayF.getDetailValue(ii, jj, "Pay_MODE");
			
			for(var kk = 0; kk < column_counter; kk++) {
			
				var meta = document.getElementById("S" + ii + "_column_info_" + kk);
				
				if (meta.name == ""){
					alert("meta infomation not found -> " + "S" + ii + "_column_info_" + kk);
				}
					
				var field = document.getElementById(PayF.getStringId(ii, jj, meta.name)); 
				var fldvalue = FieldController.getFieldValue(field);
				
				if 	(field == null) alert(meta.name);
				
				FieldController.setFieldValue(field, fldvalue, "init");
				FieldController.setDefaultValue(field);
				
				if (meta.isReadOnly != "y") FieldController.setFieldReadOnly(field, false); 
				if (meta.isReadOnly == "y") FieldController.setFieldReadOnly(field, true); 
						
				if (PayMode == STATUS_NORMAL && meta.isPK =="y") FieldController.setFieldReadOnly(field, true); 
				if (meta.isPK =="y") pkList[pkList.length] = meta.name;	
				
				if (meta.isReadOnly == "y" || field.tabIndex == -1 || meta.isVisible == "n" || FieldController.isReadOnly(field)){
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
		PayScreen.setScreenInfo(ii, "pk_col_list", pkList);
	}	
	
	var screenList = document.getElementsByTagName("screen");
	
	for(var ii = 1; ii <= screenList.length; ii++) {
		PayScreen.setScreenInfo(ii, "LastTabIndex", LastTabIndex);
		PayScreen.setScreenInfo(ii, "FirstTabIndexId", FirstTabIndexId);
	}	
	
}

function setScreenDefaultValue()  
{
	try	{
		
		var screenList = document.getElementsByTagName("screen");
		var screenListCnt = screenList.length;
			
		for(var ii = 1; ii <= screenListCnt; ii++) {
			
			var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
			var column_counter = PayScreen.getScreenInfo(ii, "column_counter");
			
			for(var jj = 1; jj <= record_counter ; jj++) {
				
				var PayMode = PayF.getDetailValue(ii, jj, "Pay_MODE");
				
				if (PayMode == ""){
					for(var kk = 0; kk < column_counter; kk++) {
					
						var meta = document.getElementById("S" + ii + "_column_info_" + kk);
						var eleId = PayF.getStringId(ii, jj, meta.name);
						var ele = document.getElementById(eleId);
						
						if (meta.DEFAULT_VALUE != null && meta.DEFAULT_VALUE != "undefine" && meta.DEFAULT_VALUE != ""){
							FieldController.setFieldValue(ele, meta.DEFAULT_VALUE, "edit");	
						}
							
					}
					
					PayF.setDetailValue(ii, jj, "Pay_MODE","");
					PayF.setDetailValue(ii, jj, "Pay_CONFIRM","N");
					
				}	
			}
		}
		
		return;
		
	}	
	catch(e) {
		alert(e.description);
	}
}


function setPKReadOnly() {
	
	var screenList = document.getElementsByTagName("screen");
	
	//alert("setPKReadOnly");
	
	for(var ii = 1; ii <= screenList.length; ii++) {
		
		var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
		var pk_col_list = PayScreen.getScreenInfo(ii, "pk_col_list");
		
		for(var jj = 1; jj <= record_counter; jj++) {
			var PayMode = PayF.getDetailValue(ii, jj, "Pay_MODE");
			
			if (PayMode == STATUS_NORMAL){ 
				for(var k = 0;  k < pk_col_list.length ; k++) {
					
					var metaId = PayF.getStringId(ii, jj, pk_col_list[k]);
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
		
		var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
		var column_counter = PayScreen.getScreenInfo(ii, "column_counter");
		
		for(var jj = 1; jj <= record_counter; jj++) {
				
			for(var kk = 0; kk < column_counter; kk++) {
				
				var meta = document.getElementById("S" + ii + "_column_info_" + kk);
				var field = document.getElementById(PayF.getStringId(ii, jj, meta.name)); 
				var fldvalue = FieldController.getFieldValue(field);
	
				var PayMode = PayF.getDetailValue(ii, jj, "Pay_MODE");
				
				if (PayMode == STATUS_NORMAL){ 
				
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


function PayF() {}

getLastRowCnt = function(SheetNo){
	
	return PayScreen.getScreenInfo(SheetNo, "record_counter");
	
}

getCurrentRowCnt = function(SheetNo){
	
	return PayScreen.getScreenInfo(SheetNo, "currentRowCnt");
	
}

getSendValue = function(fldname){

	var myReg = /\bS([0-9]+)_(\w+)\b/gi;
	myReg.test(fldname);
	
	var SheetNo = RegExp.$1;
	var fieldName = RegExp.$2;
	
	var RowCnt = PayScreen.getScreenInfo(SheetNo, "currentRowCnt");

	var dum = "";
	
	var ele = document.getElementById(PayF.getStringId(SheetNo, RowCnt, fieldName)); 
	
	var meta = document.getElementById(ele.meta_id);
	
	var fldvalue = FieldController.getFieldValue(ele);
	
	if (fldvalue == null) fldvalue = "";
				
	(meta.input_type == "amount") ? dum = "" : dum = "'";
	
	if (meta.input_type == "amount" )  fldvalue = PayString.Replace(fldvalue.toString(),",","");
	
	if (meta.isNumber == "y" && fldvalue == "") fldvalue == "0";
	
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
	
	var RowCnt = PayScreen.getScreenInfo(SheetNo, "currentRowCnt");
				
	var fldvalue = PayF.getDetailValue(SheetNo, RowCnt, fieldName);
	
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
				
	var fldvalue = PayF.getDetailValue(SheetNo, RowCnt, fieldName);
	
	if (fldvalue == "undefine" || fldvalue == null) {
		return "";
	}
	else
	{
		return fldvalue;
	}
}


PayF.getDetailValue = function(SheetNo, RowCnt, fieldName) {
	
	var metaId = this.getStringId(SheetNo, RowCnt, fieldName);
	
	return this.getByIdValue(metaId);
}

PayF.getByIdValue = function(metaId) {
	
	var ele = document.getElementById(metaId);
	
	if(ele == null || typeof(ele) == "undefined") return alert("필드id를 확인 하십시요 -> " + metaId);
	
	return FieldController.getElementValue(ele);
}


PayF.getStringId = function(SheetNo, RowCnt, fieldName) {
	return "S" + SheetNo + "_TROW" + RowCnt + "_" + fieldName;
}

setValue = function(fldname, fldvalue){

	var myReg = /\bS([0-9]+)_(\w+)\b/gi;
	myReg.test(fldname);
	
	var SheetNo = RegExp.$1;
	var fieldName = RegExp.$2;
	
	var RowCnt = PayScreen.getScreenInfo(SheetNo, "currentRowCnt");
				
	PayF.setDetailValue(SheetNo, RowCnt, fieldName, fldvalue);
	
	return;
}

setFieldValue = function(fldname, RowCnt, fldvalue){

	var myReg = /\bS([0-9]+)_(\w+)\b/gi;
	myReg.test(fldname);
	
	var SheetNo = RegExp.$1;
	var fieldName = RegExp.$2;
				
	PayF.setDetailValue(SheetNo, RowCnt, fieldName, fldvalue);
	
	return;
}



PayF.setDetailValue = function(SheetNo, RowCnt, fieldName, fldvalue) {
	
	var metaId = this.getStringId(SheetNo, RowCnt, fieldName);
	
	this.setByIdValue(metaId, fldvalue);
	
	return;
}

PayF.setByIdValue = function(metaId, fldvalue) {
	
	var ele = document.getElementById(metaId);
	
	if(ele == null || typeof(ele) == "undefined") return alert("필드id를 확인 하십시요 -> " + metaId);
	
	FieldController.setFieldValue(ele, fldvalue, "edit");
	
	return;
}



function PayScreen() {}

PayScreen.initializeScreenInfo = function() {
	document.body.attachEvent ('onkeydown', move);
}


PayScreen.getScreenInfo = function(SheetNo, attributeName) {
	
	var screen = document.getElementById("screen_" + SheetNo );
	
	if (screen == null) return alert("not found SheetNo " + SheetNo);
	
	return screen.getAttribute(attributeName);
	
}

PayScreen.setScreenInfo = function(SheetNo, attributeName, value) {
	var screen = document.getElementById("screen_" + SheetNo );
	screen.setAttribute(attributeName, value);
}

PayScreen.getColumnInfo = function(SheetNo, ColNo, attributeName) {
	
	var screen = document.getElementById("S" + SheetNo + "_column_info_" + ColNo );
	
	return screen.getAttribute(attributeName);
	
}

PayScreen.setColumnInfo = function(SheetNo, attributeName, value) {
	var screen = document.getElementById("screen_" + SheetNo );
	screen.setAttribute(attributeName, value);
}

PayScreen.getAction = function() {
	var menuReg = /\/([0-9a-zA-Z]+.asp)/;
	menuReg.test(window.location.href);
	return RegExp.$1;
}

PayScreen.getSheetNo = function(metaid) {
	var pos = metaid.indexOf("_");
	var SheetId = metaid.substr(0, pos);
	
	//return SheetId;
	
	return PayString.Replace(SheetId, "S", "");
	
}


PayScreen.getRowCnt = function(metaid) {
	var pos = metaid.indexOf("_TROW");
	var pos1 = metaid.indexOf("_", pos + 1);
	var RowCnt = metaid.substr(pos, pos1 - pos);
	
	return PayString.Replace(RowCnt, "_TROW", "");
}


PayScreen.getMasterFieldList = function() {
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


function PayString() {}

PayString.startWith = function(source, target) {
	if(source == null || target == null) return false;
	return source.indexOf(target) == 0;
}

PayString.Replace = function(ss, regs, rs ){

   var re = new RegExp(regs,"ig");
   
   r = ss.replace(re, rs);     
   
   return(r);                   
}

PayString.ltrim = function(str) {
        var s = new String(str); 
        if (s.substr(0,1) == " ") 
                return this.ltrim(s.substr(1)); 
        else 
                return s.toString();
} 

PayString.rtrim = function(str) {
        var s = new String(str); 
        if(s.substr(s.length-1,1) == " ") 
                return this.rtrim(s.substring(0, s.length-1)) 
        else 
                return s.toString();
} 

PayString.trim = function(str) {
        return this.ltrim(this.rtrim(str)); 
} 

PayString.format = function(value, length) {
	var ii = 0;
	var formatValue = "";
	for(; ii < length - value.length ; ii++) {
		formatValue = formatValue + "0";
	}
	formatValue = formatValue + value;
	return formatValue;
}

PayString.removeString = function(sourceValue, targetValue) {
	var re = new RegExp(targetValue,"ig");
	return sourceValue.replace(re, "");
}




function PaySheet() {}

PaySheet.selectAll = function() {
	
	var ele = event.srcElement;
	var eletTBLName = ele.id.substr(0,2) + "_TABLE";
	
	var eleTBL = document.getElementById(eletTBLName);
	
	var Chkid = ele.id.substr(0,2) + "_TROW";
	
	for(var ii = 1 ; ii < eleTBL.rows.length ; ii++) {
		
		var eleChk = document.getElementById(Chkid + ii + "_Pay_CONFIRM");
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
	
	var rcnt = PayScreen.getScreenInfo(SheetNo, "record_counter");
	
	for(var i=1;i<=rcnt;i++){
		var PayConfirm = getFieldValue("S" + SheetNo + "_Pay_CONFIRM",i);
		var PayMode = getFieldValue("S" + SheetNo + "_Pay_MODE",i);
		if(PayConfirm =="Y" && PayMode == STATUS_NORMAL){
			
			PayScreen.setScreenInfo(SheetNo,"currentRowCnt", i);
			
			PayTable.RowCopy(SheetNo);
			
			setFieldValue("S" + SheetNo + "_Pay_CONFIRM",i,"N");
		}
	}
}

function PayTable() {}


PayTable.RowCopy = function(SheetNo)  
{

	var beforeRowCnt = PayScreen.getScreenInfo(SheetNo,"currentRowCnt");
	//alert(beforeRowCnt);
	PayTable.RowInsertMain(SheetNo);
	
	var record_counter = PayScreen.getScreenInfo(SheetNo,"record_counter");
	var column_counter = PayScreen.getScreenInfo(SheetNo, "column_counter");
	
	for(var kk = 0; kk < column_counter; kk++) {
		var meta = document.getElementById("S" + SheetNo + "_column_info_" + kk);
		var bef = document.getElementById(PayF.getStringId(SheetNo, beforeRowCnt, meta.name));
		var aft = document.getElementById(PayF.getStringId(SheetNo, record_counter, meta.name));

		var beffldvalue = FieldController.getFieldValue(bef);
		
		if (meta.name != "Pay_CONFIRM" && meta.name != "Pay_MODE" && meta.name != "Pay_SER"){
			FieldController.setFieldValue(aft, beffldvalue, "edit")
		}	
	}
	
}

PayTable.RowInsert = function(SheetNo)  
{
	if (!beforeRowInsert(SheetNo)) return;
	
	PayTable.RowInsertMain(SheetNo);
	
	afterRowInsert(SheetNo);
	
}

PayTable.RowInsertMain = function(SheetNo)  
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
			
			var column_name = PayScreen.getColumnInfo(SheetNo, ii, "name");
			
			//alert(column_name);
			
			oCol.id = TdId + column_name;
			 
			oCol.name = oCol.id
				
			oCol.className = child_info.className;
				
			oCol.style.display = child_info.style.display;
			oCol.style.textAlign = child_info.style.textAlign;
				
			oCol.innerHTML = child_info.outerHTML;
			//유준상 디버깅
			//alert(child_info.outerHTML);
			for (var jj = 0 ; jj < child_info.childNodes.length ; jj++) {
				
				var colummn_info = child_info.childNodes[jj];		
				var cell_info = oCol.childNodes[jj];		
				
				
				cell_info.id = InsertRowId + "_" + column_name;
				cell_info.name = SheetId + "_" + column_name;
		
				if (cell_info.name.indexOf("Pay_CONFIRM") != -1){
					FieldController.setFieldValue(cell_info, 0, "create")
				}
				else
				
				if (cell_info.name.indexOf("Pay_SER") != -1){
					FieldController.setFieldValue(cell_info, parseInt(cell_info.value) + 1, "create")
				}
				
				else
				
				if (cell_info.name.indexOf("Pay_MODE") != -1){
					FieldController.setFieldValue(cell_info, "", "create")
				}
				
				else {
					FieldController.setFieldValue(cell_info, "", "create")
					FieldController.setFieldReadOnly(cell_info, false); 
					
					var isReadOnly = PayScreen.getColumnInfo(SheetNo, ii, "isReadOnly");
					
					if (isReadOnly == "y"){
						FieldController.setFieldReadOnly(cell_info, true); 
					}	
					
					if (colummn_info.type == "select-one") cell_info.firstChild.selected = true;
					
					//var metaid = colummn_info.meta_id;
					
					if (colummn_info.meta_id != null){
					
						var metaEle = document.getElementById(colummn_info.meta_id);
						
						if (metaEle.DEFAULT_VALUE != null && metaEle.DEFAULT_VALUE != "undefine" && metaEle.DEFAULT_VALUE != ""){
							FieldController.setFieldValue(cell_info, metaEle.DEFAULT_VALUE, "edit");	
						}
					}
					
				}
			}
		}
		
		PayScreen.setScreenInfo(SheetNo, "record_counter", InsertRowCnt);
		PayScreen.setScreenInfo(SheetNo, "currentRowCnt", InsertRowCnt);
		
		var column_counter = PayScreen.getScreenInfo(SheetNo, "column_counter");
		var LastTabIndex = PayScreen.getScreenInfo(SheetNo, "LastTabIndex");
				
		for(var kk = 0; kk < column_counter; kk++) {
			var meta = document.getElementById("S" + SheetNo + "_column_info_" + kk);
			var ele = document.getElementById(PayF.getStringId(SheetNo, InsertRowCnt, meta.name));
			
			//if (meta.isReadOnly != "y" && ele.tabIndex != -1){
			//if (meta.isReadOnly != "y" ){
			//		LastTabIndex += 1;
			//		ele.tabIndex = parseInt(LastTabIndex);
			//	}	
				
			if (meta.isReadOnly == "y" || meta.isVisible == "n" || meta.name == "Pay_CONFIRM" || meta.name == "Pay_MODE" ||meta.name == "Pay_SER"){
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
			PayScreen.setScreenInfo(ii, "LastTabIndex", LastTabIndex);
		}
		
		for(var kk = 0; kk < column_counter; kk++) {
			var meta = document.getElementById("S" + SheetNo + "_column_info_" + kk);
			var ele = document.getElementById(PayF.getStringId(SheetNo, InsertRowCnt, meta.name)); 
			
			if (ele.readOnly == false && ele.tabIndex != -1 && meta.isVisible == "y"){
				
				ele.focus();
				break;
			}			
		}
		
		INQUIREMODE = false;
						
		return;
		
	}	
	catch(e) {
		alert(e.description);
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
			
			var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
			var column_counter = PayScreen.getScreenInfo(ii, "column_counter");
			
			for(var jj = 1; jj <= record_counter; jj++) {
				
				for(var kk = 0; kk < column_counter; kk++) {
				
					var PayMode = PayF.getDetailValue(ii, jj, "Pay_MODE");
					
					var meta = document.getElementById("S" + ii + "_column_info_" + kk);
					var ele = document.getElementById(PayF.getStringId(ii, jj, meta.name));
					
					if (meta.isReadOnly != "y") FieldController.setFieldReadOnly(ele, false); 
					if (meta.isReadOnly == "y") FieldController.setFieldReadOnly(ele, true); 
					
					if (meta.isReadOnly == "y" || meta.isVisible == "n" || meta.name == "Pay_CONFIRM" || meta.name == "Pay_MODE" ||meta.name == "Pay_SER"){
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
					
					if (meta.isSearchKey != "y"){
						if (ele.type == "checkbox"){
							FieldController.setFieldValue(ele, "N", "create");
						}
						else 
						if (meta.name == "Pay_SER"){
							FieldController.setFieldValue(ele, jj, "create");
						}	
						else{
							FieldController.setFieldValue(ele, "", "create");
						}
						
						if (ele.type == "select-one") ele.firstChild.selected = true;
						
						if (meta.DEFAULT_VALUE != null && meta.DEFAULT_VALUE != "undefine" && meta.DEFAULT_VALUE != ""){
							FieldController.setFieldValue(ele, meta.DEFAULT_VALUE, "edit");	
						}
					}
						
				}
			}
		}
		
		if (screenListCnt > 1) {
			
			for(var ii = 2; ii <= screenListCnt; ii++) {
			
				var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
				
				if (record_counter > 1){
					var TableId = "S" + ii + "_TABLE";
					var eleTBL = document.getElementById(TableId);
					
					if (eleTBL != null && typeof(eleTBL) != "undefined") {
						for(var jj = record_counter; jj > 1; jj--) {
						
							eleTBL.deleteRow(jj);
						}
					}
					
					PayScreen.setScreenInfo(ii, "record_counter", "1");
					PayScreen.setScreenInfo(ii, "currentRowCnt", "1");
				}
				
				var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
				var column_counter = PayScreen.getScreenInfo(ii, "column_counter");
				for(var jj = 1; jj <= record_counter; jj++) {
				
					for(var kk = 0; kk < column_counter; kk++) {
					
						var PayMode = PayF.getDetailValue(ii, jj, "Pay_MODE");
						
						var meta = document.getElementById("S" + ii + "_column_info_" + kk);
						var ele = document.getElementById(PayF.getStringId(ii, jj, meta.name));
						
						if (ele.type == "checkbox"){
							FieldController.setFieldValue(ele, "N", "create");
						}
						else 
						if (meta.name == "Pay_SER"){
							FieldController.setFieldValue(ele, jj, "create");
						}	
						else{
							FieldController.setFieldValue(ele, "", "create");
						}
						
						if (ele.type == "select-one") ele.firstChild.selected = true;
						if (meta.isReadOnly != "y") FieldController.setFieldReadOnly(ele, false); 
						if (meta.isReadOnly == "y") FieldController.setFieldReadOnly(ele, true); 
						
						if (meta.isReadOnly == "y" || meta.isVisible == "n" || meta.name == "Pay_CONFIRM" || meta.name == "Pay_MODE" ||meta.name == "Pay_SER"){
					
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
								
						if (meta.DEFAULT_VALUE != null && meta.DEFAULT_VALUE != "undefine" && meta.DEFAULT_VALUE != ""){
							FieldController.setFieldValue(ele, meta.DEFAULT_VALUE, "edit");	
						}
						
					}
				}		
			}
		}
		
		var screenList = document.getElementsByTagName("screen");
	
		for(var ii = 1; ii <= screenList.length; ii++) {
			PayScreen.setScreenInfo(ii, "LastTabIndex", LastTabIndex);
			PayScreen.setScreenInfo(ii, "FirstTabIndexId", FirstTabIndexId);
		}	
			
		var ele = document.getElementById("PAGE_NABIGATOR");
		if (ele != null) ele.style.display = "none";
		
		setFirstFieldFocus();
		
		INQUIREMODE = false;

		afterOpNew();
								
		return;
		
	}	
	catch(e) {
		alert(e.description);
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

	var record_counter = PayScreen.getScreenInfo(1, "record_counter");
	var column_counter = PayScreen.getScreenInfo(1, "column_counter");
	
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		
		var PayMode = PayF.getDetailValue(1, 1, "Pay_MODE");
		
		(meta.isNumber == "y") ? dum = "" : dum = "'";
		
		if (meta.isPK == "y") {
			var ele = document.getElementById(PayF.getStringId(1, 1, meta.name)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (fldvalue == null) fldvalue ="";
						
			(meta.input_type == "amount") ? dum = "" : dum = "'";
			if (meta.input_type == "amount" ) fldvalue = PayString.Replace(fldvalue.toString(),",","");
			
			if (meta.isNumber == "y" && (fldvalue == "" || fldvalue == null)) fldvalue = "0";
			
			if (PayMode == STATUS_INSERT && meta.isAutoKey == "y"){
				fldvalue = "AUTOKEY";
			}
			if (PayMode == "" && meta.isAutoKey == "y"){
				fldvalue = "AUTOKEY";
			}	
			else	
			if(meta.isPK == "y" || meta.isMandatory =="y") {
				if ((meta.isNumber == "y" && (fldvalue == "" || fldvalue == "0")) || (meta.isNumber != "y" && fldvalue == "")){   
				alert("필수항목을 입력하십시요(" +  meta.tooltip + ")");
				ele.focus();
				return;
				}
			}
			
		}	
	}		
	
	var SendValue =  "";
		
	var screenList = document.getElementsByTagName("screen");
	
	for(var ii = 1; ii <= screenList.length; ii++) {
		
		var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
		var column_counter = PayScreen.getScreenInfo(ii, "column_counter");
		var pk_col_list = PayScreen.getScreenInfo(ii, "pk_col_list");
		
		for(var jj = 1; jj <= record_counter; jj++) {
			
			var RecordValue =  "";
			var PayConfirm = PayF.getDetailValue(ii, jj, "Pay_CONFIRM");
			var PayMode = PayF.getDetailValue(ii, jj, "Pay_MODE");
			var PaySER = PayF.getDetailValue(ii, jj, "Pay_SER");
			
			if (PayConfirm == "Y" && (PayMode == STATUS_UPDATE||PayMode == STATUS_INSERT)){
				
				var ColumnValue = ""
				var PKValue = ""
				
				for(var kk = 0; kk < column_counter; kk++) {
					
					var dum = "";
						
					var meta = document.getElementById("S" + ii + "_column_info_" + kk);
					
					(meta.input_type == "amount") ? dum = "" : dum = "'";
					
					if (meta.isPK == "y") {
						var ele = document.getElementById(PayF.getStringId(ii, jj, meta.name)); 
						var fldvalue = FieldController.getFieldValue(ele);
						
						if (PayMode == STATUS_INSERT && meta.isAutoKey == "y"){
							fldvalue = "AUTOKEY";
						}	

						if (meta.input_type == "amount" )  fldvalue = PayString.Replace(fldvalue.toString(),",","");
						
					}	
			
					
					if (meta.isSave == "y" ) {
						var ele = document.getElementById(PayF.getStringId(ii, jj, meta.name)); 
						var fldvalue = PayString.trim(FieldController.getFieldValue(ele));
						
						if (fldvalue == null) fldvalue ="";

						if (PayMode == STATUS_INSERT && meta.isAutoKey == "y"){
							fldvalue = "AUTOKEY";
						}	
						
						if (PayMode == STATUS_NORMAL && meta.isAutoKey == "y"){
							fldvalue = "AUTOKEY";
						}	
				
						(meta.input_type == "amount") ? dum = "" : dum = "'";
						
						if (meta.input_type == "amount" )  fldvalue = PayString.Replace(fldvalue.toString(),",","");
						
						if (meta.input_type == "amount" && (fldvalue == "" || fldvalue == null)) fldvalue = "0";
						
						if(meta.isPK == "y" || meta.isMandatory =="y") {
							if ((meta.isNumber == "y" && (fldvalue == "" || fldvalue == "0")) || (meta.isNumber != "y" && fldvalue == "")){   
								alert("필수항목을 입력하십시요(" +  meta.tooltip + ")");
								ele.focus();
								return;
							}
						}
						
					}
					
				}	
			}
		}	

	}
	
	if(!beforeSendData()) return;

	var record_counter = PayScreen.getScreenInfo(1, "record_counter");
	var column_counter = PayScreen.getScreenInfo(1, "column_counter");
	
	var masterPK = "";
	
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		
		var PayMode = PayF.getDetailValue(1, 1, "Pay_MODE");
		
		(meta.isNumber == "y") ? dum = "" : dum = "'";
		
		if (meta.isPK == "y") {
			var ele = document.getElementById(PayF.getStringId(1, 1, meta.name)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (fldvalue == null) fldvalue ="";
						
			(meta.input_type == "amount") ? dum = "" : dum = "'";
			if (meta.input_type == "amount" ) fldvalue = PayString.Replace(fldvalue.toString(),",","");
			
			if (meta.isNumber == "y" && (fldvalue == "" || fldvalue == null)) fldvalue = "0";
			
			if (PayMode == STATUS_INSERT && meta.isAutoKey == "y"){
				fldvalue = "AUTOKEY";
			}
			if (PayMode == "" && meta.isAutoKey == "y"){
				fldvalue = "AUTOKEY";
			}	
			else	
			if(meta.isPK == "y" || meta.isMandatory =="y") {
				if ((meta.isNumber == "y" && (fldvalue == "" || fldvalue == "0")) || (meta.isNumber != "y" && fldvalue == "")){   
				alert("필수항목을 입력하십시요(" +  meta.tooltip + ")");
				ele.focus();
				return;
				}
			}
						
			masterPK += "^" + meta.DBFIELD_NAME + "|" + dum + fldvalue + dum;	
		}	
	}		
	
	var SendValue =  "";
		
	var screenList = document.getElementsByTagName("screen");
	
	for(var ii = 1; ii <= screenList.length; ii++) {
		
		var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
		var column_counter = PayScreen.getScreenInfo(ii, "column_counter");
		var pk_col_list = PayScreen.getScreenInfo(ii, "pk_col_list");
		
		for(var jj = 1; jj <= record_counter; jj++) {
			
			var RecordValue =  "";
			var PayConfirm = PayF.getDetailValue(ii, jj, "Pay_CONFIRM");
			var PayMode = PayF.getDetailValue(ii, jj, "Pay_MODE");
			var PaySER = PayF.getDetailValue(ii, jj, "Pay_SER");
			
			if (PayConfirm == "Y" && (PayMode == STATUS_UPDATE||PayMode == STATUS_INSERT)){
				
				var ColumnValue = ""
				var PKValue = ""
				
				for(var kk = 0; kk < column_counter; kk++) {
					
					var dum = "";
						
					var meta = document.getElementById("S" + ii + "_column_info_" + kk);
					
					(meta.input_type == "amount") ? dum = "" : dum = "'";
					
					if (meta.isPK == "y") {
						var ele = document.getElementById(PayF.getStringId(ii, jj, meta.name)); 
						var fldvalue = FieldController.getFieldValue(ele);
						
						if (PayMode == STATUS_INSERT && meta.isAutoKey == "y"){
							fldvalue = "AUTOKEY";
						}	

						if (meta.input_type == "amount" )  fldvalue = PayString.Replace(fldvalue.toString(),",","");
						
						PKValue += "^" + meta.DBFIELD_NAME + "|" + dum + fldvalue + dum;	
					}	
			
					
					if (meta.isSave == "y" ) {
						var ele = document.getElementById(PayF.getStringId(ii, jj, meta.name)); 
						var fldvalue = PayString.trim(FieldController.getFieldValue(ele));
						
						if (fldvalue == null) fldvalue ="";

						if (PayMode == STATUS_INSERT && meta.isAutoKey == "y"){
							fldvalue = "AUTOKEY";
						}	
						
						if (PayMode == STATUS_NORMAL && meta.isAutoKey == "y"){
							fldvalue = "AUTOKEY";
						}	
				
						(meta.input_type == "amount") ? dum = "" : dum = "'";
						
						if (meta.input_type == "amount" )  fldvalue = PayString.Replace(fldvalue.toString(),",","");
						
						if (meta.input_type == "amount" && (fldvalue == "" || fldvalue == null)) fldvalue = "0";
						
						if(meta.isPK == "y" || meta.isMandatory =="y") {
							if ((meta.isNumber == "y" && (fldvalue == "" || fldvalue == "0")) || (meta.isNumber != "y" && fldvalue == "")){   
							alert("필수항목을 입력하십시요(" +  meta.tooltip + ")");
							ele.focus();
							return;
							}
						}
						
						if (FieldController.isFormTagChanged(ele)) {
						/*
							if(PayMode == STATUS_INSERT){
								if(fldvalue != "" && fldvalue != null) 
									ColumnValue += "^" + meta.DBFIELD_NAME + "|" + dum + fldvalue + dum;	
							}
							else 
						*/
						
							if(PayMode == STATUS_UPDATE && meta.isPK != "y"){
									ColumnValue += "^" + meta.DBFIELD_NAME + "|" + dum + fldvalue + dum;	
							}	
							//alert(ColumnValue);
						}
						
						if(PayMode == STATUS_INSERT){
								if ((fldvalue != "" && fldvalue != null) || (meta.isAutoKey == "y"))
									ColumnValue += "^" + meta.DBFIELD_NAME + "|" + dum + fldvalue + dum;	
						}
							
						//if (PayMode == STATUS_INSERT && meta.isAutoKey == "y"){
						//	ColumnValue += "^" + meta.DBFIELD_NAME + "|" + dum + fldvalue + dum;	
						//}	
						
					}
				}
			
				if (ii == 1) PKValue = "";
				
				if (ii != 1 && PKValue == ""){
					
					alert("PK Field is Not Define in SheetNo -> " + ii);
					return; 
				}
				
				if (PayMode == STATUS_UPDATE && ColumnValue != ""){
					RecordValue += ii + "##Sheet";
					RecordValue += PaySER + "##RecordNo";
					RecordValue += PayMode + "##Mode";
					RecordValue += masterPK + PKValue + "##PK";
					RecordValue += ColumnValue;
				}
				else	
				if (PayMode == STATUS_INSERT && ColumnValue != ""){
					RecordValue += ii + "##Sheet";
					RecordValue += PaySER + "##RecordNo";
					RecordValue += PayMode + "##Mode";
					RecordValue += masterPK + PKValue + "##PK";
					if (ii != 1){
				 		RecordValue += masterPK;
				 	}
				 	
				 	RecordValue += ColumnValue;
				 		
				}
				 	
				if (RecordValue != "") SendValue += RecordValue + "##End";
				
				//if (PayString.trim(SendValue) != "") alert(SendValue);	
					
			}	
		}
	}	
	
	if (PayString.trim(SendValue) == ""){
	
		alert ("변경된 자료가 없습니다");
		setFirstFieldFocus();
		return 
	}
		
	//if(!confirm("저장 하시겠습니까2?")) return;

	if (SystemAlertDisplay) alert(SendValue);
	
	var me = PayScreen.getAction();
	
	sender.target ="result";
	//sender.target ="_blank";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.PaySDef.value = SendValue;
	sender.PayFunc.value = "SAVE";
	sender.event.value = "";
	sender.PayPgm.value = me;
	sender.action = PayString.Replace(me, ".asp", "" ) + "_Write.asp";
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
	
	var record_counter = PayScreen.getScreenInfo(1, "record_counter");
	var column_counter = PayScreen.getScreenInfo(1, "column_counter");
	
	var masterPK = "";
	
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		
		(meta.input_type == "amount") ? dum = "" : dum = "'";
		
		if (meta.isPK == "y") {
			var ele = document.getElementById(PayF.getStringId(1, 1, meta.name)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (meta.input_type == "amount" )  fldvalue = PayString.Replace(fldvalue.toString(),",","");
			
			masterPK += "^" + meta.DBFIELD_NAME + "|" + dum + fldvalue + dum;	
		}	
	}		
	
	var SendValue =  "";
		
	var screenList = document.getElementsByTagName("screen");
	
	for(var ii = screenList.length; ii >= 2; ii--) {
		
		var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
		var column_counter = PayScreen.getScreenInfo(ii, "column_counter");
		var pk_col_list = PayScreen.getScreenInfo(ii, "pk_col_list");
		
		for(var jj = 1; jj <= record_counter; jj++) {
			
			var RecordValue =  "";
			var PayConfirm = PayF.getDetailValue(ii, jj, "Pay_CONFIRM");
			var PayMode = PayF.getDetailValue(ii, jj, "Pay_MODE");
			var PaySER = PayF.getDetailValue(ii, jj, "Pay_SER");
			
			if (PayConfirm == "Y" && (PayMode != STATUS_INSERT)){
				
				var ColumnValue = ""
				var PKValue = ""
				
				for(var kk = 0; kk < column_counter; kk++) {
					
					var dum = "";
						
					var meta = document.getElementById("S" + ii + "_column_info_" + kk);
					
					(meta.input_type == "amount") ? dum = "" : dum = "'";
					
					if (meta.isPK == "y") {
						var ele = document.getElementById(PayF.getStringId(ii, jj, meta.name)); 
						var fldvalue = FieldController.getFieldValue(ele);
						
						if (meta.input_type == "amount" )  fldvalue = PayString.Replace(fldvalue.toString(),",","");
						
						PKValue += "^" + meta.DBFIELD_NAME + "|" + dum + fldvalue + dum;	
					}	
					
				}
			
				if (ii == 1) PKValue = "";
				if (ii != 1 && PKValue == ""){
					
					alert("PK Field is Not Define in SheetNo -> " + ii);
					return; 
				}
				
				RecordValue += ii + "##Sheet";
				RecordValue += PaySER + "##RecordNo";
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
	
	if (SystemAlertDisplay) alert(SendValue);
	
	if(!confirm("삭제 하시겠습니까?")) return;

	var me = PayScreen.getAction();
	
	sender.target ="result";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.PaySDef.value = SendValue;
	sender.PayFunc.value = STATUS_DELETE;
	sender.PayPgm.value = me;
	sender.event.value = "";
	sender.action = PayString.Replace(me, ".asp", "" ) + "_Write.asp";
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
	
	var record_counter = PayScreen.getScreenInfo(1, "record_counter");
	var column_counter = PayScreen.getScreenInfo(1, "column_counter");
	
	var masterPK = "";
	var masterMsg = "";
	
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		
		(meta.input_type == "amount") ? dum = "" : dum = "'";
		
		if (meta.isPK == "y") {
			var ele = document.getElementById(PayF.getStringId(1, 1, meta.name)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (meta.input_type == "amount" )  fldvalue = PayString.Replace(fldvalue.toString(),",","");
			
			masterPK += "^" + meta.DBFIELD_NAME + "|" + dum + fldvalue + dum;	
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
		
		var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
		var column_counter = PayScreen.getScreenInfo(ii, "column_counter");
		var RecordValue = "";
		
		RecordValue += ii + "##Sheet";
		RecordValue += "1" + "##RecordNo";
		RecordValue += "DEL" + "##Mode";
		RecordValue += masterPK + "##PK";
		RecordValue += "^|";
	 	
		SendValue += RecordValue + "##End";
	}	
	
	if (SystemAlertDisplay) alert(SendValue);
	
	var me = PayScreen.getAction();
	
	sender.target ="result";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.PaySDef.value = SendValue;
	sender.PayFunc.value = STATUS_DELETE;
	sender.PayPgm.value = me;
	sender.event.value = "";
	sender.action = PayString.Replace(me, ".asp", "" ) + "_Write.asp";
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
		
		var record_counter = PayScreen.getScreenInfo(ii, "record_counter");
		var column_counter = PayScreen.getScreenInfo(ii, "column_counter");
		
		for(var jj = 1; jj <= record_counter; jj++) {
			
			var PayConfirm = PayF.getDetailValue(ii, jj, "Pay_CONFIRM");
			var PayMode = PayF.getDetailValue(ii, jj, "Pay_MODE");
			
			if (PayConfirm == "Y" && (PayMode == STATUS_UPDATE||PayMode == STATUS_INSERT)){
				
				for(var kk = 0; kk < column_counter; kk++) {
					var meta = document.getElementById("S" + ii + "_column_info_" + kk);
					var ele = document.getElementById(PayF.getStringId(ii, jj, meta.name)); 
					var fldvalue = PayString.trim(FieldController.getFieldValue(ele));
					
					if (meta.name == "Pay_CONFIRM") ele.checked = false;
					if (meta.name == "Pay_MODE") ele.value = STATUS_NORMAL;
					
					FieldController.setDefaultValue(ele);
					
					if (meta.isPK == "y") FieldController.setFieldReadOnly(ele, true);
					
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
	
	var record_counter = PayScreen.getScreenInfo(1, "record_counter");
	var column_counter = PayScreen.getScreenInfo(1, "column_counter");
	
	var SearchKeyList = "";
	var SearchKeyDBList = "";
	var SearchKeyValue = "";
		
	for(var kk = 0; kk < column_counter; kk++) {
					
		var dum = "";
		var meta = document.getElementById("S" + 1 + "_column_info_" + kk);
		
		(meta.input_type == "amount") ? dum = "" : dum = "'";
		
		if (meta.isSearchKey == "y") {
			var ele = document.getElementById(PayF.getStringId(1, 1, meta.name)); 
			var fldvalue = FieldController.getFieldValue(ele);
			
			if (meta.input_type == "amount" )  fldvalue = PayString.Replace(fldvalue.toString(),",","");
			if (fldvalue == "0") fldvalue = "";
			
			SearchKeyList += "^" + meta.name + "|" + fldvalue;	
			SearchKeyDBList += "^" + meta.DBFIELD_NAME + "|" + fldvalue;
			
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
	
	if (parseInt(PageNo) >= 1) SearchKeyList += "^PayCurrentPage|" + PageNo;
	
	SearchKeyList += "^PaySelfCall|" + "Y" ;
	SearchKeyList += "^";
	
	//alert(SearchKeyList);
	
	var me = PayScreen.getAction();
	
	sender.target ="_self";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.PaySDef.value = "";
	sender.PayFunc.value = "Search";
	sender.initCondition.value = SearchKeyList;
	sender.event.value = "";
	sender.PayPgm.value = me;
	sender.action = me;
	sender.submit();


}		

function afterSearchData() {
	return true;
}

function NavigatorSearch(SearchCondition)  
{
	
	var me = PayScreen.getAction();
	
	sender.target ="_self";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.PaySDef.value = "";
	sender.PayFunc.value = "Search";
	sender.initCondition.value = SearchCondition;
	sender.event.value = "";
	sender.PayPgm.value = me;
	sender.action = me;
	sender.submit();

}		

function JumpBack()  
{
	var me = PayScreen.getAction();
	
	sender.target ="_self";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.PaySDef.value = "";
	sender.PayFunc.value = "Back";
	sender.initCondition.value = "";
	sender.event.value = "";
	sender.PayPgm.value = me;
	sender.action = me;
	sender.submit();
	
}		

function Jump(JumpId)  
{
	//if(!beforeJump()) return;
	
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
	
	var current_page = PayScreen.getScreenInfo(1, "current_page");
	if (parseInt(current_page) >= 1) BeforeKeyList += "^PayCurrentPage|" + current_page;
	
	BeforeKeyList += "^PayConditionYN|Y";
	BeforeKeyList += "^";
	
	if (SystemAlertDisplay) alert(BeforeKeyList);
	
	var me = PayScreen.getAction();
			
	sender.target ="_self";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.PaySDef.value = "";
	sender.PayFunc.value = "Jump";
	sender.initCondition.value = "";
	sender.PayBeforeCondition.value = BeforeKeyList;
	sender.event.value = "";
	sender.PayBeforePgm.value = me;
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
	
	
	var me = PayScreen.getAction();
	var ddUrl ="";
	
	ddUrl += PayString.Replace(me, ".asp", "" ) + "_Xml.asp";
	ddUrl += "?PaySDef=" + SendValue; 
	
	if (SystemAlertDisplay) alert(ddUrl);
	
	//ddUrl = PayEncode(ddUrl);
	
	var strRpxName = ddCondition.getRpx() + ".rpx";
	
	ViewerReport_New(strRpxName, ddUrl);
	
	//var returnValue = window.open(ddUrl,"_blank","scrollbars=auto,center=yes,border=thin,help=no,status=no,toolbar=no,menubar=yes,resizable=yes");
	
	/*
	sender.target ="_blank";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.PaySDef.value = SendValue;
	sender.PayFunc.value = "Exec";
	sender.initCondition.value = "";
	sender.PayBeforeCondition.value = "";
	sender.event.value = "";
	sender.PayBeforePgm.value = me;
	sender.action =  PayString.Replace(me, ".asp", "" ) + "_Xml.asp";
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
	
	var me = PayScreen.getAction();
	
	var ddUrl ="";
	
	ddUrl += PayString.Replace(me, ".asp", "" ) + "_Excel2.asp";
	ddUrl += "?PaySDef=" + SendValue; 
	//alert(ddUrl);
	if (SystemAlertDisplay) alert(ddUrl);
	
	var returnValue = window.open(ddUrl,"_blank","scrollbars=auto,center=yes,border=thin,help=no,status=no,toolbar=no,menubar=yes,resizable=yes");
	
	/*
	sender.target ="_blank";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.PaySDef.value = SendValue;
	sender.PayFunc.value = "Exec";
	sender.initCondition.value = "";
	sender.PayBeforeCondition.value = "";
	sender.event.value = "";
	sender.PayBeforePgm.value = me;
	sender.action =  PayString.Replace(me, ".asp", "" ) + "_Xml.asp";
	sender.submit();
	
	*/		
}



