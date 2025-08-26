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

// iframe Resize 함수<!--
function resizeHeight(fr) {
	var oBody = Work_Window.document.body;
	var oFrame = fr.document.body;
	var min_height = 452; //iframe의 최소높이(너무 작아지는 걸 막기위함, 픽셀단위, 편집가능)
	var min_width = 715; //iframe의 최소너비
	var i_height = oBody.scrollHeight + (oBody.offsetHeight-oBody.clientHeight);
	var i_width = oBody.scrollWidth + (oBody.offsetWidth-oBody.clientWidth);

	if(i_height < min_height) i_height = min_height;
	if(i_width < min_width) i_width = min_width;
	
	fr.style.width = i_width;
	fr.style.height = i_height;

	// 최초에 사용했던 Resize 함수
	//fr.setExpression('width',Work_Window.document.body.scrollWidth);	
	//fr.setExpression('height',Work_Window.document.body.scrollHeight);
}
//-->

function resizeHeight_1(fr) {
	var oBody = Menu_Window.document.body;
	var oFrame = fr.document.body;
	var min_height = 436; //iframe의 최소높이(너무 작아지는 걸 막기위함, 픽셀단위, 편집가능)
	var min_width = 203; //iframe의 최소너비
	var i_height = oBody.scrollHeight + (oBody.offsetHeight-oBody.clientHeight);
	var i_width = oBody.scrollWidth + (oBody.offsetWidth-oBody.clientWidth);

	if(i_height < min_height) i_height = min_height;
	if(i_width < min_width) i_width = min_width;
	
	fr.style.width = i_width;
	fr.style.height = i_height;
}
//-->

// 클릭시 전체 선택
function CheckSelect(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
		el.select();
	return;
}
//-->

function Go_Url(Go_Page) {
	
	// 쿠키에 담겨진 고객사 서비스타입을 가져온다.
	var sServ_Type = getCookie("Serv_Type");

	//alert(sServ_Type + " " + Go_Page);
	
	//인터넷 급여명세서만 사용하는 회사의 경우 아래에 하드코딩하여 권한을 관리한다. 2005.08.15 권용건
	if ( sServ_Type == "A003" ){
		switch(Go_Page) { 
			case "/Mnu01/Insa_0010.html": //인사기본정보
				Go_Page = "/Mnu01/Insa_0010_A003.html"
				break;
			case "/Mnu02/Pay_0081.html"://급여확인
				break;	
			case "/Mnu02/Pay_0091.html"://급여마감
				break;		
			case "/Community/FD01/Down.html?Ref" + window.location:
				Go_Page = "/Community/Fd09/Upload_A003.html"
				break;		
			default:
				Go_Page = "/Common_Files/sysNotAllowed.html"
 		}
	}
	
	
	//연말정산 대행업체(근로소득) 의 경우 인사정보와 급여기초는 각기 다른 화면으로 연결한다. 2005.11.29 정원식
	if ( sServ_Type == "A004"){
			//alert("test");
		switch(Go_Page) { 
			case "/Mnu01/Insa_0010.html":  //인사기본정보
				Go_Page = "/Mnu01/Insa_0010_A004.html"
				break;
			case "/Mnu01/Insa_0015.html":  //가족정보
				Go_Page = "/Mnu01/Insa_0015_A004.html"
				break;
			case "/Mnu02/Pay_0010.html":   //급여기초
				Go_Page = "/Mnu02/Pay_0010_A004.html"			
				break;	

			case "/Mnu07/Pref_0071_Detail.html":   //급여기초
				Go_Page = "/Mnu07/Pref_0071_Detail_A004.html"			
				break;					

			default:
				Go_Page = Go_Page
		}
	}

	// 급여+연말정산대행업체(근로소득) 의 경우 급여기초는 각기 다른 화면으로 연결한다. 2012.01.04 정원식
	if ( sServ_Type == "A005"){
		//	alert("test");
		switch(Go_Page) { 
			
			case "/Mnu02/Pay_0010.html":   //급여기초
				Go_Page = "/Mnu02/Pay_0010_A005.html"			
				break;	

			default:
				Go_Page = Go_Page
		}
	}	
	
	//연말정산프로그램임대 의 경우 인사정보와 급여기초는 각기 다른 화면으로 연결한다. 2005.11.29 정원식
	if ( sServ_Type == "A008"){
			//alert(Go_Page);
		switch(Go_Page) { 
			case "/Mnu01/Insa_0010.html":  //인사기본정보
				Go_Page = "/Mnu01/Insa_0010_A004.html"
				break;
			case "/Mnu01/Insa_0015.html":  //가족정보
				Go_Page = "/Mnu01/Insa_0015_A004.html"
				break;
			case "/Mnu02/Pay_0010.html":   //급여기초
				Go_Page = "/Mnu02/Pay_0010_A008.html"	
				break;	

			case "/Mnu07/Pref_0071_Detail.html":   //급여기초
				Go_Page = "/Mnu07/Pref_0071_Detail_A004.html"			
				break;					

			default:
				Go_Page = Go_Page
		}
	}

	
		//연말정산 대행업체(사업소득) 의 경우 인사정보와 급여기초는 각기 다른 화면으로 연결한다. 2005.11.29 정원식
	if ( sServ_Type == "A006" ){
		switch(Go_Page) { 
			case "/Mnu01/Insa_0010.html":  //인사기본정보
				Go_Page = "/Mnu01/Insa_0010_A004.html"
				break;
			case "/Mnu01/Insa_0015.html":  //가족정보
				Go_Page = "/Mnu01/Insa_0015_A004.html"
				break;
			case "/Mnu02/Pay_0010.html":   //급여기초
				Go_Page = "/Mnu02/Pay_0010_A004.html"			
				break;	

			case "/Mnu02/Pay_0084.html":   //약식히스토리
				Go_Page = "/Mnu02/Pay_0084_A006.html"			
				break;

			case "/Mnu07/Pref_0071_Detail.html":   //부서관리
				Go_Page = "/Mnu07/Pref_0071_Detail_A004.html"			
				break;					

			case "/Mnu08/Year_0013.html":   //소득공제신고서
				Go_Page = "/Mnu08/Year_0013_A006.html"			
				break;					

			case "/Mnu08/Year_0022.html":   //정산내역
				Go_Page = "/Mnu08/Year_0022_A006.html"			
				break;					

			case "/Mnu08/Year_0060.html":   //정정내역
				Go_Page = "/Mnu08/Year_0060_A006.html"			
				break;

			case "/Mnu08/Year_0042.html":   //출력물
				Go_Page = "/Mnu08/Year_0042_A006.html"			
				break;

			case "/Mnu08/Year_Calculation_All.html":   //연말정산일괄처리
				Go_Page = "/Mnu08/Year_Calculation_All_A006.html"			
				break;

			default:
				Go_Page = Go_Page
		}
	}
	
	//alert(Go_Page);
	if(Go_Page == "/Community/FD01/Down.html") {//조직도
	
			parent.title.document.location.href = "/Common_Files/top11.html";//조직도
			parent.fixture.document.location.href = "/blank.asp";//조직도
			parent.main.document.location.href = "/Community/FD01/Down.html";//조직도
	} else {
		
		if(Go_Page != "/Mnu01/Insa_0020.html") {//조직도
				var hostpath = parent.fixture.document.location.pathname;
				var hostpath_str = hostpath.substr(14,13);
				if(hostpath_str != "Emp_List.html") {
					parent.fixture.document.location.href = "/Common_Files/Emp_List.html";
				}
			
		} else {
			parent.fixture.document.location.href = "/Common_Files/Struct.html";//조직도
		}
		//parent.Work_Window.document.location.href= Go_Page;
		parent.main.document.location.href = Go_Page;
	}
}	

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
//-->

// Url 파라미터로 받아서 Submit 시킬때
function Check_Search(fr,eurl) {
	fr.action = eurl;
	fr.submit();
}
//-->

// 주민번호 앞자리 입력완료시 뒷자리 입력을 위한 커서 변경
function checkidNmb(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%08") {
		if (el.Jumin_No1.value.length == 6) {
			el.Jumin_No2.focus();
		} 
	}

	return;
}
//-->

// 명부를 위한 하나이상의 사번 입력 시 -- Nform(form 객체) 일때만 가능
function Emp_More(no){
	document.Nform.Empdd.value = no;
return;	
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

// 에러 처리 함수
function Err_Alert(Err_Number) {
	switch(Err_Number) {
		case 1 :
			alert("급여형태가 직급제인 사원들은 연봉테이블을 입력하실 수 없습니다\n급여형태를 조정하시거나 호봉테이블에 입력하시기 바랍니다.");
			return;
		case 2 :
			alert("2번 에러");
			return;
		case 3 :
			alert("3번 에러");
			return;
		}
}

// 사원번호 선택
function Choice_EmpNo(el, el_Copy){
	el_Copy.Emp_No.value = el.Emp_No.value;
	el_Copy.K_Name.value = el.K_Name.value;
	
}

// 시스템 종료시 강제 Sesseion 처리 함수
function Window_Unload() {
	//window.open("/Logout_Popup.html","Logout_Popup","width=10,height=10,status=no,resizable=no,help=no,top=2000,left=2000");
	window.showModalDialog("/Logout_Popup.html","Logout_Popup", "dialogWidth:0px;dialogHeight:0px; center:yes; help:no; status:no; scroll:no; resizable:no");
}
/*			
	setCookie
	설 명 : 쿠키 정보를 입력 받아 브라우저에 저장한다.
	입 력 : name	= 쿠키 키 이름
			value	= 쿠키 키의 값
			expires = 쿠키 삭제 일시 (입력값은 Date 함수 객체이며, 실제 저장할 때는 GMT 포멧으로 변환됨)
			path	= 쿠키 적용 경로
			domain	= 쿠키 저용 도메인
			secure	= 쿠키 전송시 보안 사항
	출 력 : 없음
	호 출 : 
			예) setCookie ("name","value");
			
				//쿠키 유효 시간을 1년 뒤로
				//  24 = 하루 중 24시간
				//  60 = 1 분의 60초
				//  60 = 1 시간의 60분
				// 365 = 1 년의 365일
				//1000 = 밀리초
				expires = new Date();
				expires.setTime(expires.getTime() + 24 * 60 * 60 * 365 * 1000);
				setCookie ("name",value",expires);
				
				// 쿠키 유효 시간을 1 시간 뒤로
				expires = new Date();
				expires.setTime(expires.getTime() + 60 * 60  * 1000);
				setCookie ("name","value",expires);

				
*/
function setCookie (name, value, expires, path, domain, secure) {
	// cookie string
	var cs = name + "=" + escape(value) + ( (expires) ? "; expires=" + expires.toGMTString() : "") + ( (domain) ? "; domain=" + domain : "") + ( (secure) ? "; secure" : "");
	document.cookie = cs;
}



/*
	getDelayDay
	설 명 : 수를 입력하여 그 수만큼 날짜를 뒤로 세팅해 Date 객체를 리턴
	용 도 : 쿠키를 셋팅할 때 날짜를 뒤로 하기 위해
	입 력 : 날짜 수
	출 력 : Date의 객체
*/
function getDelayDay(day) {
	expires = new Date();
	expires.setTime(expires.getTime() + 24 * 60 * 60 * day * 1000);
	return expires;
}


/*
	getCookie
	
	설 명 : 쿠키 정보에서 해당하는 키 이름의 값을 리턴한다.
	주 의 : setCookie에서 인코딩을 하고	getCookie 에서 디코딩을 한다
			이 때, 키 이름은 En/Decoding 하지 않고 그 값만 적용한다.
	입 력 : 쿠키 이름
	출 력 : 쿠키 이름에 해당하는 값
*/
function getCookie (name) {

	// cookie string
	var cs = document.cookie;
	var prefix = name + "=";
	
	// cookie's Start Index of the information of it.
	var cSI = cs.indexOf(prefix);
	if (cSI == -1) {
		return null;
	}
	
	// Find cookie's End Index of the information of the cookie.
	var cEI = cs.indexOf(";", cSI + prefix.length);
	
	// If it din't find the CEI, then set it to the end of the cs
	if (cEI == -1) {
		cEI = cs.length;
	}
	// Decode the value of the cookie's
	return unescape(cs.substring(cSI + prefix.length, cEI));		
}




/*
	deleteCookie
	
	설 명 : 쿠키 정보에서 해당하는 키와 값을 삭제한다.
	방 법 : 해당 쿠키 정보에 유효 시간을 현재 시간으로 세팅한다.
	입 력 : 쿠키 키 이름
*/
function deleteCookie (name) {
	var expires = new Date();
	var value = getCookie(name);
	document.cookie = name + "=" + value + "; expires=" + expires.toGMTString();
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

function fixtureSearchChange(kind,printyn){

	var ChangeUrl;
	var myPage = window.top.parent.Menu_Window.location;
	var myPageStr = myPage.toString();
	var myPageDim = myPageStr.split("/");

	if (myPageDim[myPageDim.length-1].toUpperCase =="EMP_LIST.ASP") {
		ChangeUrl= "/Common_Files/EtcTax_List.html";
	} else {
		ChangeUrl= "/Common_Files/EtcTax_List.html";
	} 

	if (window.top.parent.Menu_Window.document.getElementsByTagName("form").length != 0) {
		if (window.top.parent.Menu_Window.document.getElementsByName("PrintYn").length != 0) {
			window.top.parent.Menu_Window.sform.PrintYn.value = printyn

			if (kind == 'A001'){
				window.top.parent.Menu_Window.sform.Tax_Kind(0).checked = true
			} else if (kind == 'A002'){
				window.top.parent.Menu_Window.sform.Tax_Kind(1).checked = true
			} else if (kind == 'A003'){
				window.top.parent.Menu_Window.sform.Tax_Kind(2).checked = true
			} else {
				window.top.parent.Menu_Window.sform.Tax_Kind(3).checked = true
			}
		}
		
		window.top.parent.Menu_Window.sform.action = ChangeUrl
		window.top.parent.Menu_Window.sform.submit();
		
	} else {
		window.top.parent.Menu_Window.location = ChangeUrl;
	}
}
