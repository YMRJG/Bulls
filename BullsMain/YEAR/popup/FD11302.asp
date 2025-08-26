<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript_fd11012.asp"-->
<%
Dim indi
indi=request("indi")
'Response.write "**" & indi
%>
<html>
<head>
<title>기본공제대상자등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript">

function beforeSearchData(){
	return true;
}

function AUTOHYPEN(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%08") {
		if (el.value.length == 6) {
			el.value = el.value + "-";
		}
	}
	return;
}

function ADDHYPEN(el){
	var knd;
	var strNo = el.value;
	while(strNo.indexOf("-")!=-1){
		strNo = strNo.replace("-","");
	}
	
	if(strNo.length==0){
		return;
	}
	
	if(Jumin_Check(strNo)){
	}else{
		alert("주민번호가 잘못되었습니다");		
		return false;			
	}	
	
	strNo = strNo.substring(0,6) + "-" + strNo.substring(6,13);
	el.value = strNo;
}

function chkJumin(){
/*
주민번호 중복체크
*/
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	var Jumin1;
	var Jumin2;
	var MyJumin = getValue("S1_SELF_JUMIN_NO");
	for(var i=1;i<=rcnt;i++){
		Jumin1 = getFieldValue("S2_JUMIN_NO",i);
		if(Jumin1==MyJumin){
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();	
			return false;
		}
		for(var j=1;j<=rcnt;j++){
			Jumin2 = getFieldValue("S2_JUMIN_NO",j);
			if(i!=j && Jumin1==Jumin2 && (Jumin1 != "" || Jumin2 != "" ) ){
				document.getElementById("S2_TROW" + j + "_JUMIN_NO").focus();	
				return false;
			}
				
		}
	}
	return true;	
}


function chkDuplyRelation(){
//관계 중복체크

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	var Relation1;
	var Relation2;
	for(var i=1;i<=rcnt;i++){
		Relation1 = getFieldValue("S2_RELATION",i);
		
//		if (Relation1 == "A001" || Relation1 == "A005" || Relation1 == "A009" || Relation1 == "A013" || Relation1 == "A017" || Relation1 == "A053" || Relation1 == "A057" || Relation1 == "A061" || Relation1 == "A065" || Relation1 == "A069" || Relation1 == "A073" || Relation1 == "A077" || Relation1 == "A081"){
		// 직계존속 나이체크에 관계추가 외조부, 외조모 ,배우자외조부, 배우자외조모
		// No.5873 연말정산 인적공제 대상자 코드 추가 2009-01-16 권철규 / 안철민
		if (Relation1 == "A001" || Relation1 == "A005" || Relation1 == "A009" || Relation1 == "A013" || Relation1 == "A017" || Relation1 == "A053" || Relation1 == "A057" || Relation1 == "A061" || Relation1 == "A065" || Relation1 == "A069" || Relation1 == "A073" || Relation1 == "A077" || Relation1 == "A081" || Relation1 == "A054" || Relation1 == "A058" || Relation1 == "A062" || Relation1 == "A066"){
			for(var j=1;j<=rcnt;j++){
				Relation2 = getFieldValue("S2_RELATION",j);
				if(i!=j && Relation1==Relation2){
					document.getElementById("S2_TROW" + j + "_RELATION").focus();	
					return false;
				}
					
			}
		}
	}
	return true;	
}

function getSexFromJuminNo(JuminNo){
/*
주민등록번호에서 성별 가져오기
*/

	var JuminNo2 = JuminNo.substring(7,8);
	if ( JuminNo2 == "1" || JuminNo2 == "3" || JuminNo2 == "5" || JuminNo2 == "7" || JuminNo2 == "9" ) {
			return "Men";
	
	} else if ( JuminNo2 == "2" || JuminNo2 == "4" || JuminNo2 == "6" || JuminNo2 == "8" || JuminNo2 == "0" ) {
			return "Woman";

	} else {
			return;
	}

}
function getAgeFromJuminNo(JuminNo){
/*
주민등록번호에서 (만)나이 가져오기
*/

	var BaseYear = getValue("S1_BASE_YEAR")	;
	var JuminNo1 = JuminNo.substring(0,6);
	var JuminNo2 = JuminNo.substring(7,8);
	var BirthYear;
		
	//alert(JuminNo1);
	//alert(JuminNo2);

	
	if ( JuminNo2 == "1" || JuminNo2 == "2" || JuminNo2 == "5" || JuminNo2 == "6" ) {
		BirthYear = '19' + JuminNo1.substring(0,2); 
	} else if ( JuminNo2 == "9" || JuminNo2 == "0" ) {
		BirthYear = '18' + JuminNo1.substring(0,2);		
	} else {
		BirthYear = '20' + JuminNo1.substring(0,2); 
	}
	
	//alert(BirthYear);
	//alert(BaseYear);	
	
	var Age = parseInt(BaseYear) - parseInt(BirthYear) ;
	
	return Age;

}
function beforeSendData(){

	if(!chkJumin()){
		alert("주민번호가 중복되었습니다.!!");
		return false;
	}
	// 배우자, 부모, 배우자의부모, 조부모, 배우자의조부모, 증조부모, 배우자의증조부모일때 같은 관계코드로 두명이상 등록불가함
	if(!chkDuplyRelation()){
		alert("배우자, 부모, 배우자의부모, 조부모, 배우자의조부모, 증조부모, 배우자의증조부모 일때\n관계를 중복으로 등록하실 수 없습니다.");
		return false;	
	}
	
	// 결혼여부는 필수입력사항
	if ( getValue("S1_MARRIAGE_YN") == "" ) {
		alert("결혼여부는 필수입력 입니다.");
		document.getElementById("S1_MARRIAGE_YN").focus();
		return false;
	}	

	//외국인체크
	if( (getValue("S1_HOUSEHOLDER_YES") == "Y" && getValue("S1_SELF_JUMIN_NO") != "")&&(getValue("S1_SELF_JUMIN_NO").substring(7,8) == "5" || getValue("S1_SELF_JUMIN_NO").substring(7,8) == "6" || getValue("S1_SELF_JUMIN_NO").substring(7,8) == "7" || getValue("S1_SELF_JUMIN_NO").substring(7,8) == "8") ){
		alert("외국인은 세대주 대상이 아닙니다.");
		return false;	
	}
	
//	if((getValue("S1_HANDI_YES") == "N") && (getValue("S1_HANDI_NO") == "N")) {
//		alert("근로자 본인 장애인 여부를 확인하여 주시기 바랍니다.")
//		return false;	
//	}
	
	if((getValue("S1_HANDI_CODE") == "")) {
		alert("근로자 본인 장애인 여부를 확인하여 주시기 바랍니다.")
		return false;	
	}
	
	if((getValue("S1_HOUSEHOLDER_YES") == "N") && (getValue("S1_HOUSEHOLDER_NO") == "N")) {
		alert("연말(12/31) 현재 세대주 여부를 확인하여 주시기 바랍니다.")
		return false;	
	}
	
	var BoraData = new DataDictionary("G_FD11012_6");
			BoraData.sheet = "1";
			BoraData.controltype = "F";
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));
			var DataValue = SelectData(BoraData);
			
			var Result = SelectValue(DataValue,"RESULT");
			var Cnt = SelectValue(DataValue,"CNT");

			if(getValue("S1_HOUSEHOLDER_YES") == "Y") {
				setValue("S1_HOUSEHOLDER","Y");
			}
			if(getValue("S1_HOUSEHOLDER_NO") == "Y") {
				setValue("S1_HOUSEHOLDER","N");
			}

			if ( Cnt != "") {
				if ( (getValue("S1_HOUSEHOLDER") != Result) && (Result != "") ) {
					alert("주택자격확인서와 세대주 여부가 다릅니다.\n\n주택자격확인서 화면에서 다시 처리해 주시기 바랍니다.");
					return false;
				}
			}
	
	// 부녀자 여부 필수입력사항
	//if ( getValue("S1_WOMAN_NO") == "N" && getValue("S1_WOMAN_YES") == "N" ) {
	//	alert("부녀자 여부를 선택하여 주십시오.");
	//	document.getElementById("S1_BASIC_DEDU_CHANGE_NO").focus();
	//	return false;
	//}	
	//if ( getValue("S1_WOMAN_NO") == "Y" && getValue("S1_WOMAN_YES") == "Y" ) {
	//	alert("부녀자 여부는 하나만 선택해야 합니다.");
	//	document.getElementById("S1_BASIC_DEDU_CHANGE_NO").focus();
	//	return false;
	//}
	
	// 세대주 여부 필수입력사항
	//if ( getValue("S1_HOUSEHOLDER_YES") == "N" && getValue("S1_HOUSEHOLDER_NO") == "N" ) {
	//	alert("세대주 여부를 선택하여 주십시오.");
	//	document.getElementById("S1_HOUSEHOLDER_NO").focus();
	//	return false;
	//}	
	//if ( getValue("S1_HOUSEHOLDER_YES") == "Y" && getValue("S1_HOUSEHOLDER_NO") == "Y" ) {
	//	alert("세대주 여부는 하나만 선택해야 합니다.");
	//	document.getElementById("S1_HOUSEHOLDER_NO").focus();
	//	return false;
	//}

	// 인적공제 항목변동 여부 필수입력사항
	//if ( getValue("S1_BASIC_DEDU_CHANGE_NO") == "N" && getValue("S1_BASIC_DEDU_CHANGE_YES") == "N" ) {
	//	alert("인적공제항목 변동여부를 선택하여 주십시오.");
	//	document.getElementById("S1_BASIC_DEDU_CHANGE_NO").focus();
	//	return false;
	//}	
	//if ( getValue("S1_BASIC_DEDU_CHANGE_NO") == "Y" && getValue("S1_BASIC_DEDU_CHANGE_YES") == "Y" ) {
	//	alert("인적공제항목 변동여부는 하나만 선택해야 합니다.");
	//	document.getElementById("S1_BASIC_DEDU_CHANGE_NO").focus();
	//	return false;
	//}
	//if ( getValue("S1_HOUSE_TAKE_YN") == "") {
	//	alert("주택소유여부는 필수입력 입니다.");
	//	document.getElementById("S1_HOUSE_TAKE_YN").focus();
	//	return false;
	//}

/*
	// 여자일 경우 기혼여부는 필수입력
	if ( getSexFromJuminNo(getValue("S1_SELF_JUMIN_NO")) == "Woman" && getValue("S1_MARRIAGE_YN") == "" ) {
		alert("여성일 경우 기혼여부는 필수입력 입니다.");
		return false;
	}

*/

	// 주석처리 - 2007년 연말정산 2차수정분 	
	// 부녀자 공제 체크시 세대주여부를 확인함

	if (getValue("S1_WOMAN") == "Y"){
		//배우자가 등록된 상태에서 부녀자 공제 체크를 하였다면 중단
		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");	
		for(var i=1;i<=rcnt;i++){	
			var relation = getFieldValue("S2_RELATION",i);		
			if ( getValue("S1_WOMAN") == "Y" && relation == "A001") {
				alert("부녀자 공제가 체크된 경우 배우자를 등록하실 수 없습니다.");		
				document.getElementById("S2_TROW" + i + "_RELATION").focus();		
				return false;
			}
		}
	
		if (getValue("S1_HOUSEHOLDER_NO") == "Y" && confirm("부녀자 공제를 신청하셨습니다.\n부녀자 공제는 주민등록상 세대주만 해당합니다.\n귀하께서는 주민등본상에 세대주로 되어 있습니까?")==false) {
			setValue("S1_WOMAN","N");
		}	
	}
	var BasicPerson_cnt	 = "N"
	var upcnt = 0;
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
	// 2009-02-02 권철규 배우자 유무 체크방식변경 
	// 기존 : 관계코드중 배우자의 존재유무
	// 변경 : 관계코드중 배우자의 존재유무 & 기본공제 대상자 체크여부
	// 배우자 존재유무 체크방식변경에 따라 자녀양육비 자동체크 및 자녀양육비체크된 자녀의 기본공제 대상자 등록확인 방식도 변경됨	
	var partner_cnt = 0;
	for(var j=1;j<=rcnt;j++){
		var relation = getFieldValue("S2_RELATION",j);
		var basic = getFieldValue("S2_BASIC",j);		
		if (relation == "A001" && basic == "Y"){
			partner_cnt  = partner_cnt + 1;//기본공제되는 배우자
		}
	}
	//여기부터 부양대상자 체크==========================================================================================================================start
	
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		var BaseYear = getValue("S1_BASE_YEAR");
		var k_name = getFieldValue("S2_K_NAME",i);
		var jno = getFieldValue("S2_JUMIN_NO",i);
		var relation = getFieldValue("S2_RELATION",i);
		var basic = getFieldValue("S2_BASIC",i);						
		var baby = getFieldValue("S2_BABY",i);
		var Handi =	 getFieldValue("S2_HANDI_CODE",i);
		var foreigner = getFieldValue("S2_FOREIGNER",i);
		var nosch_child_yn = getFieldValue("S2_NOSCH_CHILD_YN",i);	
		var childbirth_yn = getFieldValue("S2_CHILDBIRTH_YN",i);	
        if (Handi=="A001" || Handi=="")
        {
		Handi="N";
		} else {
		Handi="Y";
        }
		//주민번호 체크
		if (jno != ""){
			if(Jumin_Check(jno)){
			}else{
				alert("주민번호가 잘못되었습니다");		
				document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
				return false;			
			}
		}
		
		if( (jno != "")&&(jno.substring(7,8) == "0" || jno.substring(7,8) == "9") ){
			alert("주민번호 뒷 첫째 자리에 0 또는 9를 입력하실 수 없습니다.");
			return false;				
		}
		
		
		if( (jno != "")&&(jno.substring(7,8) == "5" || jno.substring(7,8) == "6" || jno.substring(7,8) == "7" || jno.substring(7,8) == "8") ){
			setFieldValue("S2_FOREIGNER",i , "Y");					
		}
		

		if( (foreigner == "Y")&&(jno != "")&&(jno.substring(7,8) == "1" || jno.substring(7,8) == "2" || jno.substring(7,8) == "3" || jno.substring(7,8) == "4" || jno.substring(7,8) == "9" || jno.substring(7,8) == "0") ){
			alert("주민번호의 형식은 내국인이나 외국인란에 체크를 하셨습니다.\n주민번호나 내외국인구분을 확인하여 주십시오");
			setFieldValue("S2_FOREIGNER",i , "N");					
		}
		
		if (getAgeFromJuminNo(jno) < 0) {
			alert((eval(BaseYear) + 1)+"년도 출생자는 입력하실수 없습니다.");
			return false;
		}
		
		/*
			기준년도 출생자 기본공제 체크 되지 말아야 함.
		*/
		if ( conf == "Y" && jno.substring(0,2) > BaseYear.substring(2,4)){				

			if (jno.substring(7,8) == "3" || jno.substring(7,8) == "4" || jno.substring(7,8) == "7" || jno.substring(7,8) == "8") {		
	
				alert( BaseYear+"년도 이후 출생자는 입력할 수 없습니다.");
				setFieldValue("S2_BASIC",i , "N");
				return false;
			}	
		}
		//alert(getAgeFromJuminNo(jno));
		// 직계비속 일경우 기본공제 설정은 20세 이하이여야 한다.(장애인제외)
		if ( (relation == "A021" || relation == "A022" || relation == "A023" || relation == "A074" || relation == "A075" || relation == "A024")
			&& getAgeFromJuminNo(jno) > 20 && basic == "Y" && Handi == "N" ) {
			alert("자녀, 손자녀의 경우 기본공제 설정은 20세 이하여야 합니다.");		
			document.getElementById("S2_TROW" + i + "_RELATION").focus();		
			return false;
		}
		
		// 형제자매의 경우 기본공제 설정은 남자일 경우 20세 이하 60세 이상 여자일 경우 20세 이하 55세 이상이여야 한다. (장애인제외)
		// 2009연말정산 1차분 2009-10-08 안철민 권철규 
		// 인적공제 대상자 조정 : 형제자매 - 만 20세이하 / 만 60세이상(남,녀구분 없음)
		if ( (relation == "A025" || relation == "A029" || relation == "A033" || relation == "A037" || relation == "A041" || relation == "A045" || relation == "A049")
			 && ((getSexFromJuminNo(jno) == "Men" && getAgeFromJuminNo(jno) > 20 && getAgeFromJuminNo(jno) < 60) || (getSexFromJuminNo(jno) == "Woman" && getAgeFromJuminNo(jno) > 20 && getAgeFromJuminNo(jno) < 60)) && basic == "Y" && Handi == "N" ) {
			// && ((getSexFromJuminNo(jno) == "Men" && getAgeFromJuminNo(jno) > 20 && getAgeFromJuminNo(jno) < 60) || (getSexFromJuminNo(jno) == "Woman" && getAgeFromJuminNo(jno) > 20 && getAgeFromJuminNo(jno) < 55)) && basic == "Y" && Handi == "N" ) {			 
			alert("형제자매의 경우 기본공제 설정은 20세 이하 60세 이상 이여야 합니다.");		
			document.getElementById("S2_TROW" + i + "_RELATION").focus();		
			return false;
		}			
		
		// 직계존속일 경우 기본공제 설정은 남자는 만60세이상 여자는 만55세 이상이여야 한다.(장애인제외)
		// 직계존속 나이체크에 관계추가 외조부, 외조모 ,배우자외조부, 배우자외조모
		// No.5873 연말정산 인적공제 대상자 코드 추가 2009-01-16 권철규 / 안철민
		// 2009연말정산 1차분 2009-10-08 안철민 권철규 
		// 인적공제 대상자 조정 : 직계존속 - 남,여구분 없이 만 60세 이상
		if ( (relation == "A009" || relation == "A010" || relation == "A017" || relation == "A018" || relation == "A057" || relation == "A065" || relation == "A073" || relation == "A081" || relation == "A005" || relation == "A006" || relation == "A013" || relation == "A014" || relation == "A053" || relation == "A061" || relation == "A069" || relation == "A077" || relation == "A054" || relation == "A058" || relation == "A062" || relation == "A066")		
			 && ((getSexFromJuminNo(jno) == "Men" && getAgeFromJuminNo(jno) < 60) || (getSexFromJuminNo(jno) == "Woman" && getAgeFromJuminNo(jno) < 60)) && basic == "Y" && Handi == "N" ) {
			 //&& ((getSexFromJuminNo(jno) == "Men" && getAgeFromJuminNo(jno) < 60) || (getSexFromJuminNo(jno) == "Woman" && getAgeFromJuminNo(jno) < 60)) && basic == "Y" && Handi == "N" ) {			 
			alert("직계존속일 경우 기본공제 설정은 60세 이상 이여야 합니다.");		
			document.getElementById("S2_TROW" + i + "_RELATION").focus();		
			return false;
		}
		
/*
		if ( relation == "A102") {
			setFieldValue("S2_BABY",i , "Y");
		}
*/

		/*
		 대상자가 장애인인 경우 기봉공제 체크 없이도 등록가능 하게 수정.
		 2010-01-18 권철규 / 안철민
		*/
		if (basic == "N" && Handi == "Y" && conf == "Y"){
			alert("부양가족의 장애인 공제를 받으시려면 기본공제에 체크하시고 다시 저장하십시오.\n기본공제를 받지 않는 장애인 인 경우(소득이 있는경우)만 기본공제 체크 없이 저장하십시오.");		
//			alert("장애인일 경우 반드시 기본공제를 체크하셔야 합니다.");		
//			document.getElementById("S2_TROW" + i + "_HANDI").focus();		
//			return false;			
		}
	
		// 만7세이상 자녀 일경우 자녀양육비여부 체크
		// 자녀양육비 연령체크에 손자녀추가 2008-01-30 권철규 / 이승원
		//if ( relation == "A021" && getAgeFromJuminNo(jno) > 6 && baby == "Y" ) {
		if ((relation == "A021" || relation == "A024" || relation == "A102") && (getAgeFromJuminNo(jno) > 6 && baby == "Y" )) {		
			//alert(getAgeFromJuminNo(jno));
			alert("자녀, 손자녀, 위탁아동의 경우 자녀양육비 설정은 6세 이하여야 합니다.");		
			document.getElementById("S2_TROW" + i + "_BABY").focus();		
			return false;
		}
		
		//손자녀도 자녀양육비 체크가능 2009-01-30 권철규 / 이승원
		if ((relation != "A021" && relation != "A024" && relation != "A102") && (baby == "Y" )){
		//if ( relation != "A021" && baby == "Y" ){		
			alert("자녀양육비 설정은 관계가 자녀, 손자녀, 위탁아동일 경우에만 가능합니다.");
			setFieldValue("S2_BABY",i , "N");			
			return false;		
		}

		// 2008년 연말정산 1차 수정분 
		// 2008-10-17 권철규 / 안철민 
		// 출산입양자의 경우 자녀일때만 체크 가능하다.
		// 손자녀도 출산입양자 체크가능 2009-01-30 권철규 / 이승원	
		//	if ( relation != "A021" && childbirth_yn == "Y" ){
			if ((relation != "A021" && relation != "A024" && relation != "A102") && (childbirth_yn == "Y" )){			
				alert("출산입양자 설정은 관계가 자녀, 손자녀, 위탁아동일 경우에만 가능합니다.");
				setFieldValue("S2_CHILDBIRTH_YN",i , "N");			
				return false;		
			}

		/*
			개발의뢰서 No.5829 인적공제대상자 코드 추가
			2009-01-12 권철규 / 안철민 
			1.연말정산 기본 인적공제 대상자에 관계구분 코드 기타 추가.
			2.관리자화면과 ipyview 입력화면에 기타 코드는 반드시 장애인에 체크가 되어야 저장되도록 설정
			3.장애인 직계비속의 장애인 배우자 인적공제 입력은 관계코드 기타를 사용하도록 안내			 
		*/
		if ( relation == "A100" && Handi != "Y" ){
			alert("가족관계 기타 직계비속은 장애인 직계비속의 장애인 배우자를 등록하실 때 사용하십시오.");
			return false;		
		}


/**/			

		// 주석처리 - 2007년 연말정산 2차수정분 
		// 부녀자 공제에 체크된 경우 배우자를 등록할 시 에러메세지
		if ( getValue("S1_WOMAN") == "Y" && relation == "A001") {
			alert("부녀자 공제가 체크된 경우 배우자를 등록하실 수 없습니다.");		
			document.getElementById("S2_TROW" + i + "_RELATION").focus();		
			return false;
		}	
		
		if (nosch_child_yn == "Y") {
			if (!(relation == "A021" || relation == "A024" || relation == "A025" || relation == "A029" || relation == "A033" || relation == "A037" || relation == "A101" || relation == "A102")) {
				alert(k_name + "님은 취학전 아동에 해당되지 않습니다.");
				return false;
			}
		}
		
		if (basic == "N" && nosch_child_yn == "Y" && conf == "Y"){
			alert("취학전아동일 경우 반드시 기본공제를 체크하셔야 합니다.");		
			document.getElementById("S2_TROW" + i + "_NOSCH_CHILD_YN").focus();		
			return false;		
		}	

		// 기본공제대상자에 배우자있고 6세미만 자녀가 자녀양육비에 체크가 안되어 있으면 자동체크해줌
		// 수정사항 - 부양가족중 자녀만 체크한다. 2008-10-27 권철규 / 안철민
		if ( partner_cnt >= 1 && getAgeFromJuminNo(jno) <= 6 && baby == "N" && (relation == "A021"||relation == "A102")) {
			alert("기본공제대상자에 배우자가 있고 6세 이하의 자녀·위탁아동이\n있으므로 자녀양육비에 자동체크 합니다. ");			
			setFieldValue("S2_BABY",i , "Y");
			baby = "Y";
		}
		
		// 기본공제 대상자에 배우자가 있고 6세이하 자녀가 자녀양육비에 체크, 기본공제에 체크가 안되어 있으면 자동체크해줌
		// 2013-01-04 박상현
		if (partner_cnt >= 1 && getAgeFromJuminNo(jno) <= 6 && baby == "Y" && basic == "N" && (relation == "A021"||relation == "A102")) {	
			alert("기본공제대상자에 배우자가 있고 자녀양육비에 체크한\n자녀·위탁아동이 있으므로 기본공제에 자동체크 합니다. ");			
			setFieldValue("S2_BASIC",i , "Y");
			basic = "Y";
		}

		// 기본공제대상자에 배우자없고 장애인이 아닌 6세미만 자녀에 자녀양육비가 체크되어 있으면 기본공제여부를 물어본다
		// 수정사항 - 부양가족중 자녀만 체크한다. 2008-10-27 권철규 / 안철민		
		if ( partner_cnt == 0 && baby == "Y" && Handi == "N" && conf == "Y" && (relation == "A021" || relation == "A102") && basic == "N") {
			if (confirm(getFieldValue("S2_K_NAME",i)+"를 기본공제 대상자로 하시겠습니까?\n\n기본공제 대상자로 하시려면 [확인] 그렇지 않으면 [취소]입니다.\n\n※ 맞벌이부부의 경우 자녀양육비는 기본공제여부와 상관없이 선택 공제가 가능합니다.")==false) {
				setFieldValue("S2_BASIC",i , "N");
				basic = "N";	
			}else{
				setFieldValue("S2_BASIC",i , "Y");
				// 현시점에서 변경된 기본공제대상자 여부를 변수에 할당하여 아래로직 회피 하지 않도록..(에러방지)
				// 2008-11-14 권철규 
				basic = "Y";	
			}
		}
		
		
		/*
			2008 연말정산 수정분 
			2008-11-14 권철규 / 안철민 	
			기본공제 대상자에 체크되어 있고 주민등록상의 출생년도가 당해년도인 자녀를 등록하는 경우에는 
			출산입양 항목에 자동으로 체크되어 저장되도록 설정
			체크항목에 관계가 손자녀의 경우도 추가 2009-01-30 권철규 / 이승원
		*/	
		if ((conf == "Y" && jno.substring(0,2) == BaseYear.substring(2,4) && basic == "Y" && childbirth_yn == "N") && (relation == "A021" || relation == "A024")){				

			if (jno.substring(7,8) == "3" || jno.substring(7,8) == "4" || jno.substring(7,8) == "7" || jno.substring(7,8) == "8") {		
	
				alert("금년 출생한 자녀, 손자녀는 출산입양공제를 받을수 있어 자동으로 체크 후 저장합니다.");
				setFieldValue("S2_CHILDBIRTH_YN",i , "Y");		
				childbirth_yn = "Y";	
			}	
		}
		
		/*
			위탁아동이 출산입양공제에 체크되어있으면 체크해제
			2013-01-05 박상현
		*/
		if (relation == "A102" && childbirth_yn == "Y") {
			alert("위탁아동의 경우는 출산,입양공제 대상이 아닙니다.");
			setFieldValue("S2_CHILDBIRTH_YN",i , "N");		
			childbirth_yn = "N";
		}

		//  위탁아동의 경우는 만18세까지만 기본공제대상자로 인정한다.
		if ( getAgeFromJuminNo(jno) > 18 && basic == "Y" && relation == "A102") {
			alert("위탁아동의 경우는 만18세까지만 기본공제 대상자로 인정합니다.");		
			setFieldValue("S2_BASIC",i , "N");
			return false;
		}			

		/*
			출산 입양공제는 기본공제 대상자에 한해서만 가능하다.
			2010-01-25 권철규 
		*/	
		if (conf == "Y" && basic == "N" && childbirth_yn == "Y") {
		
			alert("출산,입양공제는 기본공제 대상자에 한해서만 가능합니다.");
			document.getElementById("S2_TROW" + i + "_CHILDBIRTH_YN").focus();					
			return false;
		}

						

		//	선택되어진 관계코드의 성별과 주민번호의 성별이 같은지 체크한다
		//  외조부, 외조모 ,배우자외조부, 배우자외조모 추가
		//  No.5873 연말정산 인적공제 대상자 코드 추가 2009-01-16 권철규 / 안철민
		//if (((relation == "A009" || relation == "A010" || relation == "A017" || relation == "A018" || relation == "A033" || relation == "A049" || relation == "A057" || relation == "A065" || relation == "A073" || relation == "A081") && getSexFromJuminNo(jno) != "Woman" )
		//	 || ((relation == "A005" || relation == "A006" || relation == "A013" || relation == "A014" || relation == "A053" || relation == "A061" || relation == "A069" || relation == "A077" || relation == "A025" || relation == "A045") && getSexFromJuminNo(jno) != "Men" )){	
		if (((relation == "A009" || relation == "A010" || relation == "A017" || relation == "A018" || relation == "A033" || relation == "A049" || relation == "A057" || relation == "A065" || relation == "A073" || relation == "A081" || relation == "A058" || relation == "A066") && getSexFromJuminNo(jno) != "Woman" )		
			 || ((relation == "A005" || relation == "A006" || relation == "A013" || relation == "A014" || relation == "A053" || relation == "A061" || relation == "A069" || relation == "A077" || relation == "A025" || relation == "A045" || relation == "A062" || relation == "A054") && getSexFromJuminNo(jno) != "Men" )){					
			 alert("선택하신 관계의 성별과 주민번호의 성별이 일치하지 않습니다.");
			document.getElementById("S2_TROW" + i + "_RELATION").focus();					
			return false;
		}	

		// 본인과 배우자의 성별을 체크함
		if( ( relation == "A001" )&&(getSexFromJuminNo(getValue("S1_SELF_JUMIN_NO")) == getSexFromJuminNo(jno)) ){
			alert("본인과 배우자의 성별은 같지 않아야 합니다.\n다시 확인하여 주십시오!");
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();					
			return false;	
		}
			
/*
		// 본인과 부모자녀와의 나이차가 19년 미만이면 확인메세지 띄움
		if( ((relation == "A005" || relation == "A009") && (getAgeFromJuminNo(jno) - getAgeFromJuminNo(getValue("S1_SELF_JUMIN_NO")) < 19)) 
		 	|| ((relation == "A021") && (getAgeFromJuminNo(getValue("S1_SELF_JUMIN_NO")) - getAgeFromJuminNo(jno) < 19)) ){
		 	
			alert("본인과 부모 또는 본인과 자녀와의 나이차가 19년 미만입니다!\n대상자 : "+getFieldValue("S2_K_NAME",i));			 
		 }	
*/		 
		
		// 본인이 미혼일때 배우자와 관련된 관계코드를 등록할 수 없음		
		if( ( relation == "A001" || relation == "A013" || relation == "A014" || relation == "A017" || relation == "A018" || relation == "A041" || relation == "A045" || relation == "A049" || relation == "A061" || relation == "A065" || relation == "A077" || relation == "A081") && getValue("S1_MARRIAGE_YN") == "N" ){
			alert("결혼여부가 미혼이면 배우자와 관련된 관계코드를 등록하실 수 없습니다.");
			//SearchData();
			return false;
		}		 
		
/*		
		2009-12-07 권철규 기본공제 대상자와 특별공제 대상자 통합으로 인하여 해당 로직 주석 처리함
		// 배우자 등록시 기본공제대상자 또는 특별공제대상자 한쪽에만 등록되어있는지 체크
		if(relation == "A001" && getFieldValue("S2_BORA_MODE",i) == "INS") {
			var BoraData = new DataDictionary("G_FD11012_2");
			BoraData.sheet = "1";
			BoraData.controltype = "F";
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));			
			var DataValue = SelectData(BoraData);
			
			var PartnerCnt = SelectValue(DataValue,"CNT");
			
			if ( PartnerCnt > 0 ) {
				alert("배우자는 기본공제대상자 또는 특별공제대상자 한쪽에만 등록 가능합니다.");
				return false;
			}		
		}
		
		// 공제대상자 등록시 기본공제대상자 또는 특별공제대상자 한쪽에만 등록되어있는지 체크
		// 추가사항 - 2008-10-27 권철규 / 안철민 
		if(relation != "A001" && getFieldValue("S2_BORA_MODE",i) == "INS") {
			var BoraData = new DataDictionary("G_FD11012_4");
			BoraData.sheet = "1";
			BoraData.controltype = "F";
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));			
			BoraData.addPara("JUMIN_NO",getFieldValue("S2_JUMIN_NO",i));			
			var DataValue = SelectData(BoraData);
			
			var ResultCnt = SelectValue(DataValue,"CNT");
			
			if ( ResultCnt > 0 ) {
				alert("공제대상자는 기본공제대상자 또는 특별공제대상자 한쪽에만 등록 가능합니다\n\n※ 특별공제대상자에 등록된 대상자 : "+getFieldValue("S2_K_NAME",i));
				return false;
			}				
		}				
		
*/		
		// 부녀자공제는 여자일 경우만
	if ( getValue("S1_WOMAN_YES") == "Y" &&  getSexFromJuminNo(getValue("S1_SELF_JUMIN_NO")) == "Men" ) {
		alert("부녀자공제는 본인이 여자일 경우만 설정할 수 있습니다.");
//		setValue("S1_WOMAN","N");
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		return false;
	}	
		// 기본공제대상자가 있는지 체크함
		if( basic == "Y" && jno != "" && relation != ""){
			BasicPerson_cnt	 = "Y"
		}

		// 처리할 데이타 건수
		if(getFieldValue("S2_BORA_MODE",i) == "INS"||getFieldValue("S2_BORA_MODE",i) == "UPD"){
			upcnt = upcnt + 1
		}		

	}	

	//여기까지 부양대상자 체크==========================================================================================================================END
//20131212추가 유준상
	var wm = getSexFromJuminNo(getValue("S1_SELF_JUMIN_NO"));
	var marriyn = getValue("S1_MARRIAGE_YN");
	var householder = getValue("S1_HOUSEHOLDER_YES");
	var womanyn = "n";
	var hanbumoyn = "n";
	
	var womanyn = getValue("S1_WOMAN_YES");
	
	var hanbumoyn = getValue("S1_HANBUMO_YES");
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	for(var j=1;j<=rcnt;j++){
		var relation = getFieldValue("S2_RELATION",j);
		var basic = getFieldValue("S2_BASIC",j);
        if ((relation == "A021" || relation == "A022" || relation == "A023" || relation == "A074" || relation == "A075" || relation == "A024") && basic=="Y") {
			var relabasic = "Y";//직계비속 입양자
			//alert(relabasic);
			//alert(relation);
			break;
        } else {
			var relabasic="N";
		}
			//alert(basic);
	}
	
	for(var j=1;j<=rcnt;j++){
		var relation = getFieldValue("S2_RELATION",j);
		var basic = getFieldValue("S2_BASIC",j);
        if ( basic=="Y") {
			//var relabasic = "Y";//직계비속 입양자
			//alert(relabasic);
			//alert(relation);
			break;
        } else {
			var basic="N";
		}
			//alert(basic);
	}
	//////////////////////////////////////////////
	//1
	if (wm=="Woman" && marriyn=="Y")
	{
		if (womanyn=="N")
		{
		alert("부녀자공제 대상 이십니다.");
		}
		setValue("S1_WOMAN_YES","Y");
		setValue("S1_WOMAN_NO","N");
		setValue("S1_WOMAN","Y");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
		//return true;
	}
	
	//9                ******
	//alert(rcnt);
//	alert(wm);
//	alert(marriyn);
//	alert("b"+basic);
//	alert("r"+relabasic);
	//alert(householder);
	if (wm=="Woman" && marriyn=="N" && basic=="Y" && relabasic=="Y" && householder=="Y")// && hanbumoyn=="N")
	{
		
		if (hanbumoyn=="N") {
			if (confirm("부녀자 와 한부모 공제 대상 이십니다.\n\n한부모로 공제 받으시겠습니까?\n\n참고)부녀자 50만원 / 한부모 100만원 공제 됩니다.")) {
				setValue("S1_WOMAN_YES","N");
				setValue("S1_WOMAN_NO","Y");
				setValue("S1_WOMAN","N");
				setValue("S1_HANBUMO_YES","Y");
				setValue("S1_HANBUMO_NO","N");
				setValue("S1_HANBUMO","Y");
			} else {//부녀자로 공제
				setValue("S1_WOMAN_YES","Y");
				setValue("S1_WOMAN_NO","N");
				setValue("S1_WOMAN","Y");
				setValue("S1_HANBUMO_YES","N");
				setValue("S1_HANBUMO_NO","Y");
				setValue("S1_HANBUMO","N");
			}
		} else {
				setValue("S1_WOMAN_YES","N");
				setValue("S1_WOMAN_NO","Y");
				setValue("S1_WOMAN","N");
				setValue("S1_HANBUMO_YES","Y");
				setValue("S1_HANBUMO_NO","N");
				setValue("S1_HANBUMO","Y");
		}
	}
	
	//10                 *****                                          *****
	if (wm=="Woman" && marriyn=="N" && basic=="Y" && relabasic=="Y" && householder=="N")// && hanbumoyn=="N")
	{
		if (hanbumoyn=="N")
		{
		alert("한부모공제 대상 이십니다.");
		}
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","Y");
		setValue("S1_HANBUMO_NO","N");
		setValue("S1_HANBUMO","Y");
	}
	
	//11                *****                         ****
	if (wm=="Woman" && marriyn=="N" && basic=="Y" && relabasic=="N" && householder=="Y")
	{
		if (womanyn=="N")
		{
		alert("부녀자공제 대상 이십니다.");
		}
		setValue("S1_WOMAN_YES","Y");
		setValue("S1_WOMAN_NO","N");
		setValue("S1_WOMAN","Y");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}
	
	//12                *****                         ****
	if (wm=="Woman" && marriyn=="N" && basic=="Y" && relabasic=="N" && householder=="N")
	{
		if (womanyn=="Y" || hanbumoyn=="Y")
		{
		alert("부녀자 / 한부모공제 해당 없습니다..");
		}
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}
	
	//13                *****                         ****
	if (wm=="Woman" && marriyn=="N" && basic=="N" && relabasic=="Y" && householder=="Y")
	{
		if (womanyn=="Y" || hanbumoyn=="Y")
		{
		alert("부녀자 / 한부모공제 해당 없습니다..");
		}
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}
	
	//14
	if (wm=="Woman" && marriyn=="N" && basic=="N" && relabasic=="Y" && householder=="N")
	{
		if (womanyn=="Y" || hanbumoyn=="Y")
		{
		alert("부녀자 / 한부모공제 해당 없습니다..");
		}
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}
	
	//15                
	if (wm=="Woman" && marriyn=="N" && basic=="N" && relabasic=="N" && householder=="Y")
	{
		if (womanyn=="Y" || hanbumoyn=="Y")
		{
		alert("부녀자 / 한부모공제 해당 없습니다..");
		}
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}
	
	//16               
	if (wm=="Woman" && marriyn=="N" && basic=="N" && relabasic=="N" && householder=="N")
	{
		if (womanyn=="Y" || hanbumoyn=="Y")
		{
		alert("부녀자 / 한부모공제 해당 없습니다..");
		}
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}

	//17 ~ 24
	if (wm=="Men" && marriyn=="Y")
	{
		//alert(" 한부모공제 해당 없습니다..");
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}
	
	//25               
	if (wm=="Men" && marriyn=="N" && basic=="Y" && relabasic=="Y" && householder=="Y")// && hanbumoyn=="N")
	{
		if (hanbumoyn=="N")
		{
		alert("한부모공제 대상 이십니다.");
		}
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","Y");
		setValue("S1_HANBUMO_NO","N");
		setValue("S1_HANBUMO","Y");

	}

	//26               
	if (wm=="Men" && marriyn=="N" && basic=="Y" && relabasic=="Y" && householder=="N")// && hanbumoyn=="N")
	{
		if (hanbumoyn=="N")
		{
		alert("한부모공제 대상 이십니다.");
		}
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","Y");
		setValue("S1_HANBUMO_NO","N");
		setValue("S1_HANBUMO","Y");
	}

	//27        
	if (wm=="Men" && marriyn=="N" && basic=="Y" && relabasic=="N" && householder=="Y")
	{
		//alert("한부모공제 해당 없습니다..");
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}

	//28        
	if (wm=="Men" && marriyn=="N" && basic=="Y" && relabasic=="N" && householder=="N")
	{
		//alert("한부모공제 해당 없습니다..");
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}

	//29        
	if (wm=="Men" && marriyn=="N" && basic=="N" && relabasic=="Y" && householder=="Y")
	{
		//alert("한부모공제 해당 없습니다..");
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}

	//30        
	if (wm=="Men" && marriyn=="N" && basic=="N" && relabasic=="Y" && householder=="N")
	{
		//alert("한부모공제 해당 없습니다..");
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}

	//31        
	if (wm=="Men" && marriyn=="N" && basic=="N" && relabasic=="N" && householder=="Y")
	{
		//alert("한부모공제 해당 없습니다..");
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}

	//32        
	if (wm=="Men" && marriyn=="N" && basic=="N" && relabasic=="N" && householder=="N")
	{
		//alert("한부모공제 해당 없습니다..");
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}

	//33        
	if (marriyn=="" && basic=="N" && relabasic=="N" && householder=="")
	{
		//alert("한부모공제 해당 없습니다..");
		setValue("S1_WOMAN_YES","N");
		setValue("S1_WOMAN_NO","Y");
		setValue("S1_WOMAN","N");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		setValue("S1_HANBUMO","N");
	}



	/*	
	
	// 결혼여부가 기혼(Y)이고 여성이면 부녀자공제에 자동체크
//20131104유준상이 막음 한부모가 추가 되어 자동체크 없앰 / 20131209 다시원우ㅣ치
	if ( getValue("S1_MARRIAGE_YN") == "Y" && getSexFromJuminNo(getValue("S1_SELF_JUMIN_NO")) == "Woman" && (getValue("S1_HANBUMO_YES") == "N" || getValue("S1_HANBUMO_YES") == "")) {
		alert("부녀자공제 대상 이십니다.");
		setValue("S1_WOMAN","Y");
		setValue("S1_WOMAN_YES","Y");
		setValue("S1_WOMAN_NO","N");
	}	
	
	
	// 결혼여부가 미혼(N)이면서 세대주이고 기본공제대상자가 있고 여성이면 부녀자공제에 자동체크
//20131104유준상이 막음 한부모가 추가 되어 자동체크 없앰 / 20131209 다시원우ㅣ치
	if( getValue("S1_MARRIAGE_YN") == "N" && getValue("S1_HOUSEHOLDER_YES") == "Y" && BasicPerson_cnt == "Y" && getSexFromJuminNo(getValue("S1_SELF_JUMIN_NO")) == "Woman"  && getValue("S1_HANBUMO_YES") == "N"){
		alert("부녀자 공제 대상이십니다.");
		setValue("S1_WOMAN","Y");
		setValue("S1_WOMAN_YES","Y");
		setValue("S1_WOMAN_NO","N");
	}	
	
	
	// 결혼여부가 미혼(N)일때 세대주에 체크되어 있고 기본공제대상자가 있는 인원만 부녀자여부를 저장
//	if( getValue("S1_WOMAN_YES") == "Y" && getValue("S1_MARRIAGE_YN") == "N" && (getValue("S1_HOUSEHOLDER_NO") == "Y" || BasicPerson_cnt == "N") ){
//		alert("부녀자여부는 기혼일때 또는 미혼이면서 세대주이고 기본공제 대상자가 있는 경우에만 적용가능합니다.");
//		setValue("S1_WOMAN","N");		
//		setValue("S1_WOMAN_YES","N");
//		setValue("S1_WOMAN_NO","Y");
//		return false;
//	}	
	
//	if( getValue("S1_MARRIAGE_YN") == "N" && (getValue("S1_HOUSEHOLDER_NO") == "Y" || BasicPerson_cnt == "N") ){
//		alert("부녀자여부는 기혼일때 또는 미혼이면서 세대주이고 기본공제 대상자가 있는 경우에만 적용가능합니다.");
//		setValue("S1_WOMAN","N");		
//		setValue("S1_WOMAN_YES","N");
//		setValue("S1_WOMAN_NO","Y");
//		return false;
//	}	
	
	if(getValue("S1_WOMAN_YES") == "Y") {
		setValue("S1_WOMAN","Y");
	}
	if(getValue("S1_WOMAN_NO") == "Y") {
		setValue("S1_WOMAN","N");
	}
//'20131104유준상 추가 s
	// 한부모공제는 배우자가 없는경우
	//alert(getValue("S1_HANBUMO_YES"));
	var sonindi=0;
	if (getValue("S1_HANBUMO_YES") == "Y"){
		//배우자가 등록된 상태에서 부녀자 공제 체크를 하였다면 중단
		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");	
		for(var i=1;i<=rcnt;i++){	
			var relation = getFieldValue("S2_RELATION",i);		
			//alert(relation);
			if ( getValue("S1_HANBUMO_YES") == "Y" && relation == "A001") {
				alert("한부모 공제가 체크된 경우 배우자를 등록하실 수 없습니다.");		
				setValue("S1_HANBUMO_YES","N");
				setValue("S1_HANBUMO_NO","Y");
				document.getElementById("S2_TROW" + i + "_RELATION").focus();		
				return false;
			}
			if ( getValue("S1_HANBUMO_YES") == "Y" && relation == "A021") {
				sonindi=1;
			}
		}
	
	}
	
	if ( getValue("S1_HANBUMO_YES") == "Y" && getValue("S1_MARRIAGE_YN") == "Y") {
		alert("기혼인 경우 한부모 공제가 안되오니 확인 바랍니다.");
		setValue("S1_HANBUMO_YES","N");
		setValue("S1_HANBUMO_NO","Y");
		return false;
	}
	
	if (getValue("S1_MARRIAGE_YN") == "N")
	{
		var rcnt = BoraScreen.getScreenInfo(2, "record_counter");	
		for(var i=1;i<=rcnt;i++){	
			var relation = getFieldValue("S2_RELATION",i);		
			var basic = getFieldValue("S2_BASIC",i);		
			alert(basic);
			if (( relation == "A021" || relation == "A022" || relation == "A023" || relation == "A074" || relation == "A075" || relation == "A024") && (basic=="Y")) {
				alert("한부모 공제 대상자 이십니다.");		
				setValue("S1_HANBUMO_YES","Y");
				setValue("S1_HANBUMO_NO","N");
				setValue("S1_WOMAN_YES","N");
				setValue("S1_WOMAN_NO","Y");
				//document.getElementById("S2_TROW" + i + "_RELATION").focus();		
				//return false;
			} else {
				if (basic=="N")
				{
				alert("기본공제대상이 없으므로 한부모 공제 대상이 안되십니다.");		
				setValue("S1_HANBUMO_YES","N");
				setValue("S1_HANBUMO_NO","Y");
				//setValue("S1_WOMAN_YES","N");
				//setValue("S1_WOMAN_NO","Y");
				}
			}
			if ( getValue("S1_HANBUMO_YES") == "Y" && relation == "A021") {
				sonindi=1;
			}
		}
		//alert(".");
		//setValue("S1_HANBUMO_YES","Y");
		//setValue("S1_HANBUMO_NO","N");
		//return false;
	}
	if ( getValue("S1_HANBUMO_YES") == "Y" && sonindi == 0) {
		alert("한부모 공제가 체크된 경우 직계비속 또는 입양자가 있어야 합니다..");		
		//setValue("S1_HANBUMO_YES","N");
		//setValue("S1_HANBUMO_NO","Y");
		return false;
	}
	
	if(getValue("S1_HANBUMO_YES") == "Y") {
		setValue("S1_HANBUMO","Y");
		setValue("S1_WOMAN_NO","Y");
	}
	if(getValue("S1_HANBUMO_NO") == "Y") {
		setValue("S1_HANBUMO","N");
	}
//'20131104유준상 추가 s
	
	if(getValue("S1_HOUSEHOLDER_YES") == "Y") {
		setValue("S1_HOUSEHOLDER","Y");
	}
	if(getValue("S1_HOUSEHOLDER_NO") == "Y") {
		setValue("S1_HOUSEHOLDER","N");
	}
	
//	if(getValue("S1_HANDI_YES") == "Y") {
//		setValue("S1_HANDI","Y");
//	}
//	if(getValue("S1_HANDI_NO") == "Y") {
//		setValue("S1_HANDI","N");
//	}
*/

/*
	// 부녀자,장애인,세대주,기혼여부 체크의 변경사항을 수정함
	if (getValue("S1_BORA_CONFIRM") == "Y" && getValue("S1_BORA_MODE")=="INS"){
		UpdateMaster();
		meUnload();
	} 	
*/	
	if (upcnt == 0){
		if (document.sForm.indi.value!="1")
		{
			afterSendData();
			return false;
		}
	}
	return true;
	
}
function afterDeleteData(val){
	// 부녀자공제 여부 조건관련 오류체크 - 자동체크된 부녀자 공제 중 부양가족 삭제로 인하여 부녀자공제 여부 조건이 변경될 경우를 대비 SELECT DATA 를 실행한다. 정원식 200-12-29 정원식
	var BoraData = new DataDictionary("G_FD11012_5");
	BoraData.sheet = "1";
	BoraData.controltype = "E";

	BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
	BoraData.addPara("WOMAN",getValue("S1_WOMAN"));
//'20131104유준상 추가 s
	BoraData.addPara("HANBUMO",getValue("S1_HANBUMO"));
//'20131104유준상 추가 e
	BoraData.addPara("HOUSEHOLDER",getValue("S1_HOUSEHOLDER"));	
	BoraData.addPara("MARRIAGE_YN",getValue("S1_MARRIAGE_YN"));	
	BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));		
	BoraData.addPara("WORKER","<%=BORAEMPNO%>");	

	var DataValue = SelectData(BoraData);
	//UpdateMaster();  //트리거에 의한 업데이트 처리로 UPDATEMASTER 주석처리 2006-11-02 송철수
	document.sForm.indi.value="1";
	meUnload();
	SearchData();
	//location.reload();
	//alert("aa");
	//return true;
}
function afterSendData(){
	UpdateMaster();  //트리거에 의한 업데이트 처리로 UPDATEMASTER 주석처리 2006-11-02 송철수
	meUnload();
	SearchData();
	return true;
}

function UpdateMaster(){
	var BoraData = new DataDictionary("G_FD11002_1");
	BoraData.sheet = "1";
	BoraData.controltype = "E";

	BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
	BoraData.addPara("WOMAN",getValue("S1_WOMAN"));
//'20131104유준상 추가 s
	BoraData.addPara("HANBUMO",getValue("S1_HANBUMO"));
//'20131104유준상 추가 s
	BoraData.addPara("HANDI_CODE",getValue("S1_HANDI_CODE"));		
	BoraData.addPara("HOUSEHOLDER",getValue("S1_HOUSEHOLDER"));	
	BoraData.addPara("MARRIAGE_YN",getValue("S1_MARRIAGE_YN"));	
	BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));		
	BoraData.addPara("WORKER","<%=BORAUSERID%>");	
	BoraData.addPara("BASIC_DEDU_CHANGE_NO",getValue("S1_BASIC_DEDU_CHANGE_NO"));	
	BoraData.addPara("BASIC_DEDU_CHANGE_YES",getValue("S1_BASIC_DEDU_CHANGE_YES"));	
	BoraData.addPara("HOUSE_TAKE_YN",getValue("S1_HOUSE_TAKE_YN"));
	
	
	var DataValue = SelectData(BoraData);
	
	setValue("S1_BORA_CONFIRM","");
	setValue("S1_BORA_MODE","");	
} 

//나이(6세)체크
function chkage(jno){

 var now, nowyear, nowmonth, str, yy, zz, aa, bb, age;

 now = "20071231";
 nowyear = now.substring(0,4);
 nowmonth = now.substring(4,8);
 
 str = jno;
 yy = parseInt(str.substring(7,8));
 zz = str.substring(0,2);
 aa = str.substring(2,6);
 bb = parseInt(nowmonth);
 
 if(yy == 1 || yy == 2){
 	data = parseInt("19" + zz);
 }else if(yy == 3 || yy == 4){
 	data = parseInt("20" + zz);
 }
 
	if(aa <= bb){	
		age = parseInt(nowyear-data);	
	}else{	
		age = parseInt(nowyear-data-1); 	
	}	

	if(age > 6){
		return false;
	}
	return true;
}
   
//주민번호 체크
function Jumin_Check(Jumin_No){
	var juminCheckYn = true;

	if (juminCheckYn != true){
		while(Jumin_No.indexOf("-")!=-1){
			Jumin_No= Jumin_No.replace("-","");
		}
	
		// 주민번호 앞부분이 년월일에 맞는 포맷인지 체크
		var CheckYear = Jumin_No.substring(6,7);
	
		if ( CheckYear == "1" || CheckYear == "2" || CheckYear == "5" || CheckYear == "6" ) {
			var JuminNo1 = '19' + Jumin_No.substring(0,6);
		} else if ( CheckYear == "9" || CheckYear == "0" ) {
			var JuminNo1 = '18' + Jumin_No.substring(0,6);
		} else {
			var JuminNo1 = '20' + Jumin_No.substring(0,6);
		}
	
		var MyRegExp = IsDate(JuminNo1);
	
		if (MyRegExp == false){
			return false;
		}
		
		// 외국인은 체크하지 않음.	
		
		if (Jumin_No.charAt(6) >= 5) {
			return true;
		}	
		//주민번호 체크 알고리즘으로 체크하기 
		var val = 0; 
		var jno = Jumin_No;
		for ( var i = 0; i <=11 ; i++){ 
			val = val + ((i%8+2) * parseInt(jno.substring(i,i+1))) 
		} 
		val = 11 - (val % 11) 
		val = val % 10 
		
		if (val != jno.substring(12,13)) { 
			return false; 
		} 
	}
	return true; 
}

// 사업자등록번호 체크
function Regi_Check(Regi_Num) {

	var cdV = Regi_Num.replace("-","");
	var cdV = cdV.replace("-","");
	var calStr1 = "13713713", biVal = 0, tmpCal;
	var calLast = cdV.substring(9,10);

	for (i=0; i < 8; i++) {
		biVal = biVal + (parseFloat(cdV.substring(i,i+1)) * parseFloat(calStr1.substring(i,i+1))) % 10;
	}

	tmpCal = parseFloat(cdV.substring(8,9)) * 5 + "0";
	chkVal = parseFloat(tmpCal.substring(0,1)) + parseFloat(tmpCal.substring(1,2));

	chkDigit = (10 - (biVal + chkVal) % 10) % 10;

	if (calLast != chkDigit) {
		return false;
	} else {
		return true;
	}
	
	return;
}

function meUnload(){
		var openerPage = opener.location;
		var openerPageStr = openerPage.toString();
		var openerPageDim = openerPageStr.split("/");
		var openerPageName = openerPageDim[openerPageDim.length-1].split("?");

		var ActionUrl = openerPageName[0].toUpperCase();	
		var ActionUrl = ActionUrl.replace(".ASP","_PROC.ASP");	
		ActionUrl = ActionUrl + "?Open_Ref=human"
//alert(ActionUrl);
		opener.form.action=ActionUrl;
		opener.form.submit();
}

/*
 2009년 연말정산 수정분
 2009-12-18 권철규 
 첫번째 행의 기본공제 여부 Y 삭제

function afterRowInsert(){
	setValue("S2_BASIC","Y");
	setValue("S2_BORA_CONFIRM","N");	
}

*/

// 2008년 연말정산 1차 수정분 
// 2008-10-17 권철규 / 안철민 
// 기본공제 대상자 화면에 들어왔을때 저장된 데이터가 없는 경우 
// 보여지는 첫번째 행의 기본공제 여부를 Y로 셋팅한다.
function afterinitializeScreen(){
<%if indi="1" then%>
document.sForm.indi.value="0";
beforeSendData();
<%end if%>

/*
 2009년 연말정산 수정분
 2009-12-18 권철규 
 첫번째 행의 기본공제 여부 Y 삭제

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");

	for(var i=1;i<=rcnt;i++){

		Mode = getFieldValue("S2_BORA_MODE",i);
		
		if ((rcnt == "1")&&(Mode == "")) {
		
			setFieldValue("S2_BASIC",i , "Y");			
			setFieldValue("S2_BORA_CONFIRM",i , "");		
			setFieldValue("S2_BORA_MODE",i , "");					
		}
	}
	*/

	// 수정사항 - 화면에 처음들어올때 포커스는 첫행의 체크박스로 고정 
	// 2008-10-27 권철규 / 안철민  
	document.getElementById("S2_TROW1_BORA_CONFIRM").focus();						
}


/*--------------------------------------------------정정내역 스크립트-------------------------------------------------------*/

function BatchProcess(Gubun) {

	if ( Gubun == "Delete" && confirm("정정내역을 삭제하시겠습니까?") == true) {


			var BoraData = new DataDictionary("G_FD06010_A001");

			BoraData.sheet = "1";
			BoraData.controltype = "F";

			BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));
			BoraData.addPara("BASE_YEAR",getValue("S3_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S3_EMP_NO"));
			BoraData.addPara("PROGRAM_NAME","FD06020");
			BoraData.addPara("WORKER","<%=BORAUSERID%>");						
			
			var DataValue = SelectData(BoraData);
			
			var ReturnMessage = SelectValue(DataValue,"RETURNMESSAGE");

			alert(ReturnMessage);
			SearchData();		
	
	} 	

}

function CHANGE_WORKER(){

	var fieldName = event.srcElement.name;
	var fieldLen = fieldName.length;
	var changeField = "S3_WORKER_" + fieldName.substring(8,fieldLen);

	setValue(changeField, "<%=SESSION("USER_ID")%>");	

}

function after_EditSendData(){

	var BoraData = new DataDictionary("G_FD06010_A001");

	BoraData.sheet = "1";
	BoraData.controltype = "F";

	BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));
	BoraData.addPara("BASE_YEAR",getValue("S3_BASE_YEAR"));
	BoraData.addPara("EMP_NO",getValue("S3_EMP_NO"));
	BoraData.addPara("PROGRAM_NAME","");
	BoraData.addPara("WORKER","<%=BORAUSERID%>");	
	
	var DataValue = SelectData(BoraData);	
}


//function YES() {
//	setFieldValue("S1_BASIC_DEDU_CHANGE_YES",1, "Y");
//	setFieldValue("S1_BASIC_DEDU_CHANGE_NO", 1, "N");
//}
//function NO() {
//	setFieldValue("S1_BASIC_DEDU_CHANGE_YES", 1, "N");
//	setFieldValue("S1_BASIC_DEDU_CHANGE_NO", 1, "Y");
//}


function YES() {
	setFieldValue("S1_BASIC_DEDU_CHANGE_YES",1, "Y");
	setFieldValue("S1_BASIC_DEDU_CHANGE_NO", 1, "N");
}
function NO() {
	setFieldValue("S1_BASIC_DEDU_CHANGE_YES", 1, "N");
	setFieldValue("S1_BASIC_DEDU_CHANGE_NO", 1, "Y");
}
function CHK_HANBUMO() {
var mar = getFieldValue("S1_MARRIAGE_YN",1);
//alert(mar);
if (mar=="Y")
{
	setFieldValue("S1_HANBUMO_YES",1, "N");
	setFieldValue("S1_HANBUMO_NO",1, "Y");
}
}
function YES() {
	setFieldValue("S1_BASIC_DEDU_CHANGE_YES",1, "Y");
	setFieldValue("S1_BASIC_DEDU_CHANGE_NO", 1, "N");
}
function NO() {
	setFieldValue("S1_BASIC_DEDU_CHANGE_YES", 1, "N");
	setFieldValue("S1_BASIC_DEDU_CHANGE_NO", 1, "Y");
}
//20131104유준상 변경
function WOMAN_YES() {
var hanbumo = getFieldValue("S1_HANBUMO_YES",1);
//alert(hanbumo);
	if (hanbumo=="Y")
	{
	alert("부녀자공제와 한부모공제는 동시공제가 안됩니다.\n\n참고)부녀자공제는 50만원 한부모공제는 100만원입니다.\n\n자동으로 한부모공제 적용됩니다.");
	setFieldValue("S1_WOMAN_YES",1, "N");
	setFieldValue("S1_WOMAN_NO", 1, "Y");

	setFieldValue("S1_HANBUMO_YES",1, "Y");
	setFieldValue("S1_HANBUMO_NO", 1, "N");
    } else {
	setFieldValue("S1_WOMAN_YES",1, "Y");
	setFieldValue("S1_WOMAN_NO", 1, "N");
	}
}
function WOMAN_NO() {
	setFieldValue("S1_WOMAN_YES", 1, "N");
	setFieldValue("S1_WOMAN_NO", 1, "Y");
}
//20131104 유준상 한부모여부 추가S
function HANBUMO_YES() {
var mar = getFieldValue("S1_MARRIAGE_YN",1);
	if (mar=="Y")
	{
	alert("기혼자는 한부모공제를 받을 수 없습니다.");
	setFieldValue("S1_HANBUMO_YES",1, "N");
	setFieldValue("S1_HANBUMO_NO", 1, "Y");
	return false;
	}
//alert(mar);
var wom = getFieldValue("S1_WOMAN_YES",1)
	if (wom=="Y")
	{
	alert("부녀자공제는 자동 취소 됩니다.\n\n참고)부녀자공제는 50만원 한부모공제는 100만원입니다.");
	}
	setFieldValue("S1_HANBUMO_YES",1, "Y");
	setFieldValue("S1_HANBUMO_NO", 1, "N");
	setFieldValue("S1_WOMAN_YES",1, "N");
	setFieldValue("S1_WOMAN_NO", 1, "Y");
}
function HANBUMO_NO() {
	setFieldValue("S1_HANBUMO_YES", 1, "N");
	setFieldValue("S1_HANBUMO_NO", 1, "Y");
}
//20131104 유준상 한부모여부 추가E
function HOUSEHOLDER_YES() {
	setFieldValue("S1_HOUSEHOLDER_YES",1, "Y");
	setFieldValue("S1_HOUSEHOLDER_NO", 1, "N");
}
function HOUSEHOLDER_NO() {
	setFieldValue("S1_HOUSEHOLDER_YES", 1, "N");
	setFieldValue("S1_HOUSEHOLDER_NO", 1, "Y");
}

//function HANDI_YES() {
//	setFieldValue("S1_HANDI_YES",1, "Y");
//	setFieldValue("S1_HANDI_NO", 1, "N");
//}
//function HANDI_NO() {
//	setFieldValue("S1_HANDI_YES", 1, "N");
//	setFieldValue("S1_HANDI_NO", 1, "Y");
//}

function BASIC_CHECK(){
	var ele = event.srcElement;
	var rowNum = BoraScreen.getRowCnt(ele.id);
	
	var empNo = getValue("S1_EMP_NO");
	var baseYear = getValue("S1_BASE_YEAR");
	var basic = getFieldValue("S2_BASIC",rowNum);
	var num = getFieldValue("S2_NUM",rowNum);
	
	if (basic == "N") {
			var BoraData = new DataDictionary("G_FD11302_1");
				BoraData.sheet = "1";
				BoraData.controltype = "F";
				BoraData.addPara("EMP_NO",empNo);
				BoraData.addPara("BASE_YEAR",baseYear);			
				BoraData.addPara("NUM",num);			
				var DataValue = SelectData(BoraData);
				var errString = SelectValue(DataValue,"ERR_STRING");
				
				if ( errString != "" ) {
					alert(errString);
					setFieldValue("S2_BASIC",rowNum , "Y");
					return false;
				}
		return;
	}
}
</script>

<%	
	DIM COM_CODE	,BASE_YEAR	,EMP_NO		,CALCU_YN		,Mid_Calcu_YN
	DIM AP_RECV_DATE

	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF

	EMP_NO =BoraGetValue(BoraInit, "EMP_NO") 	

	If Emp_No = "" Then 
		EMP_NO =Request("EMP_NO") 	
	End If 

	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR") 	
	IF BASE_YEAR = "" THEN
		BASE_YEAR = REQUEST("BASE_YEAR")
	END IF

	IF BASE_YEAR = "" THEN
		BASE_YEAR = "2013"
	END IF
	
	Mid_Calcu_YN =BoraGetValue(BoraInit, "Mid_Calcu_YN") 	
	IF Mid_Calcu_YN = "" THEN
		Mid_Calcu_YN = Request("Mid_Calcu_YN")
	End If 
	
	'/******* 해당정산내역이 있는지 살핀다. *******/	
	sDef = ""
	sDef = sDef & " SELECT 	* "
	sDef = sDef & " FROM 	TB6002 "
	sDef = sDef & "	WHERE 	COM_CODE = '"& Com_Code &"'"
	sDef = sDef & "		AND BASE_YEAR = '"& Base_Year &"'"
	sDef = sDef & "		AND	EMP_NO = '"& Emp_No &"' "	
	sDef = sDef & "		AND	MID_CALCU_YN = '"& Mid_Calcu_YN &"'"	

	Set Rs = Dbcon.Execute(sDef)
	
	If Not (Rs.EOF and Rs.BOF) Then
		Calcu_YN = "Y"
	Else 
		Calcu_YN = "N"
	End If
	
	Rs.Close
	
	'=== 추가서류 검토일이 끝나면 아르바이트 수정 제한 ===
	sDef = ""
	sDef = sDef & " SELECT AP_RECV_DATE "
	sDef = sDef & " FROM 	COMMON.DBO.TB7001 "
	sDef = sDef & "	WHERE 	COM_CODE = '"& Com_Code &"'"

	Set Rs = Dbcon.Execute(sDef)
	
	If Not (Rs.EOF and Rs.BOF) Then
		AP_RECV_DATE = Rs("AP_RECV_DATE")
	End If
	
	Rs.Close
	
	sDef = ""                              
	sDef = sDef & " SELECT	''																	AS BORA_CONFIRM		"
	sDef = sDef & "			,''																	AS BORA_MODE		"
	sDef = sDef & "			,1																	AS BORA_SER			"
	sDef = sDef & "			,A.COM_CODE															AS COM_CODE			"
	sDef = sDef & "			,A.EMP_NO															AS EMP_NO 			"
	sDef = sDef & "			,'"& BASE_YEAR &"'													AS BASE_YEAR		"
	sDef = sDef & "			,'본인'																AS SELF_RELATION 	"
	sDef = sDef & "			,A.K_NAME															AS SELF_K_NAME		"
	'주민등록 번호 암/복호화 2010-09-03 권철규
	'sDef = sDef & "		,A.JUMIN_NO1 + '-' + A.JUMIN_NO2									AS SELF_JUMIN_NO	"
	sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(D.JUMIN_NO,0),'A010') 	AS SELF_JUMIN_NO	"
	'sDef = sDef & "			,ISNULL(C.HANDICAP_TYPE,'N')												AS HANDI			"
	'sDef = sDef & "			,CASE WHEN ISNULL(C.HANDICAP_TYPE,'N') = 'Y' THEN 'Y' ELSE 'N' END	AS HANDI_YES"
	'sDef = sDef & "			,CASE WHEN ISNULL(C.HANDICAP_TYPE,'N') = 'N' THEN 'Y' ELSE 'N' END	AS HANDI_NO"
	'sDef = sDef & "			,ISNULL(C.WOMAN,'N')												AS WOMAN			"
	sDef = sDef & "			,C.HANDI_CODE								AS HANDI_CODE"
	sDef = sDef & "			,CASE WHEN ISNULL(C.WOMAN,'N') = 'Y' THEN 'Y' ELSE 'N' END	AS WOMAN_YES"
	sDef = sDef & "			,CASE WHEN ISNULL(C.WOMAN,'N') = 'N' THEN 'Y' ELSE 'N' END	AS WOMAN_NO"
'20131104유준상 추가 s
	sDef = sDef & "			,CASE WHEN ISNULL(C.HANBUMO,'N') = 'Y' THEN 'Y' ELSE 'N' END	AS HANBUMO_YES"
	sDef = sDef & "			,CASE WHEN ISNULL(C.HANBUMO,'N') = 'N' THEN 'Y' ELSE 'N' END	AS HANBUMO_NO"
'20131104유준상 추가 e
	sDef = sDef & "			,ISNULL(A.ADDRESS,'')												AS ADDRESS			"
	'sDef = sDef & "			,ISNULL(C.HOUSEHOLDER,'N')											AS HOUSEHOLDER		"
	sDef = sDef & "			,CASE WHEN ISNULL(C.HOUSEHOLDER,'N') = 'Y' THEN 'Y' ELSE 'N' END	AS HOUSEHOLDER_YES"
	sDef = sDef & "			,CASE WHEN ISNULL(C.HOUSEHOLDER,'N') = 'N' THEN 'Y' ELSE 'N' END	AS HOUSEHOLDER_NO"
	sDef = sDef & "			,ISNULL(C.MARRIAGE_YN,'N')											AS MARRIAGE_YN		"	
	sDef = sDef & "			,ISNULL(C.BASIC_DEDU_CHANGE_NO,'N')				AS BASIC_DEDU_CHANGE_NO"
	sDef = sDef & "			,ISNULL(C.BASIC_DEDU_CHANGE_YES,'N')			AS BASIC_DEDU_CHANGE_YES"
	sDef = sDef & "			,ISNULL(C.HOUSE_TAKE_YN,'')								AS HOUSE_TAKE_YN"
	sDef = sDef & "	FROM 	TB1001 A"
	sDef = sDef & "			LEFT OUTER JOIN TB2001 B ON	A.COM_CODE = B.COM_CODE AND	A.EMP_NO = B.EMP_NO "
	sDef = sDef & "			LEFT OUTER JOIN TB6001 C ON A.COM_CODE = C.COM_CODE AND A.EMP_NO = C.EMP_NO AND C.BASE_YEAR = '"& BASE_YEAR & "'"	
	sDef = sDef & "			LEFT OUTER JOIN TB6004 D ON A.COM_CODE = D.COM_CODE AND A.EMP_NO = D.EMP_NO AND D.NUM = '0' AND D.BASE_YEAR = '"& BASE_YEAR &"'"	
	sDef = sDef & "	WHERE	1 =1 "
	sDef = sDef & "		AND A.COM_CODE ='"& Com_Code &"'"
	sDef = sDef & "		AND A.EMP_NO ='"& Emp_No &"'"

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
	'Response.write Rs("HANBUMO_NO")
	'Response.end
'If UCase(session("User_ID")) = "ALTOMA" Then
'Response.write sDef
'Response.end
'End if
%>
<BODY BGCOLOR="#FFFFFF" onload="initializeScreen();">
<form name="sForm" method="post">
<input type="hidden" name="indi" value="<%=indi%>">
<input type="hidden" name="com_code" value="<%=com_code%>">
<input type="hidden" name="base_year" value="<%=base_year%>">
<input type="hidden" name="emp_no" value="<%=emp_no%>">
<input type="hidden" name="Mid_Calcu_YN" value="<%=Mid_Calcu_YN%>">
</form>
<table align="center"><tr><td align="right">
	<div CLASS="BUTTON_DIV">
	<table class="BORABUTTONTABLE">
		<TR>
			<% If AP_RECV_DATE < Left(Now(),10) AND UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" Then %>
			<TD align="right">
				<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
			</TD>
			<% Else %>
			<TD align="right">
				<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
			</TD>
			<% End If %>
		</TR>
	</TABLE>
	</div>
</td></tr>
<tr><td>
	<div CLASS="BUTTON_DIV">
	<table class="BORABUTTONTABLE1">
		<TR>
			<TD align="left">
				<font color="blue">※저장, 삭제 시에는 항목의 맨 앞에 "V" 체크 표기 되어야만 합니다.</font><br>
				<font color="#FF0000">※등록된 부양가족을 삭제하시면 관련된 세부명세서(의료비,교육비...)의 해당하는 데이타도 같이 삭제됩니다.<br>
				<!-- 2009-12-07 권철규 기본공제 대상자와 특별공제 대상자 통합으로 인하여 해당 로직 주석 처리함
				※기본공제를 받지 않고 특별공제(의료비, 교육비, 신용카드공제)만 받는 부양가족은 특별공제 대상자에 등록해 주십시오.<br-->
				※여성근로자 이면서 기혼을 선택하시면 부녀자에 자동으로 체크됩니다.<br>
				※배우자와 6세미만 자녀가 등록되는 경우는 6세미만 양육비공제가 자동으로 체크됩니다.<br>
				※경로우대 추가공제는 주민등록번호로 자동 반영 됩니다.<br>
				※부양가족의 기본공제 체크 해제는 등록된 특별공제 항목을 삭제하신 후 가능합니다.<br>
				<!--※대상자 중 기초노령연금을 받으시는 분은 노령연금에 체크해 주십시오.<br>
				※주택관련 공제를 받으실 분은 반드시 세대주에 체크해 주시기 바랍니다.<br-->
				</font>
			</td>
		</TR>	
			</TABLE>
	</div>
</td></tr>
<tr><td height="30">
<div align="center" ID="S1">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"EMP_NO",1)%>
<%=BoraGetTag(Rs,"SELF_RELATION",1)%>
<%'=BoraGetTag(Rs,"HANDI",1)%>
<%=BoraGetTag(Rs,"WOMAN",1)%>
<%'20131104유준상 추가S%>
<%=BoraGetTag(Rs,"HANBUMO",1)%>
<%'20131104유준상 추가e%>
<%=BoraGetTag(Rs,"HOUSEHOLDER",1)%>
<%=BoraGetTag(Rs,"HOUSE_TAKE_YN",1)%>
<%=BoraGetTag(Rs,"BASIC_DEDU_CHANGE_NO",1)%>
<%=BoraGetTag(Rs,"BASIC_DEDU_CHANGE_YES",1)%>
<%
'Response.write "**" & BoraGetTag(Rs,"HANBUMO_NO",1)
'Response.end
%>
<TABLE CLASS="BORAWRITETABLE">
	<TR>
		<TD ALIGN="RIGHT" style="PADDING-LEFT: 3px;FONT-SIZE: 9pt;COLOR: #666746;FONT-FAMILY: Verdana;BACKGROUND-COLOR: #E1E1E1;WIDTH:3%;HEIGHT: 20px;BORDER-RIGHT:1PX SOLID #C3C3C3;TEXT-ALIGN:CENTER;" rowspan="4">근로자본인</TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:14%"><%=BoraGetLabel("SELF_K_NAME",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"SELF_K_NAME",1)%></TD>	
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:8%"><%=BoraGetLabel("SELF_JUMIN_NO",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:11%"><%=BoraGetTag(Rs,"SELF_JUMIN_NO",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:8%"><%=BoraGetLabel("WOMAN",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%;TEXT-ALIGN:LEFT;">Y<%=BoraGetTag(Rs,"WOMAN_YES",1)%>&nbsp;&nbsp;&nbsp;&nbsp;N<%=BoraGetTag(Rs,"WOMAN_NO",1)%></TD>
<!--20131104유준상 추가S-->		
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:8%"><%=BoraGetLabel("HANBUMO",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%;TEXT-ALIGN:LEFT;">Y<%=BoraGetTag(Rs,"HANBUMO_YES",1)%>&nbsp;&nbsp;&nbsp;&nbsp;N<%=BoraGetTag(Rs,"HANBUMO_NO",1)%></TD>
<!--20131104유준상 추가S-->		
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:8%"><%=BoraGetLabel("MARRIAGE_YN",1)%></TD>		
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%;TEXT-ALIGN:LEFT;"><%=BoraGetTag(Rs,"MARRIAGE_YN",1)%></TD>
	</TR>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:14%"><%=BoraGetLabel("HANDI_CODE",1)%></TD>
		<!--<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%;TEXT-ALIGN:LEFT;" colspan="3">Y<%'=BoraGetTag(Rs,"HANDI_YES",1)%>&nbsp;&nbsp;&nbsp;&nbsp;N<%'=BoraGetTag(Rs,"HANDI_NO",1)%></TD>-->
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%;TEXT-ALIGN:LEFT;" colspan="3"><%=BoraGetTag(Rs,"HANDI_CODE",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:8%" colspan="3"><%=BoraGetLabel("HOUSEHOLDER",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:5%;TEXT-ALIGN:LEFT;" colspan="3">Y<%=BoraGetTag(Rs,"HOUSEHOLDER_YES",1)%>&nbsp;&nbsp;&nbsp;&nbsp;N<%=BoraGetTag(Rs,"HOUSEHOLDER_NO",1)%></TD>
	<TR>
	</TR>
	<!--TR>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:14%"><%=BoraGetLabel("BASIC_DEDU_CHANGE_NO",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:24%" colspan="3">&nbsp;전년과동일&nbsp;<%=BoraGetTag(Rs,"BASIC_DEDU_CHANGE_NO",1)%>&nbsp;&nbsp;&nbsp;&nbsp;변동&nbsp;<%=BoraGetTag(Rs,"BASIC_DEDU_CHANGE_YES",1)%>&nbsp;&nbsp;&nbsp; </TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:14%" colspan="2"><%=BoraGetLabel("HOUSE_TAKE_YN",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:24%" colspan="6"><%=BoraGetTag(Rs,"HOUSE_TAKE_YN",1)%></TD>
	</TR>
	<TR>
	<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:62%" colspan="12"><font color=BLUE>※ 인적공제 항목이 전년과 동일한 경우에는 주민등록표등본을 제출하지 아니합니다.</font></TD>
	</TR-->
	<TR>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:14%"><%=BoraGetLabel("ADDRESS",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:86%" colspan="13"><%=BoraGetTag(Rs,"ADDRESS",1)%></TD>
	</TR>		
</TABLE>
</div>
<br><font color="blue">※ 부양가족</font><br>
<div align="center" ID="S2">
<%	
		sDef = ""
		sDef = sDef & " SELECT	 A.COM_CODE "
		sDef = sDef & " 		,A.BASE_YEAR "
		sDef = sDef & " 		,A.NUM "
		sDef = sDef & " 		,A.EMP_NO "
		sDef = sDef & " 		,A.RELATION "
		sDef = sDef & " 		,COMMON.DBO.F_FINDCODE('AAAA','06',A.RELATION) AS RELATION_NAME "
		sDef = sDef & " 		,A.K_NAME "
		'주민등록 번호 암/복호화 2010-09-03 권철규	
		'sDef = sDef & " 		,A.JUMIN_NO "
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(A.JUMIN_NO,0),'A010') 	AS JUMIN_NO	"		
		sDef = sDef & " 		,A.ADDRESS "
		sDef = sDef & " 		,A.BASIC "
		sDef = sDef & " 		,A.HANDI_CODE "
		sDef = sDef & " 		,A.WOMAN "
		sDef = sDef & "			,A.FOREIGNER "
		sDef = sDef & " 		,A.BABY"
		sDef = sDef & " 		,A.INSURANCE_YN"
		sDef = sDef & " 		,A.CREDIT_YN"
		sDef = sDef & " 		,A.MEDI_YN"	
		sDef = sDef & " 		,A.NOSCH_CHILD_YN"	
		sDef = sDef & " 		,A.CHILDBIRTH_YN"
		sDef = sDef & " 		,A.OLD_PENSION_YN"
		sDef = sDef & " FROM	TB6004 A	"
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
		sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
		sDef = sDef & "		AND (A.RELATION <> 'A000' OR A.RELATION IS NULL)"
		sDef = sDef & "	ORDER BY "
		sDef = sDef & "			A.RELATION "
		'Response.write sDef

		call BoraDetailSheetGen	(sDef, BoraInit, -1, 2)    

%>
</div>
</td></tr>
	<tr>
		<td align="right">
			<div CLASS="BUTTON_DIV">
			<table class="BORABUTTONTABLE">
				<TR>
					<% If AP_RECV_DATE < Left(Now(),10) AND UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" Then %>
					<TD align="right">
						<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
						<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
					</TD>
					<% Else %>
					<TD align="right">
						<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
						<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
						<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
						<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
						<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
					</TD>
					<% End If %>
				</TR>
			</TABLE>
			</div>
		</td>
	</tr>
	<tr>
		<td align="center">
		
	<%
	
	Rs.Close		
		
		SDEF = ""	
		SDEF = SDEF & " EXEC P_FD06010_A002 					"
		SDEF = SDEF & " 		 @COM_CODE = '"& COM_CODE &"'	"
		SDEF = SDEF & " 		,@BASE_YEAR = '"& BASE_YEAR &"'	"
		SDEF = SDEF & " 		,@EMP_NO = '"& EMP_NO &"'		"		
	
	
		Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly	
	
	%>
	<BODY BGCOLOR="#FFFFFF" onLoad="initializeScreen();">
	<DIV STYLE=DISPLAY:NONE>
	<%=BoraGetTag(Rs,"BORA_CONFIRM",3)%>
	<%=BoraGetTag(Rs,"BORA_MODE",3)%>
	<%=BoraGetTag(Rs,"BORA_SER",3)%>
	
	<%=BoraGetTag(Rs,"BASE_YEAR",3)%>
	<%=BoraGetTag(Rs,"EMP_NO",3)%>
	<%=BoraGetTag(Rs,"K_NAME",3)%>
	
	<%=BoraGetTag(Rs,"WORKER_BASIC_DEDU",3)%>
	
	<%=BoraGetTag(Rs,"DUMMY_FIELD",3)%>
	<%=BoraGetTag(Rs,"ADDDOCU_BASIC_DEDU",3)%>
	</div>
	<br>
	<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:800" border="1" bordercolor="#C3C3C3">
		<TR>
			<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">대구분</TD>
			<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">중구분</TD>
			<TD STYLE="WIDTH:8%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">변경전금액</TD>
			<TD STYLE="WIDTH:8%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">변경후금액</TD>
			<TD STYLE="WIDTH:32%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">정정사유</TD>						
			<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">1차입력자</TD>
			<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">2차입력자</TD>
		</TR>	
		<TR>
			<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER" rowspan="6">
			인적공제</TD>
			<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">
			기본인원</TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"I_BASIC_CNT",3)%></TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"P_BASIC_CNT",3)%></TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:32%" rowspan="6"><%=BoraGetTag(Rs,"NOTE_BASIC_DEDU",3)%></TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%" rowspan="6"><%=BoraGetTag(Rs,"WORKER",3)%></TD>		
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%" rowspan="6"><%=BoraGetTag(Rs,"WORKERNAME_BASIC_DEDU",3)%></TD>
		</TR>
		<TR>
			<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">장애인</TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"I_HANDI_CNT",3)%></TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"P_HANDI_CNT",3)%></TD>
		</TR>
		<TR>
			<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">경로우대</TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"I_OLD_CNT",3)%></TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"P_OLD_CNT",3)%></TD>
		</TR>
		<TR>
			<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">부녀자</TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"I_WOMAN_YN",3)%></TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"P_WOMAN_YN",3)%></TD>
		</TR>
		<TR>
			<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">한부모</TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"I_HANBUMO_YN",3)%></TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"P_HANBUMO_YN",3)%></TD>
		</TR>
		<TR>
			<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">자녀양육비</TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"I_BABY_CNT",3)%></TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"P_BABY_CNT",3)%></TD>
		</TR>
		<TR>
			<TD STYLE="WIDTH:11%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">출산입양자</TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"I_CHILDBIRTH_CNT",3)%></TD>
			<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%=BoraGetTag(Rs,"P_CHILDBIRTH_CNT",3)%></TD>
		</TR>
	</TABLE>
	</DIV>
	<%
		Call BoraScreenInfo(3,1)
	%>
		</td>
	</tr>
</table>

<div CLASS="BUTTON_DIV" align='center'>
<table STYLE="WIDTH:100%">
	<TR>
		<% If AP_RECV_DATE < Left(Now(),10) AND UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" Then %>
		<TD align="right">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		<% Else %>
		<TD align="right">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick="javascript:SendData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick="javascript:BatchProcess('Delete');">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		<% End If %>
	</TR>
</TABLE>
</div>
	
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
