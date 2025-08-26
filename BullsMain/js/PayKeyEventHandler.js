/*Using in the KeyEvent ..*/
function KeyCodeJudge(numberFlag) {
	this.isNumber = !(!numberFlag);
	this.allowedList = new Array();
	this.notAllowedList = new Array(92, 94, 124, 34, 38,39);  //^ |
	KeyCodeJudge.prototype.judgeKeyCode = fnJudge;
	KeyCodeJudge.prototype.addAllowedChar = fnAddAllowed;
	KeyCodeJudge.prototype.addNotAllowedChar = fnAddNotAllowed;
	KeyCodeJudge.prototype.setIsNumber = fnIsNumber;
	KeyCodeJudge.prototype.getNotAllowed = fnGetAddNotAllowed;
}
function fnGetAddNotAllowed() {
	return this.notAllowedList;
}
function fnIsNumber(flag) {
	this.isNumber = 'y' == flag;
}
function fnJudge(i_char) {
	var flag = false;
	for(var ii = 0 ; ii < this.notAllowedList.length ; ii++) {
		if(i_char == this.notAllowedList[ii]) return false;
	}
	for(var ii = 0 ; ii < this.allowedList.length ; ii++) {
		if(i_char == this.allowedList[ii]) return true;
	}
	if(this.isNumber) {
		if(i_char >= 48 && i_char <= 57) return true;
	} else {
		return true;
	}
	return false;
}
function fnAddAllowed(i_char) {
	this.allowedList[this.allowedList.length] = i_char;
}
function fnAddNotAllowed(i_char) {
	this.notAllowedList[this.notAllowedList.length] = i_char;
}
var FloatJudge = new KeyCodeJudge(true);
FloatJudge.addAllowedChar(45); // "-"
FloatJudge.addAllowedChar(46); // "."

var IntegerJudge = new KeyCodeJudge(true);
IntegerJudge.addAllowedChar(45); // "-"

var DateJudge = new KeyCodeJudge(true);
var TextJudge = new KeyCodeJudge(false);
var RegisterNoJudge = new KeyCodeJudge(true);
var BizRegisterNoJudge = new KeyCodeJudge(true);
var ZipNoJudge = new KeyCodeJudge(true);
var CodeJudge = new KeyCodeJudge(false);
/*
CodeJudge.judgeKeyCode = function(code) {
	var flag = fnJudge(code);
	var code = event.keyCode;
	if(code >=97 && code <=122) {
		code = code - 32;
	}
	event.keyCode = code;
	return flag;
}
*/