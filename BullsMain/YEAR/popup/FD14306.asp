<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="YearAcc_Base_Year.asp"-->
<!--
	2014연말정산 4차수정사항 신용카드 수정 - 김용일 20150102
	 --근로자 본인 전년도 사용분 추가 및 문구수정 공제구분 추가
-->
<%
	DIM COM_CODE	,BASE_YEAR	,EMP_NO		,SEARCH_GUBUN
	DIM AP_RECV_DATE

	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF

	EMP_NO =BoraGetValue(BoraInit, "EMP_NO") 	

	If Emp_No = "" Then 
		EMP_NO =REQUEST("EMP_NO") 	
	End If 

	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR") 	

	IF BASE_YEAR = "" THEN
		BASE_YEAR = REQUEST("BASE_YEAR")
	END If
	
	IF BASE_YEAR = "" THEN
		BASE_YEAR = YearAcc_Base_Year.asp

	END IF	

	SEARCH_GUBUN =BoraGetValue(BoraInit, "SEARCH_GUBUN") 
	
	IF SEARCH_GUBUN = "" THEN
		SEARCH_GUBUN = REQUEST("SEARCH_GUBUN")
	END If
	
	IF SEARCH_GUBUN = "" THEN
		SEARCH_GUBUN = "A001"
	END IF

Dim indi_A010_2013,indi_A020_2013,indi_A030_2013

	sDef = ""
	sDef = sDef & " SELECT top 1 * FROM	TB6806_2013 A"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A010') = 'A010'"

	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
	indi_A010_2013="Y"
	Else
	indi_A010_2013="N"
	End If
	RS.CLOSE

	sDef = ""
	sDef = sDef & " SELECT top 1 * FROM	TB6806_2013 A"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A020') = 'A020'"
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
	indi_A020_2013="Y"
	Else
	indi_A020_2013="N"
	End If
	RS.CLOSE

	sDef = ""
	sDef = sDef & " SELECT top 1 * FROM	TB6806_2013 A"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A030') = 'A030'"
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
	indi_A030_2013="Y"
	Else
	indi_A030_2013="N"
	End If
	RS.CLOSE

Dim indi_A010,indi_A020,indi_A030

	sDef = ""
	sDef = sDef & " SELECT top 1 * FROM	TB6806 A"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A010') = 'A010'"

	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
	indi_A010="Y"
	Else
	indi_A010="N"
	End If
	RS.CLOSE

	sDef = ""
	sDef = sDef & " SELECT top 1 * FROM	TB6806 A"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A020') = 'A020'"
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
	indi_A020="Y"
	Else
	indi_A020="N"
	End If
	RS.CLOSE

	sDef = ""
	sDef = sDef & " SELECT top 1 * FROM	TB6806 A"
	sDef = sDef & " WHERE	1=1"
	sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"'"
	sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	"
	sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"'"
	sDef = sDef & "	AND 	ISNULL(A.pre_DATA_GUBUN,'A030') = 'A030'"
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
	indi_A030="Y"
	Else
	indi_A030="N"
	End If
	RS.CLOSE

	'Response.write "**" & indi_A010 & "**" & indi_A020 & "**" & indi_A030
%>
<html>
<head>
<title>신용카드등등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript">
/******* 자료사전 *******/
function dataViewerSet(fieldName){
		/**** 사원번호자료사전 *****/
		if(fieldName == "S2_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6004_7");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
		
//			BoraData.addCondition(new Condition("B.REF_KEY1", OPERATION_NOT_EQUALS,"'5'"));
//			*ASP연말정산 대행과 통일을 위해 가족관계 REF_KEY1[5]번 [형,제,자(누이),매,배우자형,배우자제,배우자매] 제외를 RELATION 코드로 대체
//		BoraData.addQuery("A.RELATION NOT IN ('A025','A029','A033','A037','A041','A045','A049')");
//		2012-01-11 정원식/류진희 신용카드 대상자는 별도의 인적공제 자료사전을 사용한다. 	D_TB6004_7		
//								본인을 제외한 기본공제 대상이 되는 부양가족의 경우 기본공제 여부가 체크된 인원만 리스트업한다.

			/*
			2009-12-07 권철규 
			특별공제 관련 로직수정 	 			
			BoraData.addQuery("(Isnull(A.WITH_GUBUN,'N') NOT IN ('N') OR CREDIT_YN = 'Y' )");
			*/
			
			BoraData.addQuery("RELATION NOT IN ('A101','A102') AND (RELATION IN ('A000') OR ( RELATION = 'A001' AND BASIC = 'Y' ) OR ( RELATION <> 'A001' AND AGE BETWEEN 21 AND 59 ) OR ( RELATION <> 'A001' AND AGE <= 20 AND BASIC = 'Y' ) OR ( RELATION <> 'A001' AND AGE >= 60 AND BASIC = 'Y' ))");
			//D_TB6004_7 안에 이미 있지만 형제자매가 제거되지않아서 아래코드추가함. 20140120 iamjh
			BoraData.addQuery("A.RELATION NOT IN ('A025','A029','A033','A037')")						
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME", "K_NAME");
			BoraData.addMapping("S2_RELATION", "RELATION");
			/*
			BoraData.addMapping("S2_RELATION", "RELATION");
			BoraData.addMapping("S2_RELATION_NAME", "RELATION_NAME");
			BoraData.addMapping("S2_HANDI", "HANDI");
			*/
			BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");
			
//			BoraData.addCurrentField("A.JUMIN_NO");
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(A.JUMIN_NO,''),'A010')");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("430");
			BoraData.addSheetHeight("500");
			return BoraData;
		}
		if(fieldName == "S4_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6004_7");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			
			//BoraData.addQuery(" (RELATION IN ('A000')");

			BoraData.addQuery("A.RELATION IN ('A000')")						
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S4_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S4_K_NAME", "K_NAME");
			BoraData.addMapping("S4_RELATION", "RELATION");
			BoraData.addMapping("S4_TAX_DEDU_NUM", "NUM");
			
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(A.JUMIN_NO,''),'A010')");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("430");
			BoraData.addSheetHeight("500");
			return BoraData;
		}
		if(fieldName == "S5_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6004_7");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			
			//BoraData.addQuery(" (RELATION IN ('A000')");

			BoraData.addQuery("A.RELATION IN ('A000')")						
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S5_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S5_K_NAME", "K_NAME");
			BoraData.addMapping("S5_RELATION", "RELATION");
			BoraData.addMapping("S5_TAX_DEDU_NUM", "NUM");
			
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(A.JUMIN_NO,''),'A010')");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("430");
			BoraData.addSheetHeight("500");
			return BoraData;
		}
		if(fieldName == "S6_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6004_7");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			
			//BoraData.addQuery(" (RELATION IN ('A000')");

			BoraData.addQuery("A.RELATION IN ('A000')")						
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S6_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S6_K_NAME", "K_NAME");
			BoraData.addMapping("S6_RELATION", "RELATION");
			BoraData.addMapping("S6_TAX_DEDU_NUM", "NUM");
			
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(A.JUMIN_NO,''),'A010')");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("430");
			BoraData.addSheetHeight("500");
			return BoraData;
		}
		if(fieldName == "S7_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6004_7");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			
			//BoraData.addQuery(" (RELATION IN ('A000')");

			BoraData.addQuery("A.RELATION IN ('A000')")						
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S7_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S7_K_NAME", "K_NAME");
			BoraData.addMapping("S7_RELATION", "RELATION");
			BoraData.addMapping("S7_TAX_DEDU_NUM", "NUM");
			
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(A.JUMIN_NO,''),'A010')");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("430");
			BoraData.addSheetHeight("500");
			return BoraData;
		}
		if(fieldName == "S8_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6004_7");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			
			//BoraData.addQuery(" (RELATION IN ('A000')");

			BoraData.addQuery("A.RELATION IN ('A000')")						
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S8_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S8_K_NAME", "K_NAME");
			BoraData.addMapping("S8_RELATION", "RELATION");
			BoraData.addMapping("S8_TAX_DEDU_NUM", "NUM");
			
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(A.JUMIN_NO,''),'A010')");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("430");
			BoraData.addSheetHeight("500");
			return BoraData;
		}
		if(fieldName == "S9_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6004_7");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			
			//BoraData.addQuery(" (RELATION IN ('A000')");

			BoraData.addQuery("A.RELATION IN ('A000')")						
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S9_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S9_K_NAME", "K_NAME");
			BoraData.addMapping("S9_RELATION", "RELATION");
			BoraData.addMapping("S9_TAX_DEDU_NUM", "NUM");
			
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(A.JUMIN_NO,''),'A010')");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("430");
			BoraData.addSheetHeight("500");
			return BoraData;
		}
}

function beforeSearchData(){
/*
	if (getValue("S1_FAC_CODE") ==""){
		alert("사업장은 필수입력사항입니다.");
		document.getElementById("S1_FAC_CODE").focus();
		return;
	}

	if(getValue("S1_WORK_YYMM") == ""){
		alert("근무년월은 필수입력사항입니다.");
		document.getElementById("S1_WORK_YYMM").focus();
		return;
	} 
	
	if(getValue("S1_EMP_NO") == ""){
		alert("사원코드는 필수입력사항입니다.");
		document.getElementById("S1_EMP_NO").focus();
		return;
	} 	
*/
	return true;
}

function CHECK_REGI(el) {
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

function AUTOHYPEN(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;

	if (escape(key) != "%08") {
		if (el.value.length == 6) {
			el.value = el.value + "-";
		}
	}
	return;
}

function beforeSendData(){	
//=====================================================================================20151225
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	var sumamt = 0;
	var spectamt = 0;

	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		var DataGubun = delComma(getFieldValue("S2_NTS_DATA_GUBUN",i));		
		var DataGubun1 = delComma(getFieldValue("S2_NTS_DATA_GUBUN1",i));						
		var Relation = getFieldValue("S2_RELATION",i);

		var DATA_GUBUN = getFieldValue("S2_DATA_GUBUN",i);

		var CardAmt1 = delComma(getFieldValue("S2_CREDIT_CARD1",i));
		var CardAmt2 = delComma(getFieldValue("S2_CREDIT_CARD2",i));
		var CardAmt3 = delComma(getFieldValue("S2_CREDIT_CARD3",i));
		var CardAmt5 = delComma(getFieldValue("S2_CREDIT_CARD5",i));				
		var CardAmt10 = delComma(getFieldValue("S2_CREDIT_CARD10",i));				
		var CardAmt18 = delComma(getFieldValue("S2_CREDIT_CARD18",i));				
		var Credit_Card1_Exc_1 = delComma(getFieldValue("S2_CREDIT_CARD1_EXC_1",i));
		var Credit_Card1_Exc_2 = delComma(getFieldValue("S2_CREDIT_CARD1_EXC_2",i));
		var Credit_Card2_Exc_1 = delComma(getFieldValue("S2_CREDIT_CARD2_EXC_1",i));
		var Credit_Card2_Exc_2 = delComma(getFieldValue("S2_CREDIT_CARD2_EXC_2",i));
		var Credit_Card3_Exc_1 = delComma(getFieldValue("S2_CREDIT_CARD3_EXC_1",i));
		var Credit_Card3_Exc_2 = delComma(getFieldValue("S2_CREDIT_CARD3_EXC_2",i));
		var Credit_Card5_Exc_1 = delComma(getFieldValue("S2_CREDIT_CARD5_EXC_1",i));
		var Credit_Card5_Exc_2 = delComma(getFieldValue("S2_CREDIT_CARD5_EXC_2",i));
		var Credit_Card10_Exc_1 = delComma(getFieldValue("S2_CREDIT_CARD10_EXC_1",i));
		var Credit_Card10_Exc_2 = delComma(getFieldValue("S2_CREDIT_CARD10_EXC_2",i));
		var Credit_Card18_Exc_1 = delComma(getFieldValue("S2_CREDIT_CARD18_EXC_1",i));
		var Credit_Card18_Exc_2 = delComma(getFieldValue("S2_CREDIT_CARD18_EXC_2",i));

		if (CardAmt1 == "") CardAmt1 = 0 ;	
		if (CardAmt2 == "") CardAmt2 = 0 ;
		if (CardAmt3 == "") CardAmt3 = 0 ;	
		if (CardAmt5 == "") CardAmt5 = 0 ;	
		if (CardAmt10 == "") CardAmt10 = 0 ;	
		if (CardAmt18 == "") CardAmt18 = 0 ;	
		if (Credit_Card1_Exc_1 == "") Credit_Card1_Exc_1 = 0 ;
		if (Credit_Card1_Exc_2 == "") Credit_Card1_Exc_2 = 0 ;
		if (Credit_Card2_Exc_1 == "") Credit_Card2_Exc_1 = 0 ;
		if (Credit_Card2_Exc_2 == "") Credit_Card2_Exc_2 = 0 ;
		if (Credit_Card3_Exc_1 == "") Credit_Card3_Exc_1 = 0 ;
		if (Credit_Card3_Exc_2 == "") Credit_Card3_Exc_2 = 0 ;
		if (Credit_Card5_Exc_1 == "") Credit_Card5_Exc_1 = 0 ;
		if (Credit_Card5_Exc_2 == "") Credit_Card5_Exc_2 = 0 ;
		if (Credit_Card10_Exc_1 == "") Credit_Card10_Exc_1 = 0 ;
		if (Credit_Card10_Exc_2 == "") Credit_Card10_Exc_2 = 0 ;
		if (Credit_Card18_Exc_1 == "") Credit_Card18_Exc_1 = 0 ;
		if (Credit_Card18_Exc_2 == "") Credit_Card18_Exc_2 = 0 ;
		
//		if (CardAmt1 < 0){
//			alert("사용액은 마이너스를 입력하실 수 없습니다.");
//			document.getElementById("S2_CREDIT_CARD1").focus();
//			return;	
//		}
		
		if (Credit_Card1_Exc_1 < 0){
			alert("미근로기간 제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD1_EXC_1").focus();
			return;	
		}
		
		if (Credit_Card1_Exc_2 < 0){
			alert("기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD1_EXC_2").focus();
			return;	
		}
		
//		if (CardAmt5 < 0){
//			alert("전통시장 사용액은 마이너스를 입력하실 수 없습니다.");
//			document.getElementById("S2_CREDIT_CARD5").focus();
//			return;	
//		}
		
		if (Credit_Card5_Exc_1 < 0){
			alert("전통시장 미근로기간 제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD5_EXC_1").focus();
			return;	
		}
		
		if (Credit_Card5_Exc_2 < 0){
			alert("전통시장 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD5_EXC_2").focus();
			return;	
		}

//		if (CardAmt10 < 0){
//			alert("대중교통 사용액은 마이너스를 입력하실 수 없습니다.");
//			document.getElementById("S2_CREDIT_CARD5").focus();
//			return;	
//		}
		
		if (Credit_Card10_Exc_1 < 0){
			alert("대중교통 미근로기간 제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD10_EXC_1").focus();
			return;	
		}
		
		if (Credit_Card10_Exc_2 < 0){
			alert("대중교통 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD10_EXC_2").focus();
			return;	
		}

		if (Credit_Card18_Exc_1 < 0){
			alert("도서공연 미근로기간 제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD18_EXC_1").focus();
			return;	
		}
		
		if (Credit_Card18_Exc_2 < 0){
			alert("도서공연 기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_CREDIT_CARD18_EXC_2").focus();
			return;	
		}

		if(conf=="Y"){
			var jno = getFieldValue("S2_JUMIN_NO",i);

			//신용카드 금액 셋중 하나에는 금액이 존재해야 함.
			if( eval(CardAmt1) + eval(CardAmt5) + eval(CardAmt10) == 0 ) {
				alert("각 공제구분에 해당하는 사용액 또는 전통시장 사용액 또는 대중교통 사용액 중 최소 하나의 사용액을 입력하여야 합니다.");
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").focus();		
				return false;			
			}

			//신용카드
			if ( eval(CardAmt1) < ( eval(Credit_Card1_Exc_1) + eval(Credit_Card1_Exc_2) ) && eval(CardAmt1) > 0 ) {
				alert("신용카드 제외금액의 합이 신용카드 사용액을 초과하였습니다.");
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").focus();
				return false;
			}
			
			//신용카드/직불 에 금액이 있는데 국세청자료구분에 값이 없으면 에러메세지
			if ( eval(CardAmt1) > 0 && DataGubun == "") {
					alert("사용액의 국세청 자료구분을 선택하시기 바랍니다.");
					document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").focus();
					return false;
			}

			//직불카드
			if ( eval(CardAmt5) < ( eval(Credit_Card5_Exc_1) + eval(Credit_Card5_Exc_2) )&& eval(CardAmt5) > 0 )  {
				alert("전통시장 제외금액의 합이 전통시장 사용액을 초과하였습니다.");
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").focus();
				return false;
			}			
			
			//대중교통
			if ( eval(CardAmt10) < ( eval(Credit_Card10_Exc_1) + eval(Credit_Card10_Exc_2) ) && eval(CardAmt10) > 0 ) {
				alert("대중교통 제외금액의 합이 전통시장 사용액을 초과하였습니다.");
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_1").focus();
				return false;
			}			
			
			//대중교통
			if ( eval(CardAmt18) < ( eval(Credit_Card18_Exc_1) + eval(Credit_Card18_Exc_2) ) && eval(CardAmt18) > 0 ) {
				alert("대중교통 제외금액의 합이 전통시장 사용액을 초과하였습니다.");
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18_EXC_1").focus();
				return false;
			}			
			
			//신용카드/직불 에 금액이 있는데 국세청자료구분에 값이 없으면 에러메세지
			if ( eval(CardAmt5) > 0 && DataGubun == "") {
					alert("전통시장 사용액의 국세청 자료구분을 선택하시기 바랍니다.");
					document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").focus();
					return false;
			}
			
			//신용카드/직불 에 금액이 있는데 국세청자료구분에 값이 없으면 에러메세지
			if ( eval(CardAmt10) > 0 && DataGubun == "") {
					alert("대중교통 사용액의 국세청 자료구분을 선택하시기 바랍니다.");
					document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").focus();
					return false;
			}
			
			//의료기관 현금영수증 금액이 일반 현금영수증 금액보다 크면 에러메세지
//			if ( eval(CardAmt5) > eval(CardAmt2) ) {
//					alert("의료기관 현금영수증 사용액을 정확히 입력하여 주십시오.(일반사용액 금액초과)");
//					document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").focus();
//					return false;
//			}
		}
	}	

//	var s3_conf = getValue("S3_BORA_CONFIRM");
//
//	if (s3_conf == "Y"){
//		after_EditSendData();
//	}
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
	//OpenerSearch();	
	SearchData();
	return true;
}

function OpenerSearch(){
	var openerPage = opener.location;
	var openerPageStr = openerPage.toString();
	var openerPageDim = openerPageStr.split("/");
	var openerPageName = openerPageDim[openerPageDim.length-1].split("?");

	var ActionUrl = openerPageName[0].toUpperCase();	
	//var ActionUrl = ActionUrl.replace(".ASP","_PROC.ASP");	
	//ActionUrl = ActionUrl + "?Open_Ref=human"

	opener.form.action=ActionUrl;
	opener.form.submit();
}

function UpdateMaster(){
	var BoraData = new DataDictionary("G_FD11007_1");
	BoraData.sheet = "1";
	BoraData.controltype = "F";
	BoraData.addPara("PARA1",getValue("S1_BASE_YEAR"));
	BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
	var DataValue = SelectData(BoraData);
	
	var CardAmt1 = SelectValue(DataValue,"CREDIT_CARD1");
	var CardAmt2 = SelectValue(DataValue,"CREDIT_CARD2");
	var CardAmt3 = SelectValue(DataValue,"CREDIT_CARD3");
	var CardAmt5 = SelectValue(DataValue,"CREDIT_CARD5");
	var CardAmt10 = SelectValue(DataValue,"CREDIT_CARD10");
	var CardAmt18 = SelectValue(DataValue,"CREDIT_CARD18");

//	if(opener!=null){
//		//신용,직불,기명식 카드
//		if (opener.form.Credit_Card1 != null){
//			opener.form.Credit_Card1.value = addComma(CardAmt1);
//			if(CardAmt1==0 && CardAmt2==0 && CardAmt3==0 && CardAmt5==0){
//				opener.form.Credit_Card1.readOnly = false;
//				opener.form.Credit_Card1.style.borderStyle = "solid";
//			}else{
//				opener.form.Credit_Card1.readOnly = true;
//				opener.form.Credit_Card1.style.borderStyle = "none";
//			}
//		}
//		
//		if (opener.form.Credit_Card5 != null){
//			opener.form.Credit_Card5.value = addComma(CardAmt5);
//			if(CardAmt1==0 && CardAmt2==0 && CardAmt3==0 && CardAmt5==0){
//				opener.form.Credit_Card5.readOnly = false;
//				opener.form.Credit_Card5.style.borderStyle = "solid";
//			}else{
//				opener.form.Credit_Card5.readOnly = true;
//				opener.form.Credit_Card5.style.borderStyle = "none";
//			}
//		}
		// 현금영수증		
//		if (opener.form.Credit_Card6 != null){
//			opener.form.Credit_Card6.value = addComma(CardAmt2);
//			if(CardAmt1==0 && CardAmt2==0 && CardAmt3==0){
//				opener.form.Credit_Card6.readOnly = false;
//				opener.form.Credit_Card6.style.borderStyle = "solid";
//			}else{
//				opener.form.Credit_Card6.readOnly = true;
//				opener.form.Credit_Card6.style.borderStyle = "none";
//			}			
//		}	
		// 학원비지로납부액
//		if (opener.form.Credit_Card5 != null){
//			opener.form.Credit_Card5.value = addComma(CardAmt3);
//			if(CardAmt1==0 && CardAmt2==0 && CardAmt3==0){
//				opener.form.Credit_Card5.readOnly = false;
//				opener.form.Credit_Card5.style.borderStyle = "solid";
//			}else{
//				opener.form.Credit_Card5.readOnly = true;
//				opener.form.Credit_Card5.style.borderStyle = "none";
//			}			
//		}		
//	}
}

function addComma(pay){ 
	var minus;
	var idx=0; 
	pay = pay.replace(",","");

	if(pay.indexOf("-")==0 ){
		if(pay.length==1){
			pay=0;
			minus="";
		}else{
			pay=pay.replace("-","");
			minus="-";
		}
	}else{
		minus=""
	}

	arrRev = new Array(); 
	var lpay = ''; 
	pay = pay.toString(); 
	arr = pay.split(''); 

	for(i = arr.length; i > 0 ; i--){ 
	   arrRev[idx] = arr[i-1]; 

	   idx++; 

	   if((idx%4 ==3) && (i != 1)){ 
	       arrRev[idx] = ','; 
	       idx++; 
	   } 
	} 

	for(i=arrRev.length; i>0; i--){ 
	   lpay += arrRev[i-1]; 
	} 
	lpay = minus + lpay;
	return lpay; 
}  

//주민번호 체크
function Jumin_Check(Jumin_No){
	var juminCheckYn = true;

	if (juminCheckYn != true){
		while(Jumin_No.indexOf("-")!=-1){
			Jumin_No= Jumin_No.replace("-","");
		}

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
	var ActionUrl = ActionUrl.replace(".HTML","_PROC.HTML");
	
	ActionUrl = ActionUrl + "?Open_Ref=human"

	opener.form.action=ActionUrl;
	opener.form.submit();
}

function SETCALCU(){
	var CardAmt1 = delComma(getValue("S2_CREDIT_CARD1"));
	var CardAmt2 = delComma(getValue("S2_CREDIT_CARD2"));
	var CardAmt3 = delComma(getValue("S2_CREDIT_CARD3"));
	var CardAmt5 = delComma(getValue("S2_CREDIT_CARD5"));				
	var CardAmt10 = delComma(getValue("S2_CREDIT_CARD10"));				
	var CardAmt18 = delComma(getValue("S2_CREDIT_CARD18"));				
	var Credit_Card1_Exc_1 = delComma(getValue("S2_CREDIT_CARD1_EXC_1"));
	var Credit_Card1_Exc_2 = delComma(getValue("S2_CREDIT_CARD1_EXC_2"));
	var Credit_Card2_Exc_1 = delComma(getValue("S2_CREDIT_CARD2_EXC_1"));
	var Credit_Card2_Exc_2 = delComma(getValue("S2_CREDIT_CARD2_EXC_2"));
	var Credit_Card3_Exc_1 = delComma(getValue("S2_CREDIT_CARD3_EXC_1"));
	var Credit_Card3_Exc_2 = delComma(getValue("S2_CREDIT_CARD3_EXC_2"));
	var Credit_Card5_Exc_1 = delComma(getValue("S2_CREDIT_CARD5_EXC_1"));
	var Credit_Card5_Exc_2 = delComma(getValue("S2_CREDIT_CARD5_EXC_2"));
	var Credit_Card10_Exc_1 = delComma(getValue("S2_CREDIT_CARD10_EXC_1"));
	var Credit_Card10_Exc_2 = delComma(getValue("S2_CREDIT_CARD10_EXC_2"));
	var Credit_Card18_Exc_1 = delComma(getValue("S2_CREDIT_CARD18_EXC_1"));
	var Credit_Card18_Exc_2 = delComma(getValue("S2_CREDIT_CARD18_EXC_2"));

	if (CardAmt1 == "") CardAmt1 = 0 ;	
	if (CardAmt2 == "") CardAmt2 = 0 ;
	if (CardAmt3 == "") CardAmt3 = 0 ;	
	if (CardAmt5 == "") CardAmt5 = 0 ;	
	if (CardAmt10 == "") CardAmt10 = 0 ;	
	if (Credit_Card1_Exc_1 == "") Credit_Card1_Exc_1 = 0 ;
	if (Credit_Card1_Exc_2 == "") Credit_Card1_Exc_2 = 0 ;
	if (Credit_Card2_Exc_1 == "") Credit_Card2_Exc_1 = 0 ;
	if (Credit_Card2_Exc_2 == "") Credit_Card2_Exc_2 = 0 ;
	if (Credit_Card3_Exc_1 == "") Credit_Card3_Exc_1 = 0 ;
	if (Credit_Card3_Exc_2 == "") Credit_Card3_Exc_2 = 0 ;
	if (Credit_Card5_Exc_1 == "") Credit_Card5_Exc_1 = 0 ;
	if (Credit_Card5_Exc_2 == "") Credit_Card5_Exc_2 = 0 ;

	if (Credit_Card10_Exc_1 == "") Credit_Card10_Exc_1 = 0 ;
	if (Credit_Card10_Exc_2 == "") Credit_Card10_Exc_2 = 0 ;
	if (Credit_Card18_Exc_1 == "") Credit_Card18_Exc_1 = 0 ;
	if (Credit_Card18_Exc_2 == "") Credit_Card18_Exc_2 = 0 ;

	var TotalAmt = eval(CardAmt1) + eval(CardAmt5) + eval(CardAmt10) + eval(CardAmt18) - eval(Credit_Card1_Exc_1) - eval(Credit_Card1_Exc_2) - eval(Credit_Card5_Exc_1) - eval(Credit_Card5_Exc_2) - eval(Credit_Card10_Exc_1) - eval(Credit_Card10_Exc_2)- eval(Credit_Card18_Exc_1) - eval(Credit_Card18_Exc_2)

	TotalAmt = addComma(TotalAmt.toString());

	setValue("S2_TOTAL_AMT", TotalAmt );
}

function delComma(Amt){
	while(Amt.indexOf(",")!=-1){ 
		Amt= Amt.replace(",",""); 
	}
	
	return Amt;
}

function SETDISABLE(){
	var ele = event.srcElement;
	var SheetNo = BoraScreen.getSheetNo(ele.id);
	var RowCnt = BoraScreen.getRowCnt(ele.id);
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
	var DATAGUBUN = getFieldValue("S2_DATA_GUBUN",RowCnt);
	var Relation = getFieldValue("S2_RELATION",RowCnt);
	//alert(Relation);		//2015-01-14 Relation 값을 찍어보기 위해 전진우 추가

	
	setFieldValue("S2_CREDIT_CARD5", RowCnt, 0);
	setFieldValue("S2_CREDIT_CARD5_EXC_1", RowCnt, 0);
	setFieldValue("S2_CREDIT_CARD5_EXC_2", RowCnt, 0);
	
	if (DATAGUBUN == "A040"){
		document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5").readOnly = true;
		document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5_EXC_1").readOnly = true;
		document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5_EXC_2").readOnly = true;
		document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5").style.background = "#C0C0C0";
		document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5_EXC_1").style.background = "#C0C0C0";	
		document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5_EXC_2").style.background = "#C0C0C0";	
	}else{
		document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5").readOnly = false;
		document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5_EXC_1").readOnly = false;
		document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5_EXC_2").readOnly = false;
		document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5").style.background = "#FFFFFF";
		document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5_EXC_1").style.background = "#FFFFFF";	
		document.getElementById("S2_TROW" + RowCnt + "_CREDIT_CARD5_EXC_2").style.background = "#FFFFFF";				
	}
	
	SETCALCU();
}

function afterinitializeScreen(){
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
	for(var i=1;i<=rcnt;i++){	
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);	
		var E_File_Type = getFieldValue("S2_E_FILE_TYPE",i);
		var DATAGUBUN = getFieldValue("S2_DATA_GUBUN",i);			
		var CREDIT_CARD1 = delComma(getFieldValue("S2_CREDIT_CARD1",i));
		var CREDIT_CARD5 = delComma(getFieldValue("S2_CREDIT_CARD5",i));
		var CREDIT_CARD10 = delComma(getFieldValue("S2_CREDIT_CARD10",i));
		var CREDIT_CARD18 = delComma(getFieldValue("S2_CREDIT_CARD18",i));
		var Relation = getFieldValue("S2_Relation",i);
		
		if (e_file_yn == "Y"){
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DATA_GUBUN").disabled = true;
 		
 		/*
			전자파일의 경우 신용카드(G101Y), 현금영수증(G201M), 직불카드(G301Y) 는 각 항목당 한종류의 금액만 컨트롤 가능.
 		*/
			//전자파일 구분이 신용카드 일때만 신용카드 제외금액 입력가능. 
			if (eval(CREDIT_CARD1)> 0) {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").style.background = "#FFFFFF";			
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").style.background = "#C0C0C0";	
			}
			
			if (eval(CREDIT_CARD5) > 0) {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").style.background = "#FFFFFF";				
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").style.background = "#C0C0C0";	
			}
			
			if (eval(CREDIT_CARD10) > 0) {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_2").style.background = "#FFFFFF";				
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD10_EXC_2").style.background = "#C0C0C0";	
			}

			if (eval(CREDIT_CARD18) > 0) {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18_EXC_2").style.background = "#FFFFFF";				
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD18_EXC_2").style.background = "#C0C0C0";	
			}

/*
			if (E_File_Type == "G102Y") {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").style.background = "#FFFFFF";				
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD1_EXC_2").style.background = "#C0C0C0";	
			}
			
			//전자파일 구분이 현금영수증 일때만 현금영수증 제외금액 입력가능. 
			if (E_File_Type == "G201M" || E_File_Type == "G202M" ) {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_2").style.background = "#FFFFFF";				
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD2_EXC_2").style.background = "#C0C0C0";					
			}

			//전자파일 구분이 직불카드 일때만 직불카드 제외금액 입력가능. 
			if (E_File_Type == "G301Y") {			
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").style.background = "#FFFFFF";				
			} else {
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").style.background = "#C0C0C0";	
			}
*/
			//학원지로 금액은 전자파일로 제공되지 않기 때문에 무조건 입력 불가 
			document.getElementById("S2_TROW" + i + "_CREDIT_CARD3").readOnly = true;
			document.getElementById("S2_TROW" + i + "_CREDIT_CARD3_EXC_1").readOnly = true;
			document.getElementById("S2_TROW" + i + "_CREDIT_CARD3_EXC_2").readOnly = true;
			document.getElementById("S2_TROW" + i + "_CREDIT_CARD3").style.background = "#C0C0C0";	
			document.getElementById("S2_TROW" + i + "_CREDIT_CARD3_EXC_1").style.background = "#C0C0C0";	
			document.getElementById("S2_TROW" + i + "_CREDIT_CARD3_EXC_2").style.background = "#C0C0C0";						
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN1").disabled = true;
		}else{
			if (DATAGUBUN == "A040"){
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").readOnly = true;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").style.background = "#C0C0C0";
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").style.background = "#C0C0C0";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").style.background = "#C0C0C0";	
			}else{
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").readOnly = false;
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5").style.background = "#FFFFFF";
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_1").style.background = "#FFFFFF";	
				document.getElementById("S2_TROW" + i + "_CREDIT_CARD5_EXC_2").style.background = "#FFFFFF";				
			}		
		}
	}

	//화면에서 디폴트로 5행(RowCnt_basic)의 입력행을 만들어 준다.
	var RowCnt_basic = 5;
	var RowCnt = getCurrentRowCnt(2);
	var RowCnt2 = RowCnt_basic - parseInt(RowCnt);
	var RowCnt_focus = parseInt(RowCnt) + 1;

	if (RowCnt < RowCnt_basic) {	
		for(var kk = 1; kk <= RowCnt2; kk++) {
			BoraTable.RowInsert(2);
		}

		if(RowCnt == 1){
			document.getElementById("S2_TROW"+"1"+"_JUMIN_NO").focus();
		}else{
			document.getElementById("S2_TROW"+RowCnt_focus+"_JUMIN_NO").focus();
		}
	}else{
		return;
	}
}

function afterRowInsert() {
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	document.getElementById("S2_TROW"+rcnt+"_MODIFY_YN").innerHTML = "<img border=0 src=../images/Modify_btn2.gif>"
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD1").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD1_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD1_EXC_2").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD2").style.background = "#FFFFFF";			
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD2_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD2_EXC_2").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD3").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD3_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD3_EXC_2").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD5").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD5_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD5_EXC_2").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD10").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD10_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD10_EXC_2").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD18").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD18_EXC_1").style.background = "#FFFFFF";	
	document.getElementById("S2_TROW" + rcnt + "_CREDIT_CARD18_EXC_2").style.background = "#FFFFFF";	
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
		BoraData.addPara("PROGRAM_NAME","FD06018");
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
</script>
<%	
	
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
	sDef = sDef & " SELECT	 	''			AS BORA_CONFIRM"
	sDef = sDef & "			,''			AS BORA_MODE"
	sDef = sDef & "			,1			AS BORA_SER"
	sDef = sDef & "			,'"& COM_CODE &"'	AS COM_CODE"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YEAR"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YYMM"
	sDef = sDef & "			,'"& EMP_NO &"'		AS EMP_NO"
	sDef = sDef & "			,'"& SEARCH_GUBUN &"'	AS SEARCH_GUBUN "
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A050','A010','')		AS ETC_AMT	"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A050','A020','')		AS NTS_AMT	"		

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
%>
<BODY BGCOLOR="#FFFFFF" onLoad="initializeScreen();">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"BASE_YYMM",1)%>
<%=BoraGetTag(Rs,"EMP_NO",1)%>
</div>
<div CLASS="BUTTON_DIV">
<table width=100%>
	<TR>
		<% 'If AP_RECV_DATE < Left(Now(),10) AND UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" Then %>
		<!--
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL"><%=BoraGetLabel("SEARCH_GUBUN",1)%><%=BoraGetTag(Rs,"SEARCH_GUBUN",1)%>
			<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		-->
		<% 'Else %>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL"><%=BoraGetLabel("SEARCH_GUBUN",1)%><%=BoraGetTag(Rs,"SEARCH_GUBUN",1)%>
			<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		<% 'End If %>
	</TR>
	<TR>
		<TD align="left">
			<font color="blue">※삭제 시에는 항목의 맨 앞에 "V" 체크 표기 되어야만 합니다.<br>
			※주민번호 입력란을 더블클릭하시면 등록된 대상자를 선택하실 수 있습니다.<br>
			※형제자매의 신용카드는 소득공제가 되지 않습니다.(입력불가)<br>												
			※국세청 자료와 일반자료의 내역을 비교검토하여 동일내역은 한곳의 내용만 입력(국세청 자료 vs 일반자료 中 택1)<br>
			※신용/직불 카드등 사용액란에는 카드회사에서 발급한 신용카드등사용금액확인서(일반자료)의<br>
			<!--&nbsp;&nbsp;③소득공제대상금액(①-②) 또는 국세청자료의 신용카드사별 공제대상합계액을 등록합니다.<br>-->
			&nbsp;&nbsp;소득공제대상금액 또는 국세청자료의 신용카드사별 공제대상합계액을 등록합니다.<br>
			</font>
			<font color="red">
			※주민등록번호가 공란인 자료는 본인 및 부양가족등록에 먼저 등록 하셔야 합니다.<br>
			※처리 결과가 "오류" 및 "공백"인 금액은 소득공제신고서 출력및 연말정산에 반영되지 않습니다. 오류내역을 확인하여 주시기 바랍니다.<br>				
			※ 국세청 전자파일 가져오기로 저장하신 금액은 수정이 불가 합니다.<br>
			※ <%=base_year%>년도 미근로기간에 납입(사용)한 금액과 기타(회사지원 등)금액은 해당 제외금액 항목에 입력하여 주시기 바랍니다.
			</font>								
		</td>
	</TR>	
</TABLE>
</div>
<br>
<div align="center" ID="S1">
<TABLE CLASS="BORAWRITETABLE">
	<TR>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:25%"><%=BoraGetLabel("ETC_AMT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:25%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"ETC_AMT",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:25%"><%=BoraGetLabel("NTS_AMT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:25%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"NTS_AMT",1)%></TD>
	</TR>
</TABLE>
</div>
<br>
<table class="BORABUTTONTABLE">	
	<tr>
		<td align="left">
			<font color="black"><b> << 당해년도 사용분 >> </b><br></font>					
		</td>
	</tr>	
</table>
<div align="center" ID="S2">
	<%	
		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.Com_Code 			AS COM_CODE			"
		sDef = sDef & "			,A.Emp_No 				AS EMP_NO			"
		sDef = sDef & "			,A.Base_Year	 		AS BASE_YEAR		"
		sDef = sDef & "			,A.IDX 						AS IDX				"		
		''주민등록 번호 암/복호화 2010-09-03 권철규
		'sDef = sDef & "		,B.JUMIN_NO 	 		AS JUMIN_NO		"
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(B.JUMIN_NO,''),'A010') 	AS	JUMIN_NO	"						
		sDef = sDef & "			,B.K_NAME  				AS K_NAME			"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD1,0)																			"
		'IAMJH 20140124 직불카드합계란에 대중교통CREDIT_CARD10이 빠셔서 추가함.
		sDef = sDef & "			+ISNULL(A.CREDIT_CARD5,0) +ISNULL(A.CREDIT_CARD10,0) +ISNULL(A.CREDIT_CARD18,0) 												"
		sDef = sDef & "			-ISNULL(A.CREDIT_CARD1_EXC_1,0) 																	"
		sDef = sDef & "			-ISNULL(A.CREDIT_CARD1_EXC_2,0) 																	"
		sDef = sDef & "			-ISNULL(A.CREDIT_CARD5_EXC_1,0) 																	"
		sDef = sDef & "			-ISNULL(A.CREDIT_CARD5_EXC_2,0) 												"
		sDef = sDef & "			-ISNULL(A.CREDIT_CARD10_EXC_1,0) 																	"
		sDef = sDef & "			-ISNULL(A.CREDIT_CARD10_EXC_2,0) 													"
		sDef = sDef & "			-ISNULL(A.CREDIT_CARD18_EXC_1,0) 																	"
		sDef = sDef & "			-ISNULL(A.CREDIT_CARD18_EXC_2,0) 										AS TOTAL_AMT			"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD1,0) 													AS CREDIT_CARD1			"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD1_EXC_1,0) 										AS CREDIT_CARD1_EXC_1	"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD1_EXC_2,0) 										AS CREDIT_CARD1_EXC_2	"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD2,0) 													AS CREDIT_CARD2			"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD2_EXC_1,0) 										AS CREDIT_CARD2_EXC_1	"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD2_EXC_2,0) 										AS CREDIT_CARD2_EXC_2	"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD3,0) 													AS CREDIT_CARD3			"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD3_EXC_1,0) 										AS CREDIT_CARD3_EXC_1	"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD3_EXC_2,0) 										AS CREDIT_CARD3_EXC_2	"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD5,0) 													AS CREDIT_CARD5			"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD5_EXC_1,0) 										AS CREDIT_CARD5_EXC_1	"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD5_EXC_2,0) 										AS CREDIT_CARD5_EXC_2	"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD10,0) 													AS CREDIT_CARD10			"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD10_EXC_1,0) 										AS CREDIT_CARD10_EXC_1	"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD10_EXC_2,0) 										AS CREDIT_CARD10_EXC_2	"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD18,0) 													AS CREDIT_CARD18			"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD18_EXC_1,0) 										AS CREDIT_CARD18_EXC_1	"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD18_EXC_2,0) 										AS CREDIT_CARD18_EXC_2	"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD4,0) 													AS CREDIT_CARD4			"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD6,0)													AS CREDIT_CARD6			"
		sDef = sDef & "			,A.TAX_DEDU_NUM																AS TAX_DEDU_NUM		"				
		sDef = sDef & "			,A.NTS_DATA_GUBUN 							"	
		sDef = sDef & "			,A.NTS_DATA_GUBUN1 							"			
		sDef = sDef & "			,CASE 	WHEN ISNULL(A.CREDIT_CARD1,0) - ISNULL(A.CREDIT_CARD1_EXC_1,0) - ISNULL(A.CREDIT_CARD1_EXC_2,0) <> ISNULL(A.I_CREDIT_CARD1,0) THEN '<img border=0 src=../images/Modify_btn.gif>'				"
		sDef = sDef & "					WHEN ISNULL(A.CREDIT_CARD5,0) - ISNULL(A.CREDIT_CARD5_EXC_1,0) - ISNULL(A.CREDIT_CARD5_EXC_2,0) <> ISNULL(A.I_CREDIT_CARD5,0) THEN '<img border=0 src=../images/Modify_btn.gif>'				"
		sDef = sDef & "					WHEN ISNULL(A.CREDIT_CARD10,0) - ISNULL(A.CREDIT_CARD10_EXC_1,0) - ISNULL(A.CREDIT_CARD10_EXC_2,0) <> ISNULL(A.I_CREDIT_CARD10,0) THEN '<img border=0 src=../images/Modify_btn.gif>'				"
		sDef = sDef & "					WHEN ISNULL(A.CREDIT_CARD18,0) - ISNULL(A.CREDIT_CARD18_EXC_1,0) - ISNULL(A.CREDIT_CARD18_EXC_2,0) <> ISNULL(A.I_CREDIT_CARD18,0) THEN '<img border=0 src=../images/Modify_btn.gif>'				"
		sDef = sDef & "			ELSE '<img border=0 src=../images/Modify_btn2.gif>' END 					AS	MODIFY_YN			"
		sDef = sDef & "			,ISNULL(A.EXCEPTION_AMT1,0)												AS EXCEPTION_AMT1		"		
		sDef = sDef & "			,ISNULL(A.EXCEPTION_AMT2,0)												AS EXCEPTION_AMT2		"		
		sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')													AS E_FILE_YN			"
		sDef = sDef & "			,ISNULL(A.E_FILE_TYPE,'')												AS E_FILE_TYPE			"	
		sDef = sDef & "			,ISNULL(A.DATA_GUBUN,'')												AS DATA_GUBUN			"	
		sDef = sDef & "			,ISNULL(B.RELATION,'')													AS RELATION				"		
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD1_YEAR,0) 											AS CREDIT_CARD1_YEAR			"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD5_YEAR,0) 											AS CREDIT_CARD5_YEAR			"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD10_YEAR,0) 										AS CREDIT_CARD10_YEAR		"
		sDef = sDef & "			,ISNULL(A.CREDIT_CARD18_YEAR,0) 										AS CREDIT_CARD18_YEAR		"
		sDef = sDef & " FROM	TB6017 A"
		sDef = sDef & " 		LEFT OUTER JOIN TB6004 B ON ( A.COM_CODE = B.COM_CODE AND A.EMP_NO = B.EMP_NO AND A.BASE_YEAR = B.BASE_YEAR AND A.TAX_DEDU_NUM = B.NUM )"
		sDef = sDef & " WHERE	1=1"
		sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
		sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
		sDef = sDef & "		AND ISNULL(CREDIT_CARD1,0)+ISNULL(CREDIT_CARD5,0)+ISNULL(CREDIT_CARD10,0)+ISNULL(CREDIT_CARD18,0) <> 0 "		
		sDef = sDef & "		AND ("
		sDef = sDef & "				('"& SEARCH_GUBUN &"' = 'A001' AND 1 = 1 )		"
		sDef = sDef & "				OR 												"
		sDef = sDef & "				('"& SEARCH_GUBUN &"' = 'A002' AND ISNULL(A.CREDIT_CARD1,0)+ISNULL(A.CREDIT_CARD5,0)+ISNULL(A.CREDIT_CARD10,0)+ISNULL(A.CREDIT_CARD18,0) - ISNULL(A.CREDIT_CARD1_EXC_1,0) - ISNULL(A.CREDIT_CARD1_EXC_2,0) - ISNULL(A.CREDIT_CARD5_EXC_1,0) - ISNULL(A.CREDIT_CARD5_EXC_2,0) - ISNULL(A.CREDIT_CARD10_EXC_1,0) - ISNULL(A.CREDIT_CARD10_EXC_2,0) - ISNULL(A.CREDIT_CARD18_EXC_1,0) - ISNULL(A.CREDIT_CARD18_EXC_2,0) 	"
		sDef = sDef & "				<> ISNULL(A.I_CREDIT_CARD1,0)+ISNULL(A.I_CREDIT_CARD5,0)+ISNULL(A.I_CREDIT_CARD10,0)+ISNULL(A.I_CREDIT_CARD18,0) )"
		sDef = sDef & "			)"			
		sDef = sDef & "	ORDER BY A.E_FILE_YN ASC"
		sDef = sDef & "			,A.TAX_DEDU_NUM ASC"
'Response.write sDef
'Response.end

	
	
'if UCase(Session("User_ID")) = "YHS"  Then 
'		response.write sdef
'		response.end
'end If


		call BoraDetailSheetGen	(sDef, BoraInit, 31, 2)    
	%>
</div>
<BR>
<div CLASS="BUTTON_DIV">
<table width=100%>
	<TR>
		<TD align="right">
			<!-- Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="test" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:Jumin_Check('721327-2830512');" -->
			<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
	</TR>
</TABLE>
</div>	
<%
	Rs.Close

	SDEF = ""	
	SDEF = SDEF & " EXEC P_FD06010_A002 					"
	SDEF = SDEF & " 		 @COM_CODE = '"& COM_CODE &"'	"
	SDEF = SDEF & " 		,@BASE_YEAR = '"& BASE_YEAR &"'	"
	SDEF = SDEF & " 		,@EMP_NO = '"& EMP_NO &"'		"		

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly	
%>
<DIV STYLE=DISPLAY:NONE>
<%=BoraGetTag(Rs,"BORA_CONFIRM",3)%>
<%=BoraGetTag(Rs,"BORA_MODE",3)%>
<%=BoraGetTag(Rs,"BORA_SER",3)%>

<%=BoraGetTag(Rs,"BASE_YEAR",3)%>
<%=BoraGetTag(Rs,"EMP_NO",3)%>
<%=BoraGetTag(Rs,"K_NAME",3)%>

<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD1",3)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD2",3)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD3",3)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD4",3)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD5",3)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD8",3)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD10",3)%>
<%=BoraGetTag(Rs,"WORKER_CREDIT_CARD18",3)%>

<%=BoraGetTag(Rs,"CREDIT_CARD4",3)%>
<%=BoraGetTag(Rs,"NOTE_CREDIT_CARD4",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD4",3)%>

<%=BoraGetTag(Rs,"WORKER",3)%>

<%=BoraGetTag(Rs,"DUMMY_FIELD",3)%>
<%=BoraGetTag(Rs,"ADDDOCU_CREDIT_CARD",3)%>

<%=BoraGetTag(Rs,"CREDIT_CARD1",3)%>
<%=BoraGetTag(Rs,"PAY_CREDIT_CARD1",3)%>
<%=BoraGetTag(Rs,"NOTE_CREDIT_CARD1",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD1",3)%>

<%=BoraGetTag(Rs,"CREDIT_CARD5",3)%>
<%=BoraGetTag(Rs,"PAY_CREDIT_CARD5",3)%>
<%=BoraGetTag(Rs,"NOTE_CREDIT_CARD5",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD5",3)%>

<%=BoraGetTag(Rs,"CREDIT_CARD2",3)%>
<%=BoraGetTag(Rs,"PAY_CREDIT_CARD2",3)%>
<%=BoraGetTag(Rs,"NOTE_CREDIT_CARD2",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD2",3)%>

<%=BoraGetTag(Rs,"CREDIT_CARD8",3)%>
<%=BoraGetTag(Rs,"PAY_CREDIT_CARD8",3)%>
<%=BoraGetTag(Rs,"NOTE_CREDIT_CARD8",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD8",3)%>

<%=BoraGetTag(Rs,"CREDIT_CARD10",3)%>
<%=BoraGetTag(Rs,"PAY_CREDIT_CARD10",3)%>
<%=BoraGetTag(Rs,"NOTE_CREDIT_CARD10",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD10",3)%>

<%=BoraGetTag(Rs,"CREDIT_CARD18",3)%>
<%=BoraGetTag(Rs,"PAY_CREDIT_CARD18",3)%>
<%=BoraGetTag(Rs,"NOTE_CREDIT_CARD18",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD18",3)%>
</div>
<!--
<DIV class="MASTER_DIV" align='center' id="S3">
<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:700" border="1" bordercolor="#C3C3C3">
	<TR>
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">대구분</TD>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">중구분</TD>
		<TD STYLE="WIDTH:8%;  HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경전금액</TD>
		<TD STYLE="WIDTH:8%;  HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경후금액</TD>
		<TD STYLE="WIDTH:42%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">정정사유</TD>	
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">입력자</TD>
	</TR>	
	<TR>
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER" rowspan="6">신용카드</TD>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">신용카드</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"CREDIT_CARD1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_CREDIT_CARD1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%'=BoraGetTag(Rs,"NOTE_CREDIT_CARD1",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD1",3)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">직불카드</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"CREDIT_CARD5",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_CREDIT_CARD5",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%'=BoraGetTag(Rs,"NOTE_CREDIT_CARD5",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD5",3)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">현금영수증</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"CREDIT_CARD2",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_CREDIT_CARD2",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%'=BoraGetTag(Rs,"NOTE_CREDIT_CARD2",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD2",3)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">전통시장 사용분</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"CREDIT_CARD8",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_CREDIT_CARD8",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%'=BoraGetTag(Rs,"NOTE_CREDIT_CARD8",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD8",3)%></TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">대중교통 사용분</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"CREDIT_CARD10",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_CREDIT_CARD10",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:42%"><%'=BoraGetTag(Rs,"NOTE_CREDIT_CARD10",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_CREDIT_CARD10",3)%></TD>
	</TR>
</TABLE>
</DIV>
-->
<%
	Call BoraScreenInfo(3,1)
%>
<!--
<div CLASS="BUTTON_DIV" align='center'>
<table STYLE="WIDTH:100%">
	<TR>
			<%' If (AP_RECV_DATE < Left(Now(),10) AND (UCASE(LEFT(Session("User_Id"),7)) = "PAYCALL" OR UCASE(LEFT(Session("User_Id"),7)) = "PAYTEMP")) OR (UCASE(Session("User_Id")) <> "PAYTEMP31" OR UCASE(Session("User_Id")) <> "PAYTEMP32" OR UCASE(Session("User_Id")) <> "PAYTEMP33" OR UCASE(Session("User_Id")) <> "PAYTEMP34") Then %>
		<TD align="right">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		<%' Else %>
		<TD align="right">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick="javascript:SendData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick="javascript:BatchProcess('Delete');">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
		<%' End If %>
	</TR>
</TABLE>
</div>
-->
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
