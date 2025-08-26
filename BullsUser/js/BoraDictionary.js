var OPERATION_EQUALS = 0;
var OPERATION_LIKE_BOTH = 1;
var OPERATION_BETWEEN = 2;
var OPERATION_LARGE_THAN = 3;
var OPERATION_SMALL_THAN = 4;
var OPERATION_LIKE_FRONT = 5;
var OPERATION_LIKE_END = 6;
var OPERATION_NOT_EQUALS = 7;

function DataDictionary(dataDictionaryId) {
	this.dataDictionaryId = dataDictionaryId;
	this.conditions = new Array();
	this.querys = new Array();
	this.mappings = new Array();
	this.cellnames = new Array();
	this.paras = new Array();
	this.paravalues = new Array();
	this.sorts = new Array();
	this.currentfield = "";
	this.secondfield = "";
	this.sheet = "";
	this.rpx = "";
	this.controltype = "";
	this.sheetwidth = "";
	this.sheetheight = "";
	DataDictionary.prototype.addCondition = fnAddCondition;
	DataDictionary.prototype.addQuery = fnAddQuery;
	DataDictionary.prototype.addMapping = fnAddMapping;
	DataDictionary.prototype.addFieldMapping = fnAddFieldMapping;
	DataDictionary.prototype.addCellName = fnAddCellName;
	DataDictionary.prototype.addCurrentField = fnAddCurrentField;
	DataDictionary.prototype.addSecondField = fnAddSecondField;
	DataDictionary.prototype.addSheet = fnAddSheet;
	DataDictionary.prototype.addRpx = fnAddRpx;
	DataDictionary.prototype.addSheetWidth = fnAddSheetWidth;
	DataDictionary.prototype.addSheetHeight = fnAddSheetHeight;
	DataDictionary.prototype.addControlType = fnAddControlType;
	DataDictionary.prototype.addPara = fnAddPara;
	DataDictionary.prototype.addParaValue = fnAddParaValue;
	DataDictionary.prototype.addSort = fnAddSort;
	DataDictionary.prototype.getDataDictionaryId = fnGetDataDictionaryId;
	DataDictionary.prototype.getConditions = fnGetConditions;
	DataDictionary.prototype.getQuerys = fnGetQuerys;
	DataDictionary.prototype.getCellNames = fnGetCellNames;
	DataDictionary.prototype.getMappings = fnGetMappings;
	DataDictionary.prototype.getMappingPacket = fnGetMappingPacket;
	DataDictionary.prototype.getCurrentField = fnGetCurrentField;
	DataDictionary.prototype.getSecondField = fnGetSecondField;
	DataDictionary.prototype.getSheet = fnGetSheet;
	DataDictionary.prototype.getRpx = fnGetRpx;
	DataDictionary.prototype.getSheetWidth = fnGetSheetWidth;
	DataDictionary.prototype.getSheetHeight = fnGetSheetHeight;
	DataDictionary.prototype.getControlType = fnGetControlType;
	DataDictionary.prototype.getParas = fnGetParas;
	DataDictionary.prototype.getParaValues = fnGetParaValues;
	DataDictionary.prototype.getSorts = fnGetSorts;
}
function fnAddPara(fldname,fldvalue) {
	this.paras[this.paras.length] = fldname + "|" + fldvalue;
}

function fnAddParaValue(paravalue) {
	this.paravalues[this.paravalues.length] = paravalue;
}

function fnAddSort(sort) {
	this.sorts[this.sorts.length] = sort;
}

function fnAddCondition(condition) {
	this.conditions[this.conditions.length] = condition;
}
function fnAddQuery(query) {
	this.querys[this.querys.length] = query;
}
function fnAddCellName(cellname) {
	this.cellnames[this.cellnames.length] = cellname;
}

function fnAddMapping(fieldName, returnName) {

	var ele = event.srcElement;
	var SheetNo = BoraScreen.getSheetNo(ele.id);
	var RowCnt = BoraScreen.getRowCnt(ele.id);
	
	var fieldId = "S" + SheetNo + "_TROW" + RowCnt + "_" + BoraString.Replace(fieldName, "S" + SheetNo + "_", "");
	
	this.mappings[this.mappings.length] = new Array(returnName, fieldId);
	
}

function fnAddFieldMapping(fieldName, returnName, RowIndex) {
	
	var SheetNo = BoraScreen.getSheetNo(fieldName);

	if (RowIndex == "undefine" || RowIndex == null || RowIndex == "" ){
		var RowCnt = "1";
	}
	else
	{
		var RowCnt = RowIndex;
	}
	
	var fieldId = "S" + SheetNo + "_TROW" + RowCnt + "_" + BoraString.Replace(fieldName, "S" + SheetNo + "_", "");
	
	this.mappings[this.mappings.length] = new Array(returnName, fieldId);
	
}

function fnAddCurrentField(CurrentField) {
	this.currentfield = CurrentField;
}
function fnAddSecondField(SecondField) {
	this.secondfield = SecondField;
}
function fnAddSheet(Sheet) {
	this.sheet = Sheet;
}

function fnAddRpx(Rpx) {
	this.rpx = Rpx;
}

function fnAddSheetWidth(SheetWidth) {
	this.sheetwidth = SheetWidth;
}

function fnAddSheetHeight(SheetHeight) {
	this.sheetheight = SheetHeight;
}

function fnAddControlType(ControlType) {
	this.controltype = ControlType;
}

function fnGetControlType() {
	return this.controltype;
}

function fnGetSheet() {
	return this.sheet;
}

function fnGetRpx() {
	return this.rpx;
}

function fnGetSheetWidth() {
	return this.sheetwidth;
}

function fnGetSheetHeight() {
	return this.sheetheight;
}


function fnGetDataDictionaryId() {
	return this.dataDictionaryId;
}
function fnGetConditions() {
	
	var condition = "";

	for(var ii = 0 ; ii < this.conditions.length ; ii++) {
		if(ii != 0) condition += "^";
		condition += this.conditions[ii].toString();
	}
	
	return condition;
	
	//return this.conditions;
}
function fnGetQuerys() {
	
	var query ="";
	
	for(var ii = 0 ; ii < this.querys.length ; ii++) {
			if(ii != 0) query = query + "^";
			query += this.querys[ii].toString();
	}
	
	return query;	
	//return this.querys;
}
function fnGetCellNames() {
	
	var cellname ="";
	
	for(var ii = 0 ; ii < this.cellnames.length ; ii++) {
			if(ii != 0) cellname = cellname + "^";
			cellname += this.cellnames[ii].toString();
	}
	
	return cellname;	
}

function fnGetParas() {
	
	var para = "";

	for(var ii = 0 ; ii < this.paras.length ; ii++) {
		if(ii != 0) para += "^";
		para += this.paras[ii].toString();
	}
	
	return para;
	
}

function fnGetParaValues() {
	
	var paravalue = "";

	for(var ii = 0 ; ii < this.paravalues.length ; ii++) {
		if(ii != 0) paravalue += "^";
		paravalue += this.paravalues[ii].toString();
	}
	
	return paravalue;
	
}

function fnGetSorts() {
	
	var sort = "";

	for(var ii = 0 ; ii < this.sorts.length ; ii++) {
		if(ii != 0) sort += "^";
		sort += this.sorts[ii].toString();
	}
	
	return sort;
	
}

function fnGetMappings() {
	return this.mappings;
}
function fnGetMappingPacket() {
	
	var mapping = "";

	for(var ii = 0 ; ii < this.mappings.length ; ii++) {
		if(ii != 0) mapping += "^";
		mapping += this.mappings[ii][0].toString() + "|" + this.mappings[ii][1].toString();
	}
	//alert(mapping);
	return mapping;
	
}

function fnGetCurrentField() {
	return this.currentfield;
}
function fnGetSecondField() {
	return this.secondfield;
}

function Condition(fieldName, operator, value, value2) {
	this.fieldName = fieldName;
	this.operator = operator;
	this.value = value;
	
	this.betweenValue = (typeof(value2) == "undefined" ? "" : value2) ;
	
	Condition.prototype.toString = function() {
		return this.fieldName + "|" + this.operator + "|" + this.value + "|"  +  this.betweenValue;
	}
}

/*Template 관리....*/
function OpenDataDic(fieldName) {
	
	var ddCondition = dataViewerSet(fieldName);
	var currentRowIndex = BoraScreen.getScreenInfo(BoraScreen.getSheetNo(fieldName), "record_counter");
	if(!ddCondition) {
		return;
	}
	
	// 0 -- > 자료사전 id
	// 1 -- > 자료사전 조건
	// 2 --> mapping
	//var vv = FieldController.getNotFormattedValue(event.srcElement);

	var vv = FieldController.getValueForPacket(event.srcElement);
	var CurrentField = ddCondition.getCurrentField();
	
	if (CurrentField == "undefine" || CurrentField == "" || CurrentField == null){
		alert("Current field Not Defined..");
		return;
	}	
	
	var condition = ddCondition.getConditions();
	var query = ddCondition.getQuerys();
	//alert(event.srcElement.meta_id);//undefined
	var meta = document.getElementById(event.srcElement.meta_id);
	var dum = (meta.input_type == "amount") ? "" : "'";
	
	var CurrentFieldInfo = (vv == "") ? "" : CurrentField + "|" + dum + vv + dum; 
	var SecondField = ddCondition.getSecondField();
	var ddMappings = ddCondition.getMappingPacket();
	
	var ParaInfo = ddCondition.getParas();
	var SortInfo = ddCondition.getSorts();
	
	var SheetWidth = ddCondition.getSheetWidth();
	var SheetHeight = ddCondition.getSheetHeight();
	
	var ddUrl ="";
	var me = BoraScreen.getAction();
	
	ddUrl = BoraString.Replace(me, ".asp", "" ) + "_Dic.asp?event=I"; 
	ddUrl += "&CurrentFieldInfo="+ CurrentFieldInfo;
	ddUrl += "&SecondFieldInfo="+ SecondField;
	ddUrl += "&dataViewerID="+ ddCondition.getDataDictionaryId();
	ddUrl += "&formCondition="+ condition;
	ddUrl += "&formQuery=" + query;	
	ddUrl += "&MappingInfo="+ ddMappings;
	ddUrl += "&ParaInfo="+ ParaInfo;
	ddUrl += "&SortInfo="+ SortInfo;
	
	var winpar = "dialogWidth:480px; dialogHeight:650px; dialogTop:20px; dialogLeft:20px; edge:Sunken; center:Yes; help:No; resizable:Yes ; status:No ; scroll:no ";
	
	if (SheetWidth != ""){
		winpar = BoraString.Replace(winpar, "dialogWidth:480px", "dialogWidth:" + SheetWidth + "px" )	
	}
	
	if (SheetHeight != ""){
		winpar = BoraString.Replace(winpar, "dialogHeight:650px", "dialogHeight:" + SheetHeight + "px" )	
	}
	
	window.m_source = ddUrl;
	var returnValue = window.showModalDialog("modal.html",window,winpar);
	
//	var returnValue = window.showModalDialog(ddUrl,window,"dialogWidth:580px; dialogHeight: 600px; dialogTop:210px; dialogLeft: 180px; edge: Sunken; center: Yes; help: No; resizable:Yes ; status:No ; scroll:no ");
	
//	var returnValue = window.open(ddUrl,"",'width=610,height:618');

	if(returnValue) {
		var ddMappings = ddCondition.getMappings();
		var resultArray = returnValue.split("^");
		
		for(var ii = 1 ; ii < resultArray.length ; ii++) {
			var resulting = resultArray[ii].split("|");
			for(var jj = 0 ; jj < ddMappings.length ; jj++) {
				var mapping = ddMappings[jj];
				if (mapping[0] == resulting[0]){
					var field = document.getElementById(mapping[1]); 
					FieldController.setFieldValue(field, resulting[1], "edit");
					break;
				} 
			}
			try {
				//alert("DataDictionary Error ");		
			} catch(e) {}
			
		}
	}
	
	afterDataDictionary();
	
}

function afterDataDictionary() {
	return true;
}

function SelectData(ddCondition) {
	
	if(!ddCondition) {
		return;
	}
	
	var condition = ddCondition.getConditions();
	var query = ddCondition.getQuerys();
	var SecondField = ddCondition.getSecondField();
	var ddMappings = ddCondition.getMappingPacket();
	var sheet = ddCondition.getSheet();
	var ControlType = ddCondition.getControlType();
	var ParaInfo = ddCondition.getParas();
	var SortInfo = ddCondition.getSorts();
	
	var ddUrl ="";
	
	var me = BoraScreen.getAction();
	
	ddUrl = BoraString.Replace(me, ".asp", "" ) + "_Sel.asp?event=I"; 
	ddUrl += "&dataViewerID="+ ddCondition.getDataDictionaryId();
	ddUrl += "&formCondition="+ condition;
	ddUrl += "&formQuery=" + query;	
	ddUrl += "&MappingInfo="+ ddMappings;
	ddUrl += "&sheet="+ sheet;
	ddUrl += "&ControlType="+ ControlType;
	ddUrl += "&ParaInfo="+ ParaInfo;
	ddUrl += "&SortInfo="+ SortInfo;
	alert(ddUrl);
	window.m_source = ddUrl;
	var returnValue = window.showModalDialog("modal.html",window,"dialogWidth:50px; dialogHeight: 50px; dialogTop: 10px; dialogLeft: 10px; edge: Sunken; center: Yes; help: No; resizable:Yes ; status:No ; scroll:no ");
	
	return returnValue;
	
}


function SelectValue(fldpacket, fldname){

	var fldArr= fldpacket.split("^");
	
	for(var i = 0 ; i < fldArr.length ; i++) {
		var fldvalue = fldArr[i].split("|");
		
		if (fldvalue[0] == fldname) return fldvalue[1];
	}
	
	return "";
}                


function codeValidate( ownerId, ddMappings, resultArray ) {
	
	var ele = document.getElementById(ownerId);
	var meta = document.getElementById(ele.meta_id);
	
	var validateType = meta.validateType;
	
	var MappingArray = ddMappings.split("^");
	
	//alert(MappingArray + " " + MappingArray.length);
	
	for ( var ii = 0; ii < ddMappings.length; ii++ ) {
	
		if (MappingArray[ii]){
			var mapping = MappingArray[ii].split("|");
			var fldid = mapping[1];
			
			//alert(mapping[1]);
			
			if (ownerId == fldid){
				continue;
			}
			else
			{
				if (validateType == "1" || validateType == "2"){
					var field = document.getElementById(fldid); 
					var meta = document.getElementById(field.meta_id); 
					
					//alert(field.meta_id);
					
					if (meta.input_type == "amount"){
						var fldvalue = 0;	
					}
					else
					{
						var fldvalue = "";	
					}
					
					FieldController.setFieldValue(field, fldvalue, "edit");
				}				
			}	
		}
		
	}
	
	return;
	
}                       


function BoraExcelDown(ddCondition) {
	
	if(!ddCondition) {
		return;
	}
	
	var condition = ddCondition.getConditions();
	var query = ddCondition.getQuerys();
	var cellname = ddCondition.getCellNames();
	var sheet = ddCondition.getSheet();
	var controltype = ddCondition.getControlType();
	var para = ddCondition.getParas();
	
	if (!isFinite(sheet) || parseInt(sheet) == 0) {
		alert("쉬트번호에 숫자를 지정하십시요");
		return;
	}
	
	if (controltype == "") {
		alert("controltype 을 지정하십시요");
		return;
	}
		 
	var ddUrl ="";
	
	var me = BoraScreen.getAction();
	

	
	//ddUrl = BoraString.Replace(me, ".asp", "" ) + "_Exc.asp?event=I"; 
	//ddUrl = "http://192.168.0.83/Bora1/common/NomuExcel.asp?event=I"; 
	ddUrl =  "BoraExcel.asp?event=I"; 	
	ddUrl += "&dataViewerID="+ ddCondition.getDataDictionaryId();
	ddUrl += "&formCondition="+ condition;
	ddUrl += "&formQuery=" + query;	
	ddUrl += "&Sheet=" + sheet;	
	ddUrl += "&pa=" + para;	
	ddUrl += "&Controltype=" + controltype;	
	ddUrl += "&cellname=" + cellname;	
	
	//alert(ddUrl);
	/*
	ddUrl = BoraString.Replace(me, ".asp", "" ) + "_Exc.asp?event=I"; 
	ddUrl = "I" + "##event"; 
	ddUrl += ddCondition.getDataDictionaryId() +  "##dataViewerID";
	ddUrl += condition + "##formCondition";
	ddUrl += query + "##formQuery";	
	ddUrl += sheet + "##Sheet";	
	ddUrl += para + "##pa";	
	ddUrl += controltype + "##Controltype";	
	ddUrl += cellname + "##cellname";	
	*/
	
	/*
	if (SystemAlertDisplay)  alert(ddUrl);
	
	
	var me = BoraScreen.getAction();
	
	//sender.target ="result";
	sender.target ="_blank";
	sender.screenSeq.value = "";
	sender.func.value = "";
	sender.masterData.value = "";
	sender.BoraSDef.value = ddUrl;
	sender.BoraFunc.value = "SAVE";
	sender.event.value = "";
	sender.BoraPgm.value = me;
	sender.action = BoraString.Replace(me, ".asp", "" ) + "_Exc.asp";
	sender.submit();
	*/
	
	window.m_source = ddUrl;
//	var returnValue = window.showModalDialog("modal.html",window,"dialogWidth:700px; dialogHeight: 650px; dialogTop: px; dialogLeft: px; edge: Sunken; center: Yes; help: No; resizable:Yes ; status:No ; menubar:yes; scroll:no ");
//	var returnValue = window.showModalDialog(ddUrl,window,"dialogWidth:580px; dialogHeight: 600px; dialogTop:210px; dialogLeft: 180px; edge: Sunken; center: Yes; help: No; resizable:Yes ; status:No ; scroll:no ");
	
	var returnValue = window.open(ddUrl,"_blank","scrollbars=auto,center=yes,border=thin,help=no,status=no,toolbar=no,menubar=yes,resizable=yes");
	
}

function OpenNewWindow(No) {
	
	
	var ddCondition = windowViewerSet(No);
	
	if(!ddCondition) {
		return;
	}
	
	var ParaInfo = ddCondition.getParas();
	
	var SheetWidth = ddCondition.getSheetWidth();
	var SheetHeight = ddCondition.getSheetHeight();
	
	var ddUrl ="";
	
	var me = BoraScreen.getAction();
	
	ParaInfo = "^" + ParaInfo;
	ParaInfo += "^BoraConditionYN|Y";
	
	ParaInfo += "^BoraBeforePgm|" + BoraString.Replace(me, ".asp", "" );
	
	ParaInfo += "^BoraOpenPgm|" + ddCondition.getDataDictionaryId();
	
	ParaInfo += "^";
	
	if (SystemAlertDisplay) alert(ParaInfo);
	
	ddUrl = BoraString.Replace(me, ".asp", "" ) + "_Win.asp?event=I"; 
	
	ddUrl += "&initCondition="+ ParaInfo;
	
	var winpar = "Width=480px, Height=650px, ";
	
	if (SheetWidth != ""){
		winpar = BoraString.Replace(winpar, "Width=480px", "Width=" + SheetWidth + "px" )	
	}
	
	if (SheetHeight != ""){
		winpar = BoraString.Replace(winpar, "Height=650px", "Height=" + SheetHeight + "px" )	
	}
	
	var NewWindow = window.open(ddUrl,"_blank",winpar + "scrollbars=auto,center=yes,border=thin,help=no,status=no,toolbar=no,menubar=no,resizable=yes");
	
}

function OpenHelpWindow(No) {
	
	var ddUrl ="";
	
	var me = BoraScreen.getAction();
	
	ddUrl = "../OPENHELP/" + BoraString.Replace(me, ".asp", "" ) + "_Help_" + No + ".htm?event=I"; 
	
	var winpar = "Width=800px, Height=500px, ";
	var NewWindow = window.open(ddUrl,"_blank",winpar + "scrollbars=auto,center=yes,border=thin,help=no,status=no,toolbar=no,menubar=no,resizable=yes");
	
}
     