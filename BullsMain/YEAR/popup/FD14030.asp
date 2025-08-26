<!--#include file="../../PayCentero/BoraCommon/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<script LANGUAGE="javascript" src="/Boraj/juminCheck.js"></script>
<html>
<%	
	DIM COM_CODE	,BASE_YEAR	,EMP_NO,Detail_Gubun
    Dim HOUSE_DEDU_OWNER	,HOUSE_DEDU_JUMINNO	,BEFORE_HOUSEDEDU_YN,CONTRACT_YEAR_CHECK
	Dim HOUSE_DEDU1,		HOUSE_DEDU2,		HOUSE_DEDU2_1,		HOUSE_DEDU3,		HOUSE_DEDU3_1,		HOUSE_DEDU4
	Dim HOUSE_DEDU5,		HOUSE_DEDU6,		HOUSE_DEDU7,		HOUSE_DEDU8,		HOUSE_DEDU9,		HOUSE_DEDU91,		HOUSE_DEDU92,		HOUSE_DEDU93
	Dim	HOUSE_DEDU_ITEM11,		HOUSE_DEDU_ITEM12,		HOUSE_DEDU_ITEM13
	Dim Chk_Rslt_Yn1,Chk_Rslt_Yn2,Chk_Rslt_Yn3,Chk_Rslt_Yn4,Chk_Rslt_Yn5,Chk_Rslt_Yn6,Chk_Rslt_Yn7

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
		BASE_YEAR = "2014"
	END If
	
	Detail_gubun = request("detail_gubun")
	'Response.write "**" & Detail_gubun

	DIM DISPLAY_OFFTYPE,PRINT_YN
	
	sDef = ""
	sDef = sDef & " SELECT 	 CASE WHEN REPLACE(ISNULL(B.SUBMIT_TERM,''),' ' ,'') = '' THEN 'Y'"
	sDef = sDef & "				  Else  (CASE WHEN B.SUBMIT_TERM < CONVERT(VARCHAR(10),GETDATE(),120) THEN 'Y' ELSE 'N' END) END  AS DISPLAY_OFFTYPE "
	sDef = sDef & "			,ISNULL(A.PRINT_YN,'N') AS PRINT_YN "
	sDef = sDef & "			,ISNULL(A.BEFORE_HOUSEDEDU_YN,'')	AS	BEFORE_HOUSEDEDU_YN	"
	sDef = sDef & "			,CASE WHEN '"& BASE_YEAR &"' <= LEFT(ISNULL(B.START_DAY,''),4) THEN 'Y' ELSE 'N' END AS	CONTRACT_YEAR_CHECK	"
	sDef = sDef & " FROM 	TB6006 A "
	sDef = sDef & " 		INNER JOIN COMMON.DBO.TB7001 B "
	sDef = sDef & " 	ON	A.COM_CODE = B.COM_CODE "
	sDef = sDef & " WHERE 	1=1 "
	sDef = sDef & "		AND	A.COM_CODE = '" & Com_Code & "'"
	sDef = sDef & "		AND	A.EMP_NO = '"& Emp_No &"'"
	sDef = sDef & "		AND	A.BASE_YEAR = '"& BASE_YEAR &"'"	
	
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
		DISPLAY_OFFTYPE = Rs("DISPLAY_OFFTYPE")
		PRINT_YN = Rs("PRINT_YN")
		BEFORE_HOUSEDEDU_YN = Rs("BEFORE_HOUSEDEDU_YN")		
		CONTRACT_YEAR_CHECK= Rs("CONTRACT_YEAR_CHECK")				
	Else
		DISPLAY_OFFTYPE = "Y"
		PRINT_YN = "N"
		BEFORE_HOUSEDEDU_YN = ""
		CONTRACT_YEAR_CHECK= ""		
	End If

	RS.CLOSE
	
	DIM Agreement_MT

	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & "			 ISNULL(Agreement_MT,'N') AS AGREEMENT_MT "
	sDef = sDef & "	From "
	sDef = sDef & "			TB6998 "
	sDef = sDef & "	Where "
	sDef = sDef & "			Emp_No = '" & Emp_No & "' "
	sDef = sDef & "		and Com_Code = '" & Com_Code & "'"
	sDef = sDef & "		and Base_Year = '" & Base_Year & "'"

	Set Rs = Dbcon.Execute (sDef)

	IF Not (Rs.EOF and Rs.BOF) Then
		Agreement_MT = Rs("Agreement_MT")
	Else
		Agreement_MT = "N"
	End If

	RS.CLOSE
	
	'=== 문진표 대상여부 가져오기 ===
	sDef = ""
	sDef = sDef & " Select "
	sDef = sDef & " 	HOUSE_DEDU1 "
	sDef = sDef & " 	,HOUSE_DEDU2 "
	sDef = sDef & " 	,HOUSE_DEDU2_1 "
	sDef = sDef & " 	,HOUSE_DEDU3 "
	sDef = sDef & " 	,HOUSE_DEDU3_1 "
	sDef = sDef & " 	,HOUSE_DEDU4 "
	sDef = sDef & " 	,HOUSE_DEDU5 "
	sDef = sDef & " 	,HOUSE_DEDU6 "
	sDef = sDef & " 	,HOUSE_DEDU7 "
	sDef = sDef & " 	,HOUSE_DEDU8 "
	sDef = sDef & " 	,HOUSE_DEDU9 "
	sDef = sDef & " 	,HOUSE_DEDU91 "
	sDef = sDef & " 	,HOUSE_DEDU92 "
	sDef = sDef & " 	,HOUSE_DEDU93 "
	sDef = sDef & " 	,HOUSE_DEDU_ITEM11 "
	sDef = sDef & " 	,HOUSE_DEDU_ITEM12 "
	sDef = sDef & " 	,HOUSE_DEDU_ITEM13 "
	sDef = sDef & " From "
	sDef = sDef & "		TB6801 A "
	sDef = sDef & " Where 1=1 "
	sDef = sDef & "		AND A.Com_Code = '" & Com_Code & "'"
	sDef = sDef & "		AND A.EMP_NO = '" & EMP_NO & "'"
	sDef = sDef & "		AND A.BASE_YEAR = '" & BASE_YEAR & "'"
	If Com_Code="P903" Then
	'Response.write sDef
	End if
	Set Rs = DbCon.Execute(sDef)	
	
	If Not (Rs.EOF and Rs.BOF) Then
		HOUSE_DEDU1      	= Trim(Rs("HOUSE_DEDU1"))
		HOUSE_DEDU2      	= Trim(Rs("HOUSE_DEDU2"))
		HOUSE_DEDU2_1      	= Trim(Rs("HOUSE_DEDU2_1"))
		HOUSE_DEDU3      	= Trim(Rs("HOUSE_DEDU3"))
		HOUSE_DEDU3_1      	= Trim(Rs("HOUSE_DEDU3_1"))
		HOUSE_DEDU4      	= Trim(Rs("HOUSE_DEDU4"))
		HOUSE_DEDU5      	= Trim(Rs("HOUSE_DEDU5"))
		HOUSE_DEDU6      	= Trim(Rs("HOUSE_DEDU6"))
		HOUSE_DEDU7      	= Trim(Rs("HOUSE_DEDU7"))
		HOUSE_DEDU8      	= Trim(Rs("HOUSE_DEDU8"))
		HOUSE_DEDU9      	= Trim(Rs("HOUSE_DEDU9"))	
		HOUSE_DEDU91      	= Trim(Rs("HOUSE_DEDU91"))	
		HOUSE_DEDU92      	= Trim(Rs("HOUSE_DEDU92"))	
		HOUSE_DEDU93      	= Trim(Rs("HOUSE_DEDU93"))	
		HOUSE_DEDU_ITEM11   = Trim(Rs("HOUSE_DEDU_ITEM11"))	
		HOUSE_DEDU_ITEM12   = Trim(Rs("HOUSE_DEDU_ITEM12"))	
		HOUSE_DEDU_ITEM13   = Trim(Rs("HOUSE_DEDU_ITEM13"))	
	
		'임차차입금, 월세액
		If HOUSE_DEDU1 = "Y" AND HOUSE_DEDU3 = "Y1" AND HOUSE_DEDU5 = "Y" Then
			Chk_Rslt_Yn1 = "Y"
			Chk_Rslt_Yn2 = "Y"
		Else
			Chk_Rslt_Yn1 = "N"
			Chk_Rslt_Yn2 = "N"
		End If
		
		'장기주택저당차입금이자상환 경우1
		If HOUSE_DEDU1 = "Y" Then
			If HOUSE_DEDU6 = "Y1" AND(HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") AND HOUSE_DEDU4 = "Y" AND HOUSE_DEDU5 = "Y" AND HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" Then
				Chk_Rslt_Yn3 = "Y"
			ElseIf HOUSE_DEDU6 = "Y2" AND (HOUSE_DEDU2 = "N" OR HOUSE_DEDU2 = "Z") AND (HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") AND HOUSE_DEDU4 = "Y" AND HOUSE_DEDU5 = "Y" AND HOUSE_DEDU7 = "Y" AND HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" Then
				Chk_Rslt_Yn3 = "Y"
			Else
				Chk_Rslt_Yn3 = "N"
			End If
		'장기주택저당차입금이자상환 경우2
		ElseIf HOUSE_DEDU1 = "N" Then
			If HOUSE_DEDU6 = "Y1" AND(HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") AND HOUSE_DEDU4 = "Y" AND HOUSE_DEDU5 = "Y" AND HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" Then
				Chk_Rslt_Yn3 = "Y"
			ElseIf HOUSE_DEDU6 = "Y2" AND (HOUSE_DEDU2 = "N" OR HOUSE_DEDU2 = "Z") AND (HOUSE_DEDU3 = "Y1" OR HOUSE_DEDU3 = "Y2") AND HOUSE_DEDU4 = "Y" AND HOUSE_DEDU5 = "Y" AND HOUSE_DEDU7 = "Y" AND HOUSE_DEDU8 = "Y" AND HOUSE_DEDU9 = "Y" Then
				Chk_Rslt_Yn3 = "Y"
			Else
				Chk_Rslt_Yn3 = "N"
			End If
		Else
			Chk_Rslt_Yn3 = "N"
		End If
		
		'청약저축, 주택마련저축, 장기주택마련저축 경우1
		If HOUSE_DEDU3 = "Y1" Then
			If HOUSE_DEDU1 = "Y" Then
				Chk_Rslt_Yn4 = "Y"
				Chk_Rslt_Yn5 = "Y"
				Chk_Rslt_Yn6 = "Y"
			Else
				Chk_Rslt_Yn4 = "N"
				Chk_Rslt_Yn5 = "N"
				Chk_Rslt_Yn6 = "N"
			End IF
		'청약저축, 주택마련저축, 장기주택마련저축 경우1
		ElseIf HOUSE_DEDU3 = "Y2" Then
			If HOUSE_DEDU1 = "Y" AND HOUSE_DEDU5 = "Y" AND HOUSE_DEDU7 = "Y" Then
				Chk_Rslt_Yn4 = "Y"
				Chk_Rslt_Yn5 = "Y"
				Chk_Rslt_Yn6 = "Y"
			Else
				Chk_Rslt_Yn4 = "N"
				Chk_Rslt_Yn5 = "N"
				Chk_Rslt_Yn6 = "N"
			End IF
		Else
			Chk_Rslt_Yn4 = "N"
			Chk_Rslt_Yn5 = "N"
			Chk_Rslt_Yn6 = "N"
		End If
		
		'주택총합청약저축
		If HOUSE_DEDU1 = "Y" AND HOUSE_DEDU3 = "Y1" Then
			Chk_Rslt_Yn7 = "Y"
		Else
			Chk_Rslt_Yn7 = "N"
		End If		
	Else
		Chk_Rslt_Yn1 = "N"
		Chk_Rslt_Yn2 = "N"
		Chk_Rslt_Yn3 = "N"
		Chk_Rslt_Yn4 = "N"
		Chk_Rslt_Yn5 = "N"
		Chk_Rslt_Yn6 = "N"
		Chk_Rslt_Yn7 = "N"
	End If
	
	Rs.Close
%>
<head>
<title>월세/주택임차차입금 세부입력</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript">
var err_Msg = "";
var Err_Gubun = "";	

/******* 자료사전 *******/
function dataViewerSet(fieldName){
	/**** 사원번호자료사전 *****/
	if(fieldName == "S2_HOUSE_DEDU_JUMINNO"){		
		var CONTRACT_YEAR_CHECK = "<%=CONTRACT_YEAR_CHECK%>";
		var BEFORE_HOUSEDEDU_YN = "<%=BEFORE_HOUSEDEDU_YN%>";			
	
		if ((CONTRACT_YEAR_CHECK == "Y_TEMP") && (BEFORE_HOUSEDEDU_YN  == "")) {			
			alert("기초자료 등록화면의 [주택자금공제] ==> [전년도 공제여부]를 선택 후 기초자료 등록화면의 저장 버튼을 클릭하시기 바랍니다.\n확인을 버튼을 클릭하시면 현재 보고있는 창이 닿친 후 기초자료등록 화면으로 이동합니다.");
			opener.document.form.Before_Housededu_Yn.focus();
			self.close();				
		} else {			
			var BoraData = new DataDictionary("D_TB6008_8");

			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			BoraData.addQuery("(A.RELATION = 'A000')");						
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME", "K_NAME");
			BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");
			
			BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(A.JUMIN_NO,0),'A010')");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("400");
			BoraData.addSheetHeight("500");
			return BoraData;
		}	
	}
}

function beforeSearchData(){
	return true;
}
function beforeSendDataConfirm(val) {
	
	//if (confirm("정말 닫으시겠습니까?"))
	//{
	self.close();
	//} else {
	//SendData();
	//}
}
function beforeSendData(){	
	var Chk_Rslt_Yn1 = "<%=Chk_Rslt_Yn1%>";
	var Chk_Rslt_Yn2 = "<%=Chk_Rslt_Yn2%>";
	var Chk_Rslt_Yn3 = "<%=Chk_Rslt_Yn3%>";
	var Chk_Rslt_Yn4 = "<%=Chk_Rslt_Yn4%>";
	var Chk_Rslt_Yn5 = "<%=Chk_Rslt_Yn5%>";
	var Chk_Rslt_Yn6 = "<%=Chk_Rslt_Yn6%>";
	var Chk_Rslt_Yn7 = "<%=Chk_Rslt_Yn7%>";

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	err_Msg = "";	
	
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		var idx = getFieldValue("S2_IDX",i);		 
		var jumin = getFieldValue("S2_HOUSE_DEDU_JUMINNO",i);		
		var k_name = getFieldValue("S2_HOUSE_DEDU_OWNER",i); 		
		var jumin1 = getFieldValue("S2_HOUSE_DEDU_JUMINNO1",i);	
		if (jumin1.length==13)
		{
		jumin1=jumin1.substring(0,6)+"-"+jumin1.substring(6,13);
		}
		if (jumin1.length==10)
		{
		jumin1=jumin1.substring(0,3)+"-"+jumin1.substring(3,5)+"-"+jumin1.substring(5,10);
		}
		//alert(jumin1);
		setFieldValue("S2_HOUSE_DEDU_JUMINNO1", i, jumin1);
		var k_name1 = getFieldValue("S2_HOUSE_DEDU_OWNER1",i); 		
		//var TaxDeduNum = getFieldValue("S2_TAX_DEDU_NUM",i);
		//var e_file_yn = getFieldValue("S2_E_FILE_YN",i);	
			
		var tamt = delComma(getFieldValue("S2_HOUSE_DEDU_AMT",i));			
		var tamt1 = delComma(getFieldValue("S2_HOUSE_DEDU_AMT1",i));			
		var tamt11 = delComma(getFieldValue("S2_HOUSE_DEDU_AMT11",i));			
		var Detail_Gubun = getFieldValue("S2_DETAIL_GUBUN",i);				
		//var NtsDataGubun = getFieldValue("S2_NTS_DATA_GUBUN",i);
		var CONTRACT_YEAR_CHECK = "<%=CONTRACT_YEAR_CHECK%>";
		var BEFORE_HOUSEDEDU_YN = "<%=BEFORE_HOUSEDEDU_YN%>";			
		
		var HOUSE_DEDU_SDATE = getFieldValue("S2_HOUSE_DEDU_SDATE",i);
		var HOUSE_DEDU_EDATE = getFieldValue("S2_HOUSE_DEDU_EDATE",i);
		var HOUSE_DEDU_SDATE1 = getFieldValue("S2_HOUSE_DEDU_SDATE1",i);
		var HOUSE_DEDU_EDATE1 = getFieldValue("S2_HOUSE_DEDU_EDATE1",i);
		var HOUSE_DEDU_RATE = getFieldValue("S2_HOUSE_DEDU_RATE",i);
		var HOUSE_DEDU_PROFIT = getFieldValue("S2_HOUSE_DEDU_PROFIT",i);
		var HOUSE_DEDU_TOT = getFieldValue("S2_HOUSE_DEDU_TOT",i);
				
				//alert(HOUSE_DEDU_RATE);
		//var e_file_Check = "";
		
		if ( tamt == "" ) tamt = "0";	
		
		if (tamt < 0){
			alert("납입금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_HOUSE_DEDU_AMT").focus();
			return;	
		}
	
		if ((conf=="Y")) {		
			//전자파일인 경우.
						
				if (Detail_Gubun == "") {
					alert("공제구분은 필수 입력 사항 입니다.")
					document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").focus();		
					return false;			
				} 	
				
				if (Detail_Gubun=="A020") {
					if (k_name1 == "") {																		
						alert("임대인 성명 필수 입력 사항 입니다.")
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
						return false;			
					} 
					if (jumin1 == "") {																		
						alert("임대인 주민등록(사업자) 번호는 필수 입력 사항 입니다.")
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
						return false;			
					} 
					if ((HOUSE_DEDU_SDATE1 == "" || HOUSE_DEDU_EDATE1 == "")) {
						alert("임대차계약기간은 필수 입력 사항 입니다.")
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE1").focus();
						return false;
					} else {
						if ((HOUSE_DEDU_SDATE1 > HOUSE_DEDU_EDATE1 )) {
							alert("시작일이 종료일보다 클수 없습니다.")
							document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE1").focus();
							return false;
						}
					}
					//alert(jumin1);Regi_Check
					if (jumin1.length==14)
					{
						if(Jumin_Check(jumin1)){
						}else{
							alert("주민번호가 잘못되었습니다1");		
							document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
							return false;			
						}
					}
					if (jumin1.length==12)
					{
						if(Regi_Check(jumin1)){
						}else{
							alert("사업자등록번호가 잘못되었습니다");		
							document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
							return false;			
						}
					}
					if (((Detail_Gubun == "A010") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A020") && (Chk_Rslt_Yn2 == "N"))) {
						<% IF Session("Serv_Type") <> "A008" THEN %>
						alert("공제대상이 아닙니다. 주택자격확인서 내역을 확인하시기 바랍니다.");
						document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").focus();
						return false;
						<% END IF %>
					}						
					if ((eval(tamt11) == 0 )) {
						alert("월세액은 필수 입력 사항 입니다.");		
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT11").focus();		
						return false;		
					}
					var HOUSE_DEDU_ADDR = getFieldValue("S2_HOUSE_DEDU_ADDR",i);
						if ((k_name!="" || k_name1!="") && HOUSE_DEDU_ADDR ==""){
						alert("계약서상 주소는 필수 사항입니다..");
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_ADDR").focus();
						return;	
						}
					
				} else {

					if (k_name == "") {																		
						alert("채권자 성명 필수 입력 사항 입니다.")
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER").focus();		
						return false;			
					} 
					if ( jumin == "") {																		
						alert("채권자 주민등록 번호는 필수 입력 사항 입니다.")
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO").focus();		
						return false;			
					} 
					if (jumin.length==14)
					{
						if(Jumin_Check(jumin1)){
						}else{
							alert("주민번호가 잘못되었습니다1");		
							document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO").focus();		
							return false;			
						}
					}
					if (jumin.length==12)
					{
						if(Regi_Check(jumin1)){
						}else{
							alert("사업자등록번호가 잘못되었습니다");		
							document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO").focus();		
							return false;			
						}
					}
					
					if (((Detail_Gubun == "A010") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A020") && (Chk_Rslt_Yn2 == "N"))) {
						<% IF Session("Serv_Type") <> "A008" THEN %>
						alert("공제대상이 아닙니다. 주택자격확인서 내역을 확인하시기 바랍니다.");
						document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").focus();
						return false;
						<% END IF %>
					}						
					
					if ((HOUSE_DEDU_SDATE == "" || HOUSE_DEDU_EDATE == "")) {
						alert("계약기간은 필수 입력 사항 입니다.")
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE").focus();
						return false;
					} else {
						if ((HOUSE_DEDU_SDATE > HOUSE_DEDU_EDATE )) {
							alert("시작일이 종료일보다 클수 없습니다.")
							document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE").focus();
							return false;
						}
					}
					
					
					if ((eval(HOUSE_DEDU_RATE) == 0 || HOUSE_DEDU_RATE=="")) {
						alert("이자율은 필수 입력 사항 입니다.");		
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_RATE").focus();		
						return false;		
					}


					//if ((eval(tamt) == "" )) {
					//	alert("원금은 필수 입력 사항 입니다.");		
					//	document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT").focus();		
					//	return false;		
					//}
					if ((eval(tamt) < 0 )) {
						alert("원금은 마이너스금액이 될 수 없습니다.");		
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT").focus();		
						return false;		
					}
					//alert(HOUSE_DEDU_PROFIT);
					if ((eval(delComma(HOUSE_DEDU_PROFIT)) == 0 || HOUSE_DEDU_PROFIT=="")) {
						alert("이자는 필수 입력 사항 입니다.");		
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_PROFIT").focus();		
						return false;		
					}


					//if (HOUSE_DEDU_SDATE >= "2013-01-01" && HOUSE_DEDU_EDATE <= "2013-02-22") {
					if ( HOUSE_DEDU_SDATE <= "2013-02-22") {
					   if (HOUSE_DEDU_RATE < 4.0) {
						alert("금전소비대차계약 시작일이  2013.02.22이전인 경우\n\n 4%이상만 공제 가능 합니다.");		
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_RATE").focus();		
						return false;		
					   }
					}
					if (HOUSE_DEDU_SDATE >= "2013-02-23") {
					   if (HOUSE_DEDU_RATE < 3.4) {
						alert("금전소비대차계약 시작일이 2013.02.23이후인 경우\n\n 3.4%이상만 공제 가능 합니다.");		
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_RATE").focus();		
						return false;		
					   }
					}
					if (k_name1 == "") {																		
						alert("임대인 성명 필수 입력 사항 입니다.")
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER1").focus();		
						return false;			
					} 
					if (jumin1 == "") {																		
						alert("임대인 주민등록(사업자) 번호는 필수 입력 사항 입니다.")
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
						return false;			
					} 
					if(Jumin_Check(jumin1)){
					}else{
						alert("주민번호가 잘못되었습니다");		
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO1").focus();		
						return false;			
					}
					if ((HOUSE_DEDU_SDATE1 == "" || HOUSE_DEDU_EDATE1 == "")) {
						alert("임대차계약기간은 필수 입력 사항 입니다.")
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE1").focus();
						return false;
					} else {
						if ((HOUSE_DEDU_SDATE1 > HOUSE_DEDU_EDATE1 )) {
							alert("시작일이 종료일보다 클수 없습니다.")
							document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE1").focus();
							return false;
						}
					}
					if (((Detail_Gubun == "A010") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A020") && (Chk_Rslt_Yn2 == "N"))) {
						<% IF Session("Serv_Type") <> "A008" THEN %>
						alert("공제대상이 아닙니다. 주택자격확인서 내역을 확인하시기 바랍니다.");
						document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").focus();
						return false;
						<% END IF %>
					}						
					if ((eval(tamt1) == 0 || tamt1=="")) {
						alert("보증금은 필수 입력 사항 입니다.");		
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT1").focus();		
						return false;		
					}
					var HOUSE_DEDU_ADDR = getFieldValue("S2_HOUSE_DEDU_ADDR",i);
						if ((k_name!="" || k_name1!="") && HOUSE_DEDU_ADDR ==""){
						alert("계약서상 주소는 필수 사항입니다..");
						document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_ADDR").focus();
						return;	
						}

					//if (NtsDataGubun == "") {
					//	e_file_Check = "False"	
					//	
					//	if (Err_Gubun == "Family") {
					//		Err_Gubun = Err_Gubun												
					//	} else {
					//		Err_Gubun = "Etc";													
					//	}											
						
					//	err_Msg = err_Msg+"[대상자 성명] "+k_name+", [오류내역] 국세청 자료구분을 등록하여 주시기 바랍니다.\n\n"									
					//}								
				//setFieldValue("S2_E_FILE_YN", i, "N");	
				//setFieldValue("S2_APPLY_YN", i, "Y");				
				
			}// 전자파일 여부 체크 끝			
		} // 수정여부 체크 끝
	}// FOR문 끝
	
	if (err_Msg != "") {
		if (Err_Gubun != "Family") { 		
			err_Msg = "등록된 내용 중 처리결과 [오류] 건이 존재합니다.\n처리결과 [오류]건은 연말정산에 반영되지 않으니 확인하여 주시기 바랍니다.\n\n"+err_Msg
			alert(err_Msg);
			return false;		
		} else {	
			err_Msg = "등록된 내용 중 처리결과 [오류] 건이 존재합니다.\n처리결과 [오류]건은 연말정산에 반영되지 않으니 확인하여 주시기 바랍니다.\n\n"+err_Msg+"부양가족 등록 화면으로 이동 하시겠습니까?";
	
			if (confirm(err_Msg)) {
				opener.form.Etc_Info.value = "Open";
				self.close();
			}
			return false;
		}
	}	
	
	return true;
}
function afterDeleteData(){
	meUnload();
	meUnload1();			
	SearchData();
	return true;
}

function afterSendData(){
	meUnload();			
	meUnload1();			
	SearchData();
	return true;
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

function meUnload(){
	var openerPage = opener.location;
	var openerPageStr = openerPage.toString();
	var openerPageDim = openerPageStr.split("/");
	var openerPageName = openerPageDim[openerPageDim.length-1].split("?");

	var ActionUrl = openerPageName[0].toUpperCase();	
	var ActionUrl = "FD11_YearBasicDataF_PROC.ASP";	
	var ActionUrl = ActionUrl.replace(".HTML","_PROC.HTML");
	
	ActionUrl = ActionUrl + "?Open_Ref=human"

	opener.opener.form.action=ActionUrl;
	opener.opener.form.submit();
}

function meUnload1(){
	var openerPage = opener.location;
	var openerPageStr = openerPage.toString();
	var openerPageDim = openerPageStr.split("/");
	var openerPageName = openerPageDim[openerPageDim.length-1].split("?");

	//var ActionUrl = openerPageName[0].toUpperCase();	
	//var ActionUrl = ActionUrl.replace(".ASP","_PROC.ASP");	
	//var ActionUrl = ActionUrl.replace(".HTML","_PROC.HTML");
	
	ActionUrl = "FD14026.asp?com_code=<%=com_code%>&base_year=<%=base_year%>&emp_no=<%=emp_no%>&mode=1";
//alert(ActionUrl);
	opener.form.action=ActionUrl;
	opener.form.submit();
}

function meDelete(){
	//var openerPage = opener.location;
	//var openerPageStr = openerPage.toString();
	//var openerPageDim = openerPageStr.split("/");
	//var openerPageName = openerPageDim[openerPageDim.length-1].split("?");

	//var ActionUrl = openerPageName[0].toUpperCase();	
	//var ActionUrl = ActionUrl.replace(".ASP","_PROC.ASP");	
	//var ActionUrl = ActionUrl.replace(".HTML","_PROC.HTML");
	
	location.href = "FD14030_del.asp?com_code=<%=com_code%>&base_year=<%=base_year%>&emp_no=<%=emp_no%>";
Human_Add.location.href="/FD11/FD11_YearBasicDataF.asp?com_code=<%=com_code%>&emp_no=<%=emp_no%>&base_year=<%=base_year%>"

	//opener.form.action=ActionUrl;
	//opener.form.submit();
}

function delComma(Amt){
	while(Amt.indexOf(",")!=-1){ 
		Amt= Amt.replace(",",""); 
	}
	
	return Amt;
}

function afterinitializeScreen(){
	var CONTRACT_YEAR_CHECK = "<%=CONTRACT_YEAR_CHECK%>";
	var BEFORE_HOUSEDEDU_YN = "<%=BEFORE_HOUSEDEDU_YN%>";			

	if ((CONTRACT_YEAR_CHECK == "Y_TEMP") && (BEFORE_HOUSEDEDU_YN  == "")) {	
		alert("기초자료 등록화면의 [주택자금공제] ==> [전년도 공제여부]를 선택 후 기초자료 등록화면의 저장 버튼을 클릭하시기 바랍니다.\n확인을 버튼을 클릭하시면 현재 보고있는 창이 닿친 후 기초자료등록 화면으로 이동합니다.");
		opener.document.form.Before_Housededu_Yn.focus();
		self.close();
	}
	
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	//alert(rcnt);
	//데이터 있는것뿌려줌
	for(var i=1;i<=rcnt;i++){
		var Detail_Gubun = getFieldValue("S2_DETAIL_GUBUN",i);
		//var e_file_yn = getFieldValue("S2_E_FILE_YN",i);		
		

		if (Detail_Gubun == "A020"){
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER").style.background = "#C0C0C0";	
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO").style.background = "#C0C0C0";	
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT").readOnly = true;			
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT").style.background = "#C0C0C0";	
			
			document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").disabled = true;	
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_RATE").readonly = true;	
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_RATE").style.background = "#C0C0C0";	
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_PROFIT").readonly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_PROFIT").style.background = "#C0C0C0";	
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE").style.background = "#C0C0C0";

			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER1").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER1").style.background = "#ffffff";	
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO1").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO1").style.background = "#ffffff";	
			//document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").disabled = false;			
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT1").readOnly = true;			
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT1").style.background = "#C0C0C0";	
			
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT11").readOnly = false;			
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT11").style.background = "#ffffff";	
			
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE1").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE1").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE1").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE1").style.background = "#ffffff";
			//document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;			
			//document.getElementById("S2_TROW" + i + "_APPLY_YN").disabled = true;			

		}else if (Detail_Gubun == "A015"){
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_OWNER").readOnly = false;
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_OWNER").style.background = "#ffffff";	
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_JUMINNO").readOnly = false;
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_JUMINNO").style.background = "#ffffff";	
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_AMT").readOnly = false;			
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_AMT").style.background = "#ffffff";	
			
			document.getElementById("S2_TROW" +i+ "_DETAIL_GUBUN").disabled = false;	
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_RATE").readonly = false;	
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_RATE").style.background = "#ffffff";	
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_PROFIT").readonly = false;
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_PROFIT").style.background = "#ffffff";	
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_SDATE").readOnly = false;
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_SDATE").style.background = "#ffffff";
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_EDATE").readOnly = false;
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_EDATE").style.background = "#ffffff";

			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_OWNER1").readOnly = false;
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_OWNER1").style.background = "#ffffff";	
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_JUMINNO1").readOnly = false;
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_JUMINNO1").style.background = "#ffffff";	
			//document.getElementById("S2_TROW" +i+ "_DETAIL_GUBUN").disabled = false;			
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_AMT1").readOnly = false;			
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_AMT1").style.background = "#ffffff";	
			
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_AMT11").readOnly = true;			
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_AMT11").style.background = "#C0C0C0";	
			
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_SDATE1").readOnly = false;
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_SDATE1").style.background = "#ffffff";
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_EDATE1").readOnly = false;
			document.getElementById("S2_TROW" +i+ "_HOUSE_DEDU_EDATE1").style.background = "#ffffff";
			//document.getElementById("S2_TROW" +i+ "_NTS_DATA_GUBUN").disabled = true;			
			//document.getElementById("S2_TROW" +i+ "_APPLY_YN").disabled = true;			
		}else{

		}
	}

	//화면에서 디폴트로 5행(RowCnt_basic)의 입력행을 만들어 준다.
	var Display_OffType = getValue("S1_DISPLAY_OFFTYPE");
/*보류 모창에서 선택시 자창은 빈화면으로 나타나기 위해
	if (Display_OffType == "N") {
		var RowCnt_basic = 5;
		var RowCnt = getCurrentRowCnt(2);//2개
		//alert(RowCnt);
		var RowCnt2 = RowCnt_basic - parseInt(RowCnt);//3
		var RowCnt_focus = parseInt(RowCnt) + 1;//3번째
	
		if (RowCnt < RowCnt_basic) {	//2<5
			for(var kk = 1; kk <= RowCnt2; kk++) {//3번돎
				BoraTable.RowInsert(2);
				<%if (detail_gubun<>"") then%>

				document.getElementById("S2_TROW" +RowCnt_focus+ "_DETAIL_GUBUN").value = "<%=detail_gubun%>";
				Detail_Gubun="<%=detail_gubun%>";
				<%end if%>
						if (Detail_Gubun == "A020"){
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_OWNER").readOnly = true;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_OWNER").style.background = "#C0C0C0";	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_JUMINNO").readOnly = true;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_JUMINNO").style.background = "#C0C0C0";	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_AMT").readOnly = true;			
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_AMT").style.background = "#C0C0C0";	
							
							document.getElementById("S2_TROW" +RowCnt_focus+ "_DETAIL_GUBUN").disabled = true;	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_RATE").readonly = true;	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_RATE").style.background = "#C0C0C0";	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_PROFIT").readonly = true;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_PROFIT").style.background = "#C0C0C0";	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_SDATE").readOnly = true;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_SDATE").style.background = "#C0C0C0";
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_EDATE").readOnly = true;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_EDATE").style.background = "#C0C0C0";

							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_OWNER1").readOnly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_OWNER1").style.background = "#ffffff";	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_JUMINNO1").readOnly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_JUMINNO1").style.background = "#ffffff";	
							//document.getElementById("S2_TROW" +RowCnt_focus+ "_DETAIL_GUBUN").disabled = false;			
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_AMT1").readOnly = true;			
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_AMT1").style.background = "#C0C0C0";	
							
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_AMT11").readOnly = false;			
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_AMT11").style.background = "#ffffff";	
							
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_SDATE1").readOnly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_SDATE1").style.background = "#ffffff";
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_EDATE1").readOnly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_EDATE1").style.background = "#ffffff";
							//document.getElementById("S2_TROW" +RowCnt_focus+ "_NTS_DATA_GUBUN").disabled = true;			
							//document.getElementById("S2_TROW" +RowCnt_focus+ "_APPLY_YN").disabled = true;			

						}else if (Detail_Gubun == "A015"){
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_OWNER").readOnly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_OWNER").style.background = "#ffffff";	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_JUMINNO").readOnly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_JUMINNO").style.background = "#ffffff";	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_AMT").readOnly = false;			
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_AMT").style.background = "#ffffff";	
							
							document.getElementById("S2_TROW" +RowCnt_focus+ "_DETAIL_GUBUN").disabled = false;	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_RATE").readonly = false;	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_RATE").style.background = "#ffffff";	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_PROFIT").readonly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_PROFIT").style.background = "#ffffff";	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_SDATE").readOnly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_SDATE").style.background = "#ffffff";
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_EDATE").readOnly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_EDATE").style.background = "#ffffff";

							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_OWNER1").readOnly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_OWNER1").style.background = "#ffffff";	
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_JUMINNO1").readOnly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_JUMINNO1").style.background = "#ffffff";	
							//document.getElementById("S2_TROW" +RowCnt_focus+ "_DETAIL_GUBUN").disabled = false;			
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_AMT1").readOnly = false;			
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_AMT1").style.background = "#ffffff";	
							
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_AMT11").readOnly = true;			
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_AMT11").style.background = "#C0C0C0";	
							
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_SDATE1").readOnly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_SDATE1").style.background = "#ffffff";
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_EDATE1").readOnly = false;
							document.getElementById("S2_TROW" +RowCnt_focus+ "_HOUSE_DEDU_EDATE1").style.background = "#ffffff";
							//document.getElementById("S2_TROW" +RowCnt_focus+ "_NTS_DATA_GUBUN").disabled = true;			
							//document.getElementById("S2_TROW" +RowCnt_focus+ "_APPLY_YN").disabled = true;			

						}else{

						}
						
		
			}//for

		}else{
			return;
		}//if
			if(RowCnt == 1){
				document.getElementById("S2_TROW"+"1"+"_HOUSE_DEDU_OWNER").focus();
			}else{
				if (Detail_Gubun=="A015")
				{
				document.getElementById("S2_TROW"+RowCnt_focus+"_HOUSE_DEDU_OWNER").focus();
				} else {
				document.getElementById("S2_TROW"+RowCnt_focus+"_HOUSE_DEDU_OWNER1").focus();
				}
			}
	}
	*/
	if (Display_OffType == "N") {
		var RowCnt_basic = 5;
		var RowCnt = getCurrentRowCnt(2);
		var RowCnt2 = RowCnt_basic - parseInt(RowCnt);
		var RowCnt_focus = parseInt(RowCnt) + 1;
	
		if (RowCnt < RowCnt_basic) {	
			for(var kk = 1; kk <= RowCnt2; kk++) {
				BoraTable.RowInsert(2);
			}

			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_OWNER").readOnly = false;	
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_OWNER").style.background = "#ffffff";
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_JUMINNO").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_JUMINNO").style.background = "#ffffff";
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_SDATE").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_SDATE").style.background = "#ffffff";
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_EDATE").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_EDATE").style.background = "#ffffff";
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_RATE").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_RATE").style.background = "#ffffff";
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_AMT").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_AMT").style.background = "#ffffff";
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_PROFIT").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_PROFIT").style.background = "#ffffff";
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_TOT").readOnly = false;
			document.getElementById("S2_TROW" + RowCnt_focus + "_HOUSE_DEDU_TOT").style.background = "#ffffff";

			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT1").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT1").style.background = "#ffffff";
			if(RowCnt == 1){
				document.getElementById("S2_TROW"+"1"+"_HOUSE_DEDU_OWNER").focus();
			}else{
				document.getElementById("S2_TROW"+RowCnt_focus+"_HOUSE_DEDU_OWNER").focus();
			}
		}else{
			return;
		}
	}

}

function afterRowInsert() {
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
////	document.getElementById("S2_TROW" + rcnt + "_PAYMENT").style.background = "#FFFFFF";
////	document.getElementById("S2_TROW" + rcnt + "_LOAN_DATE").style.background = "#FFFFFF";	
}

//주민번호 체크
/*
function Jumin_Check(Jumin_No){
	var juminCheckYn = false;

	if (juminCheckYn != true){
		while(Jumin_No.indexOf("-")!=-1){
			Jumin_No= Jumin_No.replace("-","");
		}
		
		// 주민번호 앞부분이 년월일에 맞는 포맷인지 체크
		var JuminNo1 = '19'+Jumin_No.substring(0,6);	
		
		//var MyRegExp = /(((\d{4})(0[13578]|10|12)(0[1-9]|[12][0-9]|3[01]))|((\d{4})(0[469]|11)([0][1-9]|[12][0-9]|30))|((\d{4})(02)(0[1-9]|1[0-9]|2[0-8]))|(([02468][048]00)(02)(29))|(([13579][26]00)(02)(29))|(([0-9][0-9][0][48])(02)(29))|(([0-9][0-9][2468][048])(02)(29))|(([0-9][0-9][13579][26])(02)(29)))/i;
		
		var MyRegExp = ValueController.validateDate(JuminNo1);
		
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
function CALCU_PROFIT() {
	var ele = event.srcElement;
	var i = BoraScreen.getRowCnt(ele.id);
	//var res = eval(document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_RATE").value) * eval(document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT").value) / 100;	
	
	if (document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_PROFIT").value!="")
	{
	var res = parseInt(delComma(document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_PROFIT").value));
	} else {
	var res=0;
	}
	if (document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT").value!="")
	{
	var amt = parseInt(delComma(document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT").value));
	} else {
	var amt=0;
	}
	document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_TOT").value = res + amt;
}
function CHANGE_DATA(){
	var Chk_Rslt_Yn1 = "<%=Chk_Rslt_Yn1%>";
	var Chk_Rslt_Yn2 = "<%=Chk_Rslt_Yn2%>";
	var Chk_Rslt_Yn3 = "<%=Chk_Rslt_Yn3%>";
	var Chk_Rslt_Yn4 = "<%=Chk_Rslt_Yn4%>";
	var Chk_Rslt_Yn5 = "<%=Chk_Rslt_Yn5%>";
	var Chk_Rslt_Yn6 = "<%=Chk_Rslt_Yn6%>";
	var Chk_Rslt_Yn7 = "<%=Chk_Rslt_Yn7%>";

	var ele = event.srcElement;
	var i = BoraScreen.getRowCnt(ele.id);
	//var e_file_yn = getValue("S2_E_FILE_YN");		
	var Detail_Gubun = getFieldValue("S2_DETAIL_GUBUN",i);
	
	//if (e_file_yn != "Y"){
		if ((Detail_Gubun == "A015")) {
//			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER1").readOnly = true;	
//			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER1").style.background = "#C0C0C0";
//			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO1").readOnly = true;
//			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO1").style.background = "#C0C0C0";
//			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE1").readOnly = true;
//			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE1").style.background = "#C0C0C0";
//			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE1").readOnly = true;
//			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE1").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT11").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT11").style.background = "#C0C0C0";
			
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER").readOnly = false;	
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_RATE").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_RATE").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_PROFIT").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_PROFIT").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_TOT").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_TOT").style.background = "#ffffff";

			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT1").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT1").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER").focus();
		} else {
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER").readOnly = true;	
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_RATE").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_RATE").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT1").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT1").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_PROFIT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_PROFIT").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_TOT").readOnly = true;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_TOT").style.background = "#C0C0C0";
			
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER1").readOnly = false;	
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER1").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO1").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_JUMINNO1").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE1").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_SDATE1").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE1").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_EDATE1").style.background = "#ffffff";
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT11").readOnly = false;
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_AMT11").style.background = "#ffffff";
			
			document.getElementById("S2_TROW" + i + "_HOUSE_DEDU_OWNER1").focus();

		}
	//}

	if (((Detail_Gubun == "A010") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A015") && (Chk_Rslt_Yn1 == "N")) || ((Detail_Gubun == "A020") && (Chk_Rslt_Yn2 == "N")) || ((Detail_Gubun == "A030") && (Chk_Rslt_Yn3 == "N")) || ((Detail_Gubun == "A040") && (Chk_Rslt_Yn3 == "N")) || ((Detail_Gubun == "A050") && (Chk_Rslt_Yn3 == "N"))) {
		alert("공제대상이 아닙니다. 주택자격확인서 내역을 확인하시기 바랍니다.");
		document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").value = "";
		document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").focus();
		return false;
	}
	
}
// 사업자등록번호 체크
function Regi_Check(Regi_Num) {

	var cdV = Regi_Num.replace("-","");
	var cdV = cdV.replace("-","");
	var calStr1 = "13713713", biVal = 0, tmpCal;
	var calLast = cdV.substring(9,10);
	
	if (cdV == "0000000000") {
		return false;	
	} else if (cdV == "000000000") { 
		return false;	
	}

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

function Houseinfo_Add(){
	//ur = "FD11_YearHouseDeduinfo.asp?Base_Year=<%=Base_Year%>&Emp_No=<%=Emp_No%>&Com_Code=<%=Com_Code%>";
	ur = "FD14026.asp?Base_Year=<%=Base_Year%>&Emp_No=<%=Emp_No%>&Com_Code=<%=Com_Code%>";
	open(ur,"Human_Add","width=1280,height=800,top=10,left=20,scrollbars=yes,center=yes,border=thin,help=no,status=yes,toolbar=no");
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
function AUTOHYPEN1(el) {
    var key = String.fromCharCode(event.keyCode), dotRelationship, allowDigit;
	if (escape(key) != "%08") {
		if (el.value.length == 6) {
			el.value = el.value + "-";
		}
	}
	return;
}
</script>
<%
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
	sDef = sDef & " SELECT	 ''				AS BORA_CONFIRM"
	sDef = sDef & "			,''					AS BORA_MODE	"
	sDef = sDef & "			,1					AS BORA_SER"
	sDef = sDef & "			,'"& COM_CODE &"'	AS COM_CODE"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YEAR"
	sDef = sDef & "			,'"& EMP_NO &"'		AS EMP_NO"
	sDef = sDef & "			, DBO.F_BEFORE_WORK_TB6006('"& COM_CODE &"', '"& BASE_YEAR &"', '"& EMP_NO &"', '주택자금')	AS RMK"	
	sDef = sDef & "			,'"& DISPLAY_OFFTYPE &"'		AS DISPLAY_OFFTYPE"
	
	'각 금액별 합계금액 보여줌 -이웅-
	'sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A060','A010','A050')		AS ETC_AMT	"		
	'sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A060','A020','A050')		AS NTS_AMT	"
	'sDef = sDef & "			,DBO.F_GET_NTS_AMT_PAYVIEW('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A060','A030','A050')		AS ERR_AMT	"	

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
%>
<body oncontextmenu='return false' ondragstart='return false' BGCOLOR="#FFFFFF" onLoad="initializeScreen();">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"EMP_NO",1)%>
<%=BoraGetTag(Rs,"DISPLAY_OFFTYPE",1)%>
</div>
<div CLASS="BUTTON_DIV">
<%	If Display_OffType = "N" AND PRINT_YN = "N" AND AGREEMENT_MT = "N" Then  %>
<table class="BORABUTTONTABLE">
	<TR>
		<TD ALIGN="RIGHT">
			<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick="javascript:beforeSendDataConfirm('c');" >
		</TD>
	</TR>
	<TR>
		<TD align="left">
			<font color="blue">※삭제 시에는 항목의 맨 앞에 "V" 체크 표기 되어야만 합니다.<br>									   
							  <!-- ※주택자금소득공제 등록은 본인에 한해서만 등록 할 수 있습니다.<br>-->
			</font>
			<font color="red">									   
							   <!--※주민번호가 공란인 자료는 본인 및 부양가족등록에 먼저 등록 하셔야 합니다.<br>
							   ※처리결과가 "오류" 및 "공백"인 금액은 소득공제신고서 출력 및 연말정산에 반영되지 않습니다. 오류내역을 확인하여 주시기 바랍니다.<br>									   									   
							   ※국세청 전자파일 가져오기로 저장하신 금액은 수정이 불가 합니다.<br>-->
							   <b>※주택임차차입금 공제적용 이자율 : 4%(2013.02.22이전)이상 , 3.4%(2013-02-23이후)이상</b><br>
		   </font>							
		</td>
	</TR>	
</table>
<%	
	Else 
		If Display_OffType = "Y" Then 
%>
<table class="BORABUTTONTABLE">
		<TR>
			<TD align="right"><Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' ></TD>
		</TR>		
		<TR>
			<TD align="left"><font color="blue">※서류제출기한이 마감되었습니다.</font></td>
		</TR>				
</table>
<%		
		ElseIf Print_YN = "Y" Then 
%>
<table class="BORABUTTONTABLE">
		<TR>
			<TD align="right"><Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' ></TD>
		</TR>				
		<TR>
			<TD align="left"><font color="blue">※이미 소득공제 신고서를 출력하셨습니다.</font></td>
		</TR>				
</table>
<%		
		ElseIf AGREEMENT_MT = "Y" Then 
%>
<table class="BORABUTTONTABLE">
	<TR>
		<TD align="right"><Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' ></TD>
	</TR>				
	<TR>
		<TD align="left"><font color="blue">※수기입력으로 등록하였습니다.</font></td>
	</TR>				
</TABLE>
<%		
		End if 
	End If   
%>
</div>
<br>
<!--<div align="center" ID="S1">
<TABLE CLASS="BORAWRITETABLE">
	<TR>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:11%"><%'=BoraGetLabel("ETC_AMT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:15%;TEXT-ALIGN:CENTER;"><%'=BoraGetTag(Rs,"ETC_AMT",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:13%"><%'=BoraGetLabel("NTS_AMT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:15%;TEXT-ALIGN:CENTER;"><%'=BoraGetTag(Rs,"NTS_AMT",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:16%"><%'=BoraGetLabel("ERR_AMT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:15%;TEXT-ALIGN:CENTER;"><%'=BoraGetTag(Rs,"ERR_AMT",1)%></TD>
	</TR>
	</TABLE>
</div><br>-->
<div align="center" ID="S2">
	<%
		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.COM_CODE															AS COM_CODE"
		sDef = sDef & "			,A.EMP_NO																AS EMP_NO"
		sDef = sDef & "			,A.BASE_YEAR															AS BASE_YEAR"
		sDef = sDef & "			,A.IDX																		AS IDX"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_OWNER,'')											AS HOUSE_DEDU_OWNER"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_JUMINNO,'')											AS HOUSE_DEDU_JUMINNO"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_SDATE,'')											AS HOUSE_DEDU_SDATE"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_EDATE,'')											AS HOUSE_DEDU_EDATE"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_RATE,0)											AS HOUSE_DEDU_RATE"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_AMT,0)											AS HOUSE_DEDU_AMT"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_PROFIT,0)											AS HOUSE_DEDU_PROFIT"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_TOT,0)											AS HOUSE_DEDU_TOT"

		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_OWNER1,'')											AS HOUSE_DEDU_OWNER1"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_JUMINNO1,'')										AS HOUSE_DEDU_JUMINNO1"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_SDATE1,'')											AS HOUSE_DEDU_SDATE1"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_EDATE1,'')											AS HOUSE_DEDU_EDATE1"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_ADDR,0)											AS HOUSE_DEDU_ADDR"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_AMT1,0)											AS HOUSE_DEDU_AMT1"
		sDef = sDef & "			,ISNULL(A.HOUSE_DEDU_AMT11,0)											AS HOUSE_DEDU_AMT11"
		
		'sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')												AS E_FILE_YN"
		'sDef = sDef & "			,ISNULL(A.APPLY_YN,'')												AS APPLY_YN	"

		If Display_OffType = "N" AND PRINT_YN = "N" Then		
			'sDef = sDef & "		,ISNULL(A.NTS_DATA_GUBUN,'')									AS NTS_DATA_GUBUN"
			sDef = sDef & "		,ISNULL(A.DETAIL_GUBUN,'')										AS DETAIL_GUBUN"
		ELSE
			'sDef = sDef & "		,COMMON.DBO.F_FINDCODE('AAAA','132',A.NTS_DATA_GUBUN) 					AS NTS_DATA_GUBUN"
			sDef = sDef & "		,COMMON.DBO.F_FINDCODE('AAAA','213',ISNULL(A.DETAIL_GUBUN,''))		AS DETAIL_GUBUN"
		END IF
		
		sDef = sDef & " FROM	TB6803 A"
		sDef = sDef & " WHERE	1 = 1"
		sDef = sDef & "	AND 	A.COM_CODE = '"& COM_CODE &"' "
		sDef = sDef & "	AND 	A.EMP_NO = '"& EMP_NO &"'	 "
		sDef = sDef & "	AND 	A.BASE_YEAR = '"& BASE_YEAR &"' "
'		sDef = sDef & "	AND 	ISNULL(A.DATA_GUBUN,'') = 'A050' "
		
		'sDef = sDef & "	ORDER BY A.E_FILE_YN"
		'sDef = sDef & "			,A.APPLY_YN"
		'sDef = sDef & "			,A.TAX_DEDU_NUM"

		If Display_OffType = "N" AND PRINT_YN = "N" Then
			call BoraDetailSheetGen	(sDef, BoraInit, 30, 2)    
		ELSE
			call BoraLISTSheet(sDef, BoraInit, 10, 2)
		END IF
	%>
</div>
<BR>
<%	If Display_OffType = "N" AND PRINT_YN = "N" AND AGREEMENT_MT = "N" Then  %>
<BR>
<div CLASS="BUTTON_DIV">
	<table class="BORABUTTONTABLE">
		<TR>
			<TD align="right">
<%'	If HOUSE_DEDU_ITEM11 = "Y" or  HOUSE_DEDU_ITEM12 = "Y"  or  HOUSE_DEDU_ITEM13 = "Y" Then  %>
				<!--<Input type="button" HIDEFOCUS="true" tabindex=9999 value="메인정보입력" id=SEARCH_BTN	class="SAVE_BTN" name=SAVE_BTN2 Onclick="javascript:Houseinfo_Add();">-->
<%'else%>
				<!--<Input type="button" HIDEFOCUS="true" tabindex=9999 value="추가정보 입력" id=SEARCH_BTN	class="SAVE_BTN" name=SAVE_BTN2 Onclick="javascript:alert('주택자격확인서에 체크항목이 없습니다.');">-->
<%'End if%>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:beforeSendDataConfirm();' >
			</TD>
		</TR>
	</TABLE>
</div>	
<%	END IF %>
<BR>
<div align="left" ID="S1">
<TABLE border=0>
	<TR>
		<TD  style="font-size:13px;font-weight:bold;color:blue"><%'=BoraGetTag(Rs,"RMK",1)%></TD>
	</TR>
</TABLE>
</div>	
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>


