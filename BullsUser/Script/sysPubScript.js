// 한글 Check
function Han_Check(Han_Value) {

	var Str_Value = Han_Value;

	for (i = 0; i < Str_Value.length; i++) {
		var Ret_Code = Str_Value.charCodeAt(i)
		if (Ret_Code > 0 && Ret_Code < 127){
        	return(false);
			break;
		 } else {
		 	return(true);
	 	}    
	}

}

// 숫자 Check
function IsNumber() {
		if ((event.keyCode < 48) || (event.keyCode > 57)) {
			alert("숫자로만 입력해 주십시요");
			event.returnValue = false;
		}
}

// 주민번호 Check
function JuminID_Check(ss1,ss2) {

	var a = Array(6);
	var b = Array(7);
	var ssntot, ssnave;

	for (var i=0; i<6; i++) {
    	a[i] = parseInt(ss1.charAt(i));
	}

	for (var j=0; j<7; j++) {
    	b[j] = parseInt(ss2.charAt(j));
	}

	ssntot = (a[0]*2)+(a[1]*3)+(a[2]*4)+(a[3]*5)+(a[4]*6)+(a[5]*7) + (b[0]*8)+(b[1]*9)+(b[2]*2)+(b[3]*3)+(b[4]*4)+(b[5]*5);
	ssnave = 11 - (ssntot%11);

	if( ssnave==11 ) {
    	ssnave = 1;
	} else if( ssnave==10 ) {
    	ssnave = 0;
	}

	if( b[6]!=ssnave ) {
	    return false;
	} else {
	    return true;
	}

}

// 이메일 형식 Check
function Check_Email(sMailAddress, bMessage) {

	var sAt;
	var saAt;
   
	sAt = sMailAddress.toLowerCase();
	saAt = sAt.split("@");
	
	if (saAt.length != 2) {
		if (bMessage) alert("메일계정에는 @가 반드시 한 번만 포함되어야 합니다.\n예) abc@hellojob.com");
		return(false);
	}
   
	for (i=0; i<sAt.length; i++) {
		if ((sAt.charAt(i) != "@") && (sAt.charAt(i) != ".")) {
			if ((sAt.charAt(i) >= "a") && (sAt.charAt(i) <= "z")) continue;
			if ((sAt.charAt(i) >= "0") && (sAt.charAt(i) <= "9")) continue;
			if ((sAt.charAt(i) == "-") || (sAt.charAt(i) == "_")) continue;
			if (bMessage) {
				if (sAt.charAt(i) == " ") 
				alert("메일계정에는 공백을 없습니다.");
				else 
				alert("메일계정에는 알파벳과 숫자만 입력할 수 있습니다.\n" +
				sAt.charAt(i) + "를(을) 제거하여 주십시오.");
			}
		return(false);
		}
	 
		else if (i > 0) {
			if ((sAt.charAt(i) == ".") && (sAt.charAt(i-1) == ".")) {
				if (bMessage) 
				alert(".를 연이어 사용할 수 없습니다.");
				return(false);
			}
		}	
	}
	
	if (saAt[saAt.length-1].indexOf(".") < 0) {
		if (bMessage) alert("@뒤에는 반드시 .가 존재하여야 합니다.");
		return(false);
	}

	if ((saAt[0].charAt(saAt[0].length -1) == ".") || (saAt[1].charAt(0) == ".")) {
		if (bMessage) alert("@와 .사이에는 알파벳이 포함되어야 합니다.");
		return(false);
	}

	if (sAt.charAt(0) == ".") {
		if (bMessage) alert("메일계정은 알파벳으로 시작해야 합니다.\n" +
		"메일계정의 첫글자로 입력하신 .를 제거해 주십시오.");
		return(false);
	}

	if (sAt.charAt(i-1) == ".") {
		if (bMessage) alert("메일계정의 마지막은 알파벳으로 끝나야 합니다.\n" +
		"메일계정의 끝에 입력하신 .를 제거해 주십시오.");
		return(false);
	}

	return(true);
}

// 년월일 형식으로 변경
function Convert_Date(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%08") {
		if (el.value.length == 4) {
			el.value = el.value + "-";
		} else if (el.value.length == 7) {
			el.value = el.value + "-";
		}
	}
	return;
}

// 년월일 형식으로 변경(하이픈을 뒷자리가 입력됐을경우로 변경함)
function Convert_Date_EndHypen(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%08") {
		if (el.value.length == 5) {
			el.value =  el.value.substring(0,4) + "-" + el.value.substring(4,5);
		} else if (el.value.length == 8) {
			el.value =  el.value.substring(0,7) + "-" + el.value.substring(7,8);
		}
	}
	return;
}

// 년월 형식으로 변경
function Convert_Yymm(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%08") {
		if (el.value.length == 4) {
			el.value = el.value + "-";
		} 
	}
	return;
}

//날짜입력시 '-' 특수문자 자동삽입 20140926 박상준 추가
function DD_Date(el) {
	var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%08") {
		if (el.value.length == 4) {
			el.value = el.value + "-";
		} else if (el.value.length == 7) {
			el.value = el.value + "-";
		}
	}
	return;
}


// 년월 형식으로 변경(하이픈을 뒷자리가 입력됐을경우로 변경함)
function Convert_Yymm_EndHypen(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%08") {
		if (el.value.length == 5) {
			el.value =  el.value.substring(0,4) + "-" + el.value.substring(4,5);
		} 
	}
	return;
}


// 숫자형식으로 변경
function Convert_Num(objtext) { 
    str = objtext.value;
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%09") {

	   for(i=0; i<((str.length)/3); i++) { 
   		 str = ""+ str.replace(",","") +""; 
	    }
  
    	var Ret_Value = "";

	    for(i=0; i<str.length; i++) { 
	        if(i > 0 && (i%3)==0) { 
		        Ret_Value = str.charAt(str.length - i -1) + "," + Ret_Value; 
	        } else { 
	    		Ret_Value = str.charAt(str.length - i -1) + Ret_Value; 
	        } 
	    }
		 Ret_Value = ""+ Ret_Value.replace("-,","-") +""; 

		objtext.value = Ret_Value;
	 }
    return;
}

// 사업자등록번호 형식 변경
function Check_Regi(el) {

    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;

	if (escape(key) != "%08") {
		if (el.value.length == 3){
			el.value = el.value + "-";
		}else if (el.value.length == 6) {
			el.value = el.value + "-";
		}
	}
	return;

}

// 주민등록번호 형식 변경
function Check_Jumin(el) {

    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;

	if (escape(key) != "%08") {
		if (el.value.length == 6){
			el.value = el.value + "-";
		}
	}
	return;

}

// 클릭시 전체 선택
function CheckSelect(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
		el.select();
	return;
}
//-->

// 오른쪽 마우스 사용금지
function right(e) {
if (navigator.appName == 'Netscape' && (e.which == 3 || e.which == 2))
	return false;
else if (navigator.appName == 'Microsoft Internet Explorer' && (event.button == 2 || event.button == 3)) {
	//alert("마우스의 오른쪽 버튼은 사용할 수 없습니다");
return false;
}
return true;
}

document.onmousedown=right;
document.onmouseup=right;
if (document.layers) window.captureEvents(Event.MOUSEDOWN);
if (document.layers) window.captureEvents(Event.MOUSEUP);
window.onmousedown=right;
window.onmouseup=right;
// -->

// 엔터키로 Submit
function Check_Enter(fr,eurl) {
	fr.action = eurl;
	if(event.keyCode==13) {
		fr.submit();
	}
}
// Url 파라미터로 받아서 Submit 시킬때
function Check_Search(fr,eurl) {
	fr.action = eurl;
	fr.submit();
}
//-->

//공백제거 해주는 함수
function Space_Del(str){ 
	var index, len

	while(true){
		index = str.indexOf(" ")
		if (index == -1) break

		len = str.length
		str = str.substring(0, index) + str.substring((index+1),len)
	}
	return str;
}
//-->

// ,(콤마) 제거해주는 함수
function StrToNum(str) {
	var index, len

	while(true) {
		index = str.indexOf(",")
		if (index == -1) break
			len = str.length
			str = str.substring(0,index) + str.substring((index+1),len)
	}
	
	return str;
}
<!--
// 커서이동
function CheckNext(el1,el2,len) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%08") {
		if (el1.value.length == len) {
			el2.select();
			el2.focus();
		} 
	}

	return;
}
//-->


//- 사업자 등록 번호 체크

function Check_RegiNo(RegiNo){
	ChkRegi = ""+ RegiNo.replace("-","") + "" ;
	ChkRegi = ""+ ChkRegi.replace("-","") + "" ;
        var calStr1 = "13713713", biVal = 0, tmpCal;
        var calLast = ChkRegi.substring(9,10);
        for (i=0; i < 8; i++) {
                                   biVal = biVal + (parseFloat(ChkRegi.substring(i,i+1)) * parseFloat(calStr1.substring(i,i+1))) % 10;
                              }
                                   tmpCal = parseFloat(ChkRegi.substring(8,9)) * 5 + "0";
                                   chkVal = parseFloat(tmpCal.substring(0,1)) + parseFloat(tmpCal.substring(1,2));
                                   chkDigit = (10 - (biVal + chkVal) % 10) % 10;
        if (calLast != chkDigit) {
                                   return false;
                                 }
         if (ChkRegi.length != 10){
                                   return false;
         }
}

function chkDate(ymd) {
	var chkvalue = ymd;
	chkvalue = chkvalue.split("-");
	var y = chkvalue[0];
	var m = chkvalue[1];
	var d = chkvalue[2];

	var er = 0; // 에러 변수
	var daa = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
	if (y%1000 != 0 && y%4 == 0) daa[1] = 29; // 윤년
	if (d > daa[m-1] || d < 1) er = 1; // 날짜 체크
	if (m < 1 || m > 12) er = 1; // 월 체크
	if (m%1 != 0 || y%1 != 0 || d%1 != 0) er = 1; // 정수 체크
	if (er == 1) return '1';
}

// 오른쪽 리스트 변경
function fixtureChange(kind){
	var ChangeUrl;

	if (kind =="TAX"){
		ChangeUrl= "/FD09/EtcTax_List.asp";
	} else {
		ChangeUrl= "/FD09/Emp_List.asp";
	} 
	
	if (window.top.parent.fixture.document.getElementsByTagName("form").length != 0) {
		window.top.parent.fixture.form.action = ChangeUrl
		window.top.parent.fixture.form.submit();
	} else {
		window.top.parent.fixture.location = ChangeUrl;
	}
}

function fixtureSearchChange(kind,printyn){

	var ChangeUrl;
	var myPage = window.top.parent.fixture.location;
	var myPageStr = myPage.toString();
	var myPageDim = myPageStr.split("/");

	if (myPageDim[myPageDim.length-1].toUpperCase =="EMP_LIST.ASP"){
		ChangeUrl= "/FD09/EtcTax_List.asp";
	} else {
		ChangeUrl= "/FD09/EtcTax_List.asp";
	} 


	if (window.top.parent.fixture.document.getElementsByTagName("form").length != 0) {
		if (window.top.parent.fixture.document.getElementsByName("PrintYn").length != 0){
			window.top.parent.fixture.form.PrintYn.value = printyn

			if (kind == 'A001'){
				window.top.parent.fixture.form.Tax_Kind(0).checked = true
			} else if (kind == 'A002'){
				window.top.parent.fixture.form.Tax_Kind(1).checked = true
			} else if (kind == 'A003'){
				window.top.parent.fixture.form.Tax_Kind(2).checked = true
			} else {
				window.top.parent.fixture.form.Tax_Kind(3).checked = true
			}
		}
		window.top.parent.fixture.form.action = ChangeUrl
		window.top.parent.fixture.form.submit();
		
	} else {
		window.top.parent.fixture.location = ChangeUrl;
	}
}

function Convert_float(value){
	if (value == "undefined" || value == "null" || value == "" || value == undefined || isNaN(value) == true){
		return 0;
	}else {
		return addComma(value);
	}
}

function addComma(value) {
	var isMinus = eval(value) < 0;
	var isZero = eval(value) == 0;

	if(isMinus) {
		value = value.substring(1);
	}

	var vv = value.split(".");
	var naturePart = vv[0];

	var count = naturePart.length;
	var tempValue = "";

	if(count < 4) {
		return toMinus(value, isMinus, isZero);
	} else {
		for(i = 0 ; i < count ; i++) {
			tempValue = tempValue + naturePart.charAt(i);

			if((count - i) != 1 && (count - i) % 3 == 1) {
				tempValue = tempValue + ",";
			}
		}
	}
	return toMinus(tempValue , isMinus, isZero);
}

function toMinus (value, flag, isZero) {
	if(isZero) return value;
	
	if(flag) {
		return "-" + value;
	} else {
		return value;
	}
}

//주민등록번호 검사 
//arg1 : reg_no 주민번호(하이픈 없이)
function Check_Register_Num(reg_no) 
{	
	var birthYear;
	var birthMonth;
	var birthDate;
	var birth;
	if ((reg_no.charAt(6) == "1") || (reg_no.charAt(6) == "2"))
		birthYear = "19";
	else if ((reg_no.charAt(6) == "3") || (reg_no.charAt(6) == "4"))
		birthYear = "20";
	else if ((reg_no.charAt(6) == "9") || (reg_no.charAt(6) == "0"))
		birthYear = "18";
	else {
		return false;
	}
	
	birthYear += reg_no.substr(0, 2);
	birthMonth = reg_no.substr(2, 2) - 1;
	birthDate = reg_no.substr(4, 2);
	birth = new Date(birthYear, birthMonth, birthDate);
	if ( birth.getYear() % 100 != reg_no.substr(0, 2) ||
		 birth.getMonth() != birthMonth ||	birth.getDate() != birthDate) {
		return false;
	}
	var  i = 0;
	var Sum = 0;
	var Mod = 0;
	for( i = 0 ; i < 12 ; i++ ) {
		if( i < 8)
			Sum+=parseInt(reg_no.charAt(i))*(i+2);
		else
			Sum+=parseInt(reg_no.charAt(i))*(i-6);
	} 
	//end for
	Mod=11-(Sum%11);
	
	if(Mod>=10) Mod-=10;
	if( Mod!=parseInt(reg_no.charAt(12)) ) {
		return false;
	}
	return true;
}

//외국인 번호 검사
//arg1 : reg_no 외국인번호(하이픈 없이)
function Check_Frgn_Register_Num(reg_no) 
{
  var birthYear;
  var birthMonth;
  var birthDate;
  var birth;
  var sum = 0;
  var odd = 0;
  if ((reg_no.charAt(6) == "5") || (reg_no.charAt(6) == "6"))
  {
     birthYear = "19";
  }
  else if ((reg_no.charAt(6) == "7") || (reg_no.charAt(6) == "8"))
  {
     birthYear = "20";
  }
  else if ((reg_no.charAt(6) == "9") || (reg_no.charAt(6) == "0"))
  {
     birthYear = "18";
  }
  else
  {   
    return false;
  }        
  birthYear += reg_no.substr(0, 2);
  birthMonth = reg_no.substr(2, 2) - 1;
  birthDate = reg_no.substr(4, 2);
  birth = new Date(birthYear, birthMonth, birthDate);
        
  if ( birth.getYear() % 100 != reg_no.substr(0, 2) || birth.getMonth() != birthMonth || birth.getDate() != birthDate) 
  { 
    return false;
  }
	
  var sum = 0;
  var odd = 0;
    
  buf = new Array(13);
  for (i = 0; i < 13; i++) buf[i] = parseInt(reg_no.charAt(i));
  odd = buf[7]*10 + buf[8];
    
  if (odd%2 != 0) 
  {
    return false;
  }
  if ((buf[11] != 6)&&(buf[11] != 7)&&(buf[11] != 8)&&(buf[11] != 9)) 
  {
    return false;
  }
    	
  multipliers = [2,3,4,5,6,7,8,9,2,3,4,5];
  for (i = 0, sum = 0; i < 12; i++) sum += (buf[i] *= multipliers[i]);
  sum=11-(sum%11);
    
  if (sum>=10) sum-=10;
  sum += 2;
  if (sum>=10) sum-=10;
  if ( sum != buf[12]) 
  {
      return false;
  }
  else 
  {
      return true;
  }
}


