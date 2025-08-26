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
	this.cellnames = new Array();
	this.paras = new Array();
	this.currentfield = "";
	this.secondfield = "";
	this.sheet = "";
	this.controltype = "";
	DataDictionary.prototype.addCondition = fnAddCondition;
	DataDictionary.prototype.addQuery = fnAddQuery;
	DataDictionary.prototype.addMapping = fnAddMapping;
	DataDictionary.prototype.addCellName = fnAddCellName;
	DataDictionary.prototype.addCurrentField = fnAddCurrentField;
	DataDictionary.prototype.addSecondField = fnAddSecondField;
	DataDictionary.prototype.addSheet = fnAddSheet;
	DataDictionary.prototype.addControlType = fnAddControlType;
	DataDictionary.prototype.addPara = fnAddPara;
	DataDictionary.prototype.getDataDictionaryId = fnGetDataDictionaryId;
	DataDictionary.prototype.getConditions = fnGetConditions;
	DataDictionary.prototype.getQuerys = fnGetQuerys;
	DataDictionary.prototype.getCellNames = fnGetCellNames;
	DataDictionary.prototype.getCurrentField = fnGetCurrentField;
	DataDictionary.prototype.getSecondField = fnGetSecondField;
	DataDictionary.prototype.getSheet = fnGetSheet;
	DataDictionary.prototype.getControlType = fnGetControlType;
	DataDictionary.prototype.getPara = fnGetPara;
}
function fnAddPara(fldname,fldvalue) {
	this.paras[this.paras.length] = fldname + "|" + fldvalue;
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

function fnAddCurrentField(CurrentField) {
	this.currentfield = CurrentField;
}
function fnAddSecondField(SecondField) {
	this.secondfield = SecondField;
}
function fnAddSheet(Sheet) {
	this.sheet = Sheet;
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

function fnGetDataDictionaryId() {
	return this.dataDictionaryId;
}

function fnGetParas() {
	
	var para = "";

	for(var ii = 0 ; ii < this.paras.length ; ii++) {
		if(ii != 0) para += "^";
		para += this.paras[ii].toString();
	}
	
	return para;
	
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


function BoraExcelDown(ddCondition) {
	
	if(!ddCondition) {
		return;
	}
	
	var condition = ddCondition.getConditions();
	var query = ddCondition.getQuerys();
	var cellname = ddCondition.getCellNames();
	var sheet = ddCondition.getSheet();
	var controltype = ddCondition.getControlType();
	var para = ddCondition.getPara();
	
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
	ddUrl = "http://192.168.0.83/Bora1/common/NomuExcel.asp?event=I"; 
	ddUrl += "&dataViewerID="+ ddCondition.getDataDictionaryId();
	ddUrl += "&formCondition="+ condition;
	ddUrl += "&formQuery=" + query;	
	ddUrl += "&cellname=" + BoraEncode(cellname);	
	ddUrl += "&Sheet=" + sheet;	
	//ddUrl += "&pa=" + para;	
	ddUrl += "&Controltype=" + BoraEncode(controltype);	
	
	alert(ddUrl);
	
	window.m_source = ddUrl;
//	var returnValue = window.showModalDialog("modal.html",window,"dialogWidth:480px; dialogHeight: 650px; dialogTop: px; dialogLeft: px; edge: Sunken; center: Yes; help: No; resizable:Yes ; status:No ; scroll:no ");
//	var returnValue = window.showModalDialog(ddUrl,window,"dialogWidth:580px; dialogHeight: 600px; dialogTop:210px; dialogLeft: 180px; edge: Sunken; center: Yes; help: No; resizable:Yes ; status:No ; scroll:no ");
	
	var returnValue = window.open(ddUrl,"Excell","scrollbars=auto,center=yes,border=thin,help=no,status=no,toolbar=no,menubar=yes,resizable=yes");
	
}

     