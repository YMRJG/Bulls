<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<html>
<head>
<title>특별공제대상자등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript" src="/Boraj/juminCheck.js"></script>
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
		
		// 직계존속 나이체크에 관계추가 외조부, 외조모 ,배우자외조부, 배우자외조모
		// No.5873 연말정산 인적공제 대상자 코드 추가 2009-01-16 권철규 / 안철민
		if (Relation1 == "A001" || Relation1 == "A005" || Relation1 == "A009" || Relation1 == "A013" || Relation1 == "A017" || Relation1 == "A053" || Relation1 == "A057" || Relation1 == "A061" || Relation1 == "A065" || Relation1 == "A069" || Relation1 == "A073" || Relation1 == "A077" || Relation1 == "A081" || Relation1 == "A054" || Relation1 == "A058" || Relation1 == "A062" || Relation1 == "A066"){
//		if (Relation1 == "A001" || Relation1 == "A005" || Relation1 == "A009" || Relation1 == "A013" || Relation1 == "A017" || Relation1 == "A053" || Relation1 == "A057" || Relation1 == "A061" || Relation1 == "A065" || Relation1 == "A069" || Relation1 == "A073" || Relation1 == "A077" || Relation1 == "A081"){		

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
	//alert(JuminNo2);
	if ( JuminNo2 == "1" || JuminNo2 == "3" || JuminNo2 == "5" || JuminNo2 == "7" ) {
			return "Men";
	
	} else if ( JuminNo2 == "2" || JuminNo2 == "4" || JuminNo2 == "6" || JuminNo2 == "8" ) {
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
	
	var upcnt = 0;
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);

		var jno = getFieldValue("S2_JUMIN_NO",i);
		var relation = getFieldValue("S2_RELATION",i);			
		var basic = getFieldValue("S2_BASIC",i);						
		var baby = getFieldValue("S2_BABY",i);
		var Handi =	 getFieldValue("S2_HANDI",i);

		if(getFieldValue("S2_BORA_MODE",i) == "INS"||getFieldValue("S2_BORA_MODE",i) == "UPD"){
			upcnt = upcnt + 1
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

		// 직계비속 일경우 특별공제 설정은 20세 이상이여야 한다.(장애인제외)
		//if ( (relation == "A021" || relation == "A022" || relation == "A023" || relation == "A074" || relation == "A075")
		//	&& getAgeFromJuminNo(jno) < 20 && Handi == "N" ) {
		//	alert("자녀의 경우 특별공제 설정은 20세 이상이여야 합니다.\n\n등록하시려는 인원은 기본공제대상자에 등록하셔야 합니다!");		
		//	document.getElementById("S2_TROW" + i + "_RELATION").focus();		
		//	return false;
		//}
		
		// 형제자매의 경우 특별공제 설정은 남자일 경우 20세 이상 60세 이하 \n여자일 경우 20세 이상 55세 이하이여야 한다. (장애인제외)
		//if ( (relation == "A025" || relation == "A029" || relation == "A033" || relation == "A037" || relation == "A041" || relation == "A045" || relation == "A049")
		//	 && ((getSexFromJuminNo(jno) == "Men" && getAgeFromJuminNo(jno) < 20 && getAgeFromJuminNo(jno) > 60) || (getSexFromJuminNo(jno) == "Woman" && getAgeFromJuminNo(jno) < 20 && getAgeFromJuminNo(jno) > 55)) && Handi == "N" ) {
		//	alert("형제자매의 경우 특별공제 설정은 \n남자일 경우 20세 이하 60세 이상 \n여자일 경우 20세 이하 55세 이하 \n이여야 합니다.\n\n등록하시려는 인원은 기본공제대상자에 등록하셔야 합니다!");		
		//	document.getElementById("S2_TROW" + i + "_RELATION").focus();		
		//	return false;
		//}			
		
		// 직계존속일 경우 기본공제 설정은 남자는 만60세이하 여자는 만55세 이하이여야 한다.(장애인제외)
		//if ( (relation == "A009" || relation == "A010" || relation == "A017" || relation == "A018" || relation == "A057" || relation == "A065" || relation == "A073" || relation == "A081" || relation == "A005" || relation == "A006" || relation == "A013" || relation == "A014" || relation == "A053" || relation == "A061" || relation == "A069" || relation == "A077")
		//	 && ((getSexFromJuminNo(jno) == "Men" && getAgeFromJuminNo(jno) > 60) || (getSexFromJuminNo(jno) == "Woman" && getAgeFromJuminNo(jno) > 55)) && Handi == "N" ) {
		//	alert("직계존속일 경우 특별공제 설정은 \n남자일 경우 60세 이하 \n여자일 경우 55세 이하 \n이여야 합니다.\n\n등록하시려는 인원은 기본공제대상자에 등록하셔야 합니다!");		
		//	document.getElementById("S2_TROW" + i + "_RELATION").focus();		
		//	return false;
		//}	
		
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
		
		
		// 본인이 미혼일때 배우자와 관련된 관계코드를 등록할 수 없음		
		if( ( relation == "A001" || relation == "A013" || relation == "A014" || relation == "A017" || relation == "A018" || relation == "A041" || relation == "A045" || relation == "A049" || relation == "A061" || relation == "A065" || relation == "A077" || relation == "A081") && getValue("S1_MARRIAGE_YN") == "N" ){
			alert("결혼여부가 미혼이면 배우자와 관련된 관계코드를 등록하실 수 없습니다.");
			return false;
		}	
		
			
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
		if(relation != "A001" && getFieldValue("S2_BORA_MODE",i) == "INS") {
			var BoraData = new DataDictionary("G_FD11012_3");
			BoraData.sheet = "1";
			BoraData.controltype = "F";
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));			
			BoraData.addPara("JUMIN_NO",getFieldValue("S2_JUMIN_NO",i));			
			var DataValue = SelectData(BoraData);
			
			var ResultCnt = SelectValue(DataValue,"CNT");
			
			if ( ResultCnt > 0 ) {
				alert("공제대상자는 기본공제대상자 또는 특별공제대상자 한쪽에만 등록 가능합니다\n\n※ 기본공제대상자에 등록된 대상자 : "+getFieldValue("S2_K_NAME",i));
				return false;
			}				
		}		
		
			
		// 연말정산 수정분 
		// 2008-10-27 관계가 형제자매일 경우 신용카드를 등록할 수 없다. 
		if ((relation == "A025" || relation == "A029" || relation == "A033" || relation == "A037" || relation == "A041" || relation == "A045" || relation == "A049") && (getFieldValue("S2_CREDIT_YN",i) == "Y")) {
			alert("형제자매의 경우 신용카드를 입력할 수 없습니다.")		
			document.getElementById("S2_TROW" + i + "_CREDIT_YN").focus();					
			return false;					
		}
		
		
		// 연말정산 수정분 
		// 2008-10-27 관계가 형제자매일 경우 의료비, 교육비중 하나는 필수입력.
		if (relation == "A025" || relation == "A029" || relation == "A033" || relation == "A037" || relation == "A041" || relation == "A045" || relation == "A049") {		
		
				if(getFieldValue("S2_MEDI_YN",i) == "N" && getFieldValue("S2_EDU_YN",i) == "N" && conf=="Y"){
					alert("의료비, 교육비 중 하나는 필수로 입력하셔야 합니다.")
					return false;
				}		
				
		// 2008-10-27 관계가 형제자매가 아닐경우 의료비, 신용카드, 교육비중 하나는 필수입력.
		} else { 				
		
				if(getFieldValue("S2_MEDI_YN",i) == "N" && getFieldValue("S2_EDU_YN",i) == "N" && getFieldValue("S2_CREDIT_YN",i) == "N" && conf=="Y"){
					alert("의료비, 교육비, 신용카드 중 하나는 필수로 입력하셔야 합니다.")
					return false;
				}		
		}	
			
	}	
	
	if (upcnt == 0){
		return false;
	}
	return true;
	
}
function afterDeleteData(){
	//UpdateMaster();  //트리거에 의한 업데이트 처리로 UPDATEMASTER 주석처리 2006-11-02 송철수
	meUnload();
	SearchData();
	return true;
}
function afterSendData(){
	//UpdateMaster();  //트리거에 의한 업데이트 처리로 UPDATEMASTER 주석처리 2006-11-02 송철수
	meUnload();
	SearchData();
	return true;
}

function UpdateMaster(){
	var BoraData = new DataDictionary("G_FD11012_1");
	BoraData.sheet = "1";
	BoraData.controltype = "E";

	BoraData.addPara("HANDI",getValue("S1_HANDI"));		
	BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
	BoraData.addPara("WOMAN",getValue("S1_WOMAN"));
	BoraData.addPara("WORKER","<%=BORAEMPNO%>");	

	var DataValue = SelectData(BoraData);
	
	setValue("S1_BORA_CONFIRM","");
	setValue("S1_BORA_MODE","");	
}       
/*//주민번호 체크
function Jumin_Check(Jumin_No){
	var juminCheckYn = false;

	if (juminCheckYn != true){
		while(Jumin_No.indexOf("-")!= -1){
			Jumin_No= Jumin_No.replace("-","");	
		}
		if( Jumin_No.length != 13 ){
			return false;
		}
		
		// 주민번호 앞부분이 년월일에 맞는 포맷인지 체크
		var JuminNo1 = '19'+Jumin_No.substring(0,6);
		var MyRegExp = ValueController.validateDate(JuminNo1);
	
	//	if (MyRegExp == false){
	//		return false;
	//	}
			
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
*/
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

		opener.form.action=ActionUrl;
		opener.form.submit();
}

// 수정사항 - 화면에 처음들어올때 포커스는 첫행의 체크박스로 고정 
// 200-10-27 권철규 / 안철민  
function afterinitializeScreen(){

	document.getElementById("S2_TROW1_BORA_CONFIRM").focus();						

}
</script>

<%	
	DIM COM_CODE	,BASE_YEAR	,EMP_NO		,Display_OffType		,PRINT_YN
	
	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF
	EMP_NO =BoraGetValue(BoraInit, "EMP_NO") 
	If Emp_No = "" Then
		Emp_No = Request("EMP_NO") 
	End If	
		
	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR") 	
	IF BASE_YEAR = "" THEN
		BASE_YEAR = REQUEST("BASE_YEAR")
	END IF

	IF BASE_YEAR = "" THEN
		BASE_YEAR = "2009"
	END IF	
	
	sDef = ""
	sDef = sDef & " SELECT 	 CASE WHEN REPLACE(ISNULL(B.SUBMIT_TERM,''),' ' ,'') = '' THEN 'Y'"
	sDef = sDef & "				  Else  (CASE WHEN B.SUBMIT_TERM < CONVERT(VARCHAR(10),GETDATE(),120) THEN 'Y' ELSE 'N' END) END  AS DISPLAY_OFFTYPE "
	sDef = sDef & "			,A.PRINT_YN "
	sDef = sDef & " FROM 	TB6006 A "
	sDef = sDef & " 		INNER JOIN COMMON.DBO.TB7001 B "
	sDef = sDef & " 	ON	A.COM_CODE = B.COM_CODE "
	sDef = sDef & " WHERE 	1=1 "
	sDef = sDef & "		AND	A.COM_CODE = '" & Com_Code & "'"
	sDef = sDef & "		AND	A.EMP_NO = '"& Emp_No &"'"
	sDef = sDef & "		AND	A.BASE_YEAR = '"& Base_Year &"'"
	
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
		DISPLAY_OFFTYPE = Rs("DISPLAY_OFFTYPE")
		PRINT_YN = Rs("PRINT_YN")
	Else
		DISPLAY_OFFTYPE = "Y"
		PRINT_YN = "N"
	End If
	
	Rs.Close
	
	'2008-12-18 권철규 
	'대상자관리 사용여부에 따라 개인별 서류제출기한  예외처리 사용여부를 결정한다.
	'대상자관리 사용여부는 인클루드 파일에 선언하여 사용한다.
    If Target_Use_Yn = "Y" Then 
		
		'================================================================================
		'서류제출기한 예외처리여부 가져오기
		'변경전 : 서류제출기한 예외처리 별도 TABLE에서 가져옴
		'변경후 : 연말정산 대상자 관리 테이블에 입력마감일자 가 비어있으면 환경설정의값인정
		         '입력마감일자가 존재하면 오늘날짜와 비교하여 제출기간이 지났는지 확인한다.
		'2008-10-17 2008 연말정산 2차 수정분 권철규 / 안철민, 정원식 
		'================================================================================
		sDef = ""
		sDef = sDef & " SELECT 	 CASE WHEN REPLACE(IsNull(Input_Limit_Date,''),' ' ,'') = '' THEN '"& DISPLAY_OFFTYPE &"' "
		sDef = sDef & "				  Else  (CASE WHEN IsNull(Input_Limit_Date,'') < CONVERT(VARCHAR(10),GETDATE(),120) THEN 'Y' ELSE 'N' END) END  AS DISPLAY_OFFTYPE "
		sDef = sDef & " FROM 	TB6033 													"
		sDef = sDef & " WHERE 	1=1														"
		sDef = sDef & "	AND		COM_CODE = '" & Com_Code & "' 							"
		sDef = sDef & "	AND 	BASE_YEAR = '" & Base_Year & "' 						"
		sDef = sDef & "	AND 	EMP_NO = '" & Emp_No & "'								"
		
		Set Rs = Dbcon.Execute (sDef)
		
		If Not (Rs.EOF and Rs.BOF) Then
			DISPLAY_OFFTYPE = Rs("DISPLAY_OFFTYPE")
		End If 
		
		Rs.Close 	
	
	End If 	


	IF LEN(BASE_YEAR) = "7" THEN
	
		DISPLAY_OFFTYPE = "N"
	
	END IF 


	PRINT_YN = "N"
	
	'================================================================================	

	sDef = ""                              
	sDef = sDef & " SELECT	 ''										AS BORA_CONFIRM"
	sDef = sDef & "			,''										AS BORA_MODE"
	sDef = sDef & "			,1										AS BORA_SER"
	sDef = sDef & "			,A.COM_CODE								AS COM_CODE"
	sDef = sDef & "			,A.EMP_NO								AS EMP_NO "
	sDef = sDef & "			,'"& BASE_YEAR &"'						AS BASE_YEAR"
	sDef = sDef & "			,'본인'									AS SELF_RELATION "
	sDef = sDef & "			,A.K_NAME								AS SELF_K_NAME"
	sDef = sDef & "			,A.JUMIN_NO1 + '-' + A.JUMIN_NO2		AS SELF_JUMIN_NO"
	sDef = sDef & "			,ISNULL(A.HANDI,'N')					AS HANDI"
	sDef = sDef & "			,ISNULL(B.WOMAN,'N')					AS WOMAN"	
	sDef = sDef & "			,ISNULL(A.ADDRESS,'')					AS ADDRESS"
	sDef = sDef & "			,ISNULL(C.MARRIAGE_YN,'N')				AS MARRIAGE_YN"		
	sDef = sDef & "	FROM 	TB1001 A"
	sDef = sDef & "			LEFT OUTER JOIN TB2001 B ON	A.COM_CODE = B.COM_CODE AND	A.EMP_NO = B.EMP_NO "
	sDef = sDef & "			LEFT OUTER JOIN TB6006 C ON A.COM_CODE = C.COM_CODE AND A.EMP_NO = C.EMP_NO AND C.BASE_YEAR = '"& BASE_YEAR & "'"	
	sDef = sDef & "	WHERE	1 =1 "
	sDef = sDef & "		AND A.COM_CODE ='"& Com_Code &"'"
	sDef = sDef & "		AND A.EMP_NO ='"& Emp_No &"'"
	
	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

%>
<body oncontextmenu='return false' ondragstart='return false' BGCOLOR="#FFFFFF" onload="initializeScreen();">
<table align="center"><tr><td align="right">
	<div CLASS="BUTTON_DIV">
<%	
	If Display_OffType = "N" AND PRINT_YN = "N" Then 
%>
	<table class="BORABUTTONTABLE">
		<TR>
			<TD align="right">
			
				<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
			</TD>
		</TR>
		<TR>
			<TD align="left">
				<font color="blue">※저장, 삭제 시에는 항목의 맨 앞에 "V" 체크 표기 되어야만 합니다.</font><br>
				<font color="#FF0000">※기본공제를 받지 않고 특별공제(의료비, 교육비, 신용카드공제)만 받는 부양가족은 특별공제 대상자에 등록해 주십시오.<br>
				※인적공제와 특별공제(의료비, 교육비, 신용카드)를 분리해서 소득공제 신청하실 수 없습니다.<br>
				※등록된 부양가족을 삭제하시면 관련된 세부명세서(의료비,교육비...)의 해당하는 데이타도 같이 삭제됩니다.
				</font>
			</td>
		</TR>				
	</TABLE>
<%	Else 
		If Display_OffType = "Y" Then %>


		<table class="BORABUTTONTABLE">
			<TR>
				<TD align="right" width="100%">
					<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >			</td>
				</td>
			</TR>
			<TR>
				<TD align="left">
					<font color="blue">※서류제출기한이 마감되었습니다.</font>
				</td>
			</TR>				
	</TABLE>
<%		ElseIf Print_YN = "Y" Then %>
		<table class="BORABUTTONTABLE">
			<TR>
				<TD align="right" width="100%">
					<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >			</td>
				</td>
			</TR>
			<tr>
				<TD align="left">
					<font color="blue">※이미 소득공제 신고서를 출력하셨습니다.</font>
				</td>
			</TR>				
	</TABLE>
<%		End if 
	End If   %>
	</div>
</td></tr><tr><td>
<div align="center" ID="S1">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"EMP_NO",1)%>
<%=BoraGetTag(Rs,"HANDI",1)%>
<%=BoraGetTag(Rs,"WOMAN",1)%>
<%=BoraGetTag(Rs,"MARRIAGE_YN",1)%>
<TABLE CLASS="BORAWRITETABLE">
	<TR>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("SELF_RELATION",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"SELF_RELATION",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("SELF_K_NAME",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"SELF_K_NAME",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("SELF_JUMIN_NO",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"SELF_JUMIN_NO",1)%></TD>
	</TR>
	<TR>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("ADDRESS",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%;TEXT-ALIGN:LEFT;" colspan="9"><%=BoraGetTag(Rs,"ADDRESS",1)%></TD>
	</TR>	
</TABLE>
</div>
<br>
<div align="center" ID="S2">
<%	

		If Display_OffType = "N" AND PRINT_YN = "N" Then 
		
			sDef = ""
			sDef = sDef & " SELECT	 A.COM_CODE "
			sDef = sDef & " 		,A.BASE_YEAR "
			sDef = sDef & " 		,A.NUM "
			sDef = sDef & " 		,A.EMP_NO "
			sDef = sDef & " 		,A.RELATION "
			sDef = sDef & " 		,COMMON.DBO.F_FINDCODE('AAAA','06',A.RELATION) AS RELATION_NAME "
			sDef = sDef & " 		,A.K_NAME "
			sDef = sDef & " 		,A.JUMIN_NO "
			sDef = sDef & " 		,A.ADDRESS "
			sDef = sDef & " 		,A.BASIC "
			sDef = sDef & " 		,A.HANDI "
			sDef = sDef & " 		,A.WOMAN "
			sDef = sDef & "			,A.FOREIGNER "
			sDef = sDef & " 		,A.BABY"
			sDef = sDef & " 		,A.INSURANCE_YN"
			sDef = sDef & " 		,A.MEDI_YN"			
			sDef = sDef & " 		,A.EDU_YN"			
			sDef = sDef & " 		,A.CREDIT_YN"
			sDef = sDef & " FROM	TB6008 A	"
			sDef = sDef & " WHERE	1=1			"
			sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
			sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
			sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'"
			sDef = sDef & "		AND (A.RELATION <> 'A000' OR A.RELATION IS NULL)"			
			sDef = sDef & "		AND Isnull(A.WITH_GUBUN,'N') = 'N'	"				
			sDef = sDef & "	ORDER BY "
			sDef = sDef & "			A.RELATION "
		
			call BoraDetailSheetGen	(sDef, BoraInit, -1, 2)    

	
		Else 
			sDef = ""
			sDef = sDef & " SELECT	 A.COM_CODE "
			sDef = sDef & " 		,A.BASE_YEAR "
			sDef = sDef & " 		,A.NUM "
			sDef = sDef & " 		,A.EMP_NO "
			sDef = sDef & " 		,COMMON.DBO.F_FINDCODE('AAAA','06',A.RELATION) AS RELATION "
			sDef = sDef & " 		,COMMON.DBO.F_FINDCODE('AAAA','06',A.RELATION) AS RELATION_NAME "
			sDef = sDef & " 		,A.K_NAME "
			sDef = sDef & " 		,A.JUMIN_NO "
			sDef = sDef & " 		,A.ADDRESS "
			sDef = sDef & " 		,CASE WHEN ISNULL(A.BASIC,'N') = 'Y' THEN '○' ELSE '' END AS BASIC"
			sDef = sDef & " 		,CASE WHEN ISNULL(A.HANDI,'N') = 'Y' THEN '○' ELSE '' END AS HANDI "
			sDef = sDef & " 		,A.WOMAN "
			sDef = sDef & "			,CASE WHEN ISNULL(A.FOREIGNER,'N') = 'Y' THEN '○' ELSE '' END AS FOREIGNER "
			sDef = sDef & " 		,CASE WHEN ISNULL(A.BABY,'N') = 'Y' THEN '○' ELSE '' END AS BABY "
			sDef = sDef & " 		,A.INSURANCE_YN"
			sDef = sDef & " 		,CASE WHEN ISNULL(A.MEDI_YN,'N') = 'Y' THEN '○' ELSE '' END AS MEDI_YN"			
			sDef = sDef & " 		,CASE WHEN ISNULL(A.EDU_YN,'N') = 'Y' THEN '○' ELSE '' END AS EDU_YN"						
			sDef = sDef & " 		,CASE WHEN ISNULL(A.CREDIT_YN,'N') = 'Y' THEN '○' ELSE '' END AS CREDIT_YN"
			sDef = sDef & " FROM	TB6008 A	"
			sDef = sDef & " WHERE	1=1			"
			sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
			sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
			sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'"
			sDef = sDef & "		AND (A.RELATION <> 'A000' OR A.RELATION IS NULL)"
			sDef = sDef & "		AND Isnull(A.WITH_GUBUN,'N') = 'N'	"					
			sDef = sDef & "	ORDER BY "
			sDef = sDef & "			A.RELATION "

			call BoraLISTSheet(sDef, BoraInit, -1, 2)
		
		End if 
		

%>
</div>
</td></tr>
<%	If Display_OffType = "N" AND PRINT_YN = "N" Then %>
<tr>
	<td>
		<br>
		<table class="BORABUTTONTABLE">
			<TR>
				<TD align="right">
				
					<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
					<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
					<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
					<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
					<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
				</TD>
			</TR>			
		</TABLE>
	</td>
</tr>
<% End If %>	

</table>	
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
