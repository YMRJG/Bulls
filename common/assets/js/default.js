function setCookie( name, value, expiredays ){
	var todayDate = new Date();
	todayDate.setDate( todayDate.getDate() + expiredays );
	document.cookie = name+"="+escape( value )+"; path=/;expires="+todayDate.toGMTString()+";"
}

function getCookieVal( offset ){
	var endstr = document.cookie.indexOf (";", offset);
	
	if (endstr == -1)
		endstr = document.cookie.length;

	return unescape(document.cookie.substring(offset, endstr));
}

function getCookie( name ){
	var arg = name + "=";
   	var alen = arg.length;
   	var clen = document.cookie.length;
   	var i = 0;
	
	while (i < clen){
		var j = i + alen;
		if (document.cookie.substring(i, j) == arg)
			return getCookieVal (j);
		
		i = document.cookie.indexOf(" ", i) + 1;
		if (i == 0) 
         	break; 
	}
   	return null;
}

document.onkeydown=function() {
	if(event.srcElement.type != "text" && event.srcElement.type != "textarea" && event.srcElement.type != "password") { 
		if(event.keyCode==8) 
			return false;
	}
}

function commaNum(num) { 

	if (num < 0){ 
		num *= -1; 
		var minus = true;
	}else 
		var minus = false;
	
	var dotPos = (num+"").split(".");
	var dotU = dotPos[0];
	var dotD = dotPos[1];
	var commaFlag = dotU.length%3;

	if(commaFlag) {
		var out = dotU.substring(0, commaFlag); 
		if (dotU.length > 3) 
			out += ",";
	}else 
		var out = "";

	for (var i=commaFlag; i < dotU.length; i+=3) {
		out += dotU.substring(i, i+3); 
		if( i < dotU.length-3) 
			out += ",";
	}

	if(minus) 
		out = "-" + out;
	if(dotD) 
		return out + "." + dotD;
	else 
		return out; 
}

function Del_Comma( thisCtrl ){
	var  x, ch;
	var  i=0;
	var  newVal="";
	var oCtrl;

	if(thisCtrl != null) 
		oCtrl = thisCtrl;
	else 
		oCtrl = this.ctl;

	for(x = 0; x < oCtrl.length ; x++){
		ch= oCtrl.substring(x,x+1);
		if( ch != ",")  
			newVal += ch;
	}
	
	oCtrl =  newVal;
	return oCtrl;
}

function roundGo(gap){ 
	a = Math.round(gap*10)/10
	return a
}

String.prototype.trim = function(){
	return this.replace(/(^\s*)|(\s*$)/g, ""); 
}

function cx_trim(str){
    return str.replace(/(^\s*)|(\s*$)/g,"");
}

//바이트수계산
function checkBytes(expression){
	var VLength=0;
	var temp = expression;
	var EscTemp;
	if(temp!="" & temp !=null){
		for(var i=0;i<temp.length;i++){
			if (temp.charAt(i)!=escape(temp.charAt(i))){
				EscTemp=escape(temp.charAt(i));
				if (EscTemp.length>=6)
					VLength+=2;
				else
					VLength+=1;
			}else
				VLength+=1;
		}
	}
	return VLength;
};