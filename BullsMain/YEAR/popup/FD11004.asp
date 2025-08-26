<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>부양가족등록</title>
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
			if(i!=j && Jumin1==Jumin2){
				document.getElementById("S2_TROW" + j + "_JUMIN_NO").focus();	
				return false;
			}
				
		}
	}
	return true;	
}
function beforeSendData(){
	if(!chkJumin()){
		alert("주민번호가 중복되었습니다.!!");
		return false;
	}

	if (getValue("S1_BORA_CONFIRM") == "Y" && getValue("S1_BORA_MODE")=="INS"){
		UpdateMaster();
		meUnload();
	} 

	var upcnt = 0;
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);


		if(conf=="Y"){
			var jno = getFieldValue("S2_JUMIN_NO",i);

			if(getFieldValue("S2_BORA_MODE",i) == "INS"||getFieldValue("S2_BORA_MODE",i) == "UPD"){
				upcnt = upcnt + 1
			}	

			if(Jumin_Check(jno)){
			}else{
				alert("주민번호가 잘못되었습니다");		
				document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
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
	SearchData();
	meUnload();
	return true;
}
function afterSendData(){
	SearchData();
	meUnload();
	return true;
}

function UpdateMaster(){
	var BoraData = new DataDictionary("G_FD11002_1");
	BoraData.sheet = "1";
	BoraData.controltype = "E";

	BoraData.addPara("HANDI",getValue("S1_HANDI"));		
	BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
	BoraData.addPara("WOMAN",getValue("S1_WOMAN"));
	BoraData.addPara("WORKER","<%=BORAUSERID%>");	

	var DataValue = SelectData(BoraData);

	alert("저장되었습니다.");
	
	setValue("S1_BORA_CONFIRM","");
	setValue("S1_BORA_MODE","");	
}    
   
//주민번호 체크
function Jumin_Check(Jumin_No){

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

		opener.sform.action=ActionUrl;
		opener.sform.submit();
}
</script>

<%	
	DIM COM_CODE	,BASE_YEAR	,EMP_NO		,CALCU_YN		,Mid_Calcu_YN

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
		BASE_YEAR = "2005"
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
	Dim K_NAME,JUMIN_NO
	K_NAME =BoraGetValue(BoraInit, "SELF_K_NAME") 	
	if K_NAME="" then
		K_NAME = Request("K_NAME")
	end if
	JUMIN_NO = replace(BoraGetValue(BoraInit, "SELF_JUMIN_NO"),"-","")
	if JUMIN_NO = "" then
		JUMIN_NO = replace(Request("JUMIN_NO"),"-","")
	end if
	EMP_NO = JUMIN_NO
	Dim J1,J2
	J1 = Left(JUMIN_NO,6)
	J2 = Right(JUMIN_NO,7)
	sDef = ""                              
	sDef = sDef & " SELECT	''										AS BORA_CONFIRM"
	sDef = sDef & "			,''										AS BORA_MODE"
	sDef = sDef & "			,1										AS BORA_SER"
	sDef = sDef & "			,'"& COM_CODE &"'								AS COM_CODE"
	sDef = sDef & "			,'"& JUMIN_NO &"'								AS EMP_NO "
	sDef = sDef & "			,'"& BASE_YEAR &"'						AS BASE_YEAR"
	sDef = sDef & "			,'본인'									AS SELF_RELATION "
	sDef = sDef & "			,'"& K_NAME &"'								AS SELF_K_NAME"
	sDef = sDef & "			,'"& J1 + "-" + J2 &"'		AS SELF_JUMIN_NO"

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

%>
<BODY BGCOLOR="#FFFFFF" onload="initializeScreen();">
<table align="center"><tr><td align="right">
	<div CLASS="BUTTON_DIV">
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
	</div>
</td></tr><tr><td>
<div align="center" ID="S1">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"EMP_NO",1)%>
<TABLE CLASS="BORAWRITETABLE">
	<TR>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("SELF_RELATION",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"SELF_RELATION",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("SELF_K_NAME",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"SELF_K_NAME",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("SELF_JUMIN_NO",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"SELF_JUMIN_NO",1)%></TD>
	</TR>
</TABLE>
</div>
<br>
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
		sDef = sDef & " 		,A.JUMIN_NO "
		sDef = sDef & " 		,A.ADDRESS "
		sDef = sDef & " 		,A.BASIC "
		sDef = sDef & " 		,A.HANDI "
		sDef = sDef & " 		,A.WOMAN "
		sDef = sDef & "			,A.FOREIGNER "
		sDef = sDef & " 		,A.BABY"
		sDef = sDef & " 		,A.INSURANCE_YN"
		sDef = sDef & " 		,A.CREDIT_YN"
		sDef = sDef & " 		,A.MEDI_YN"		
		sDef = sDef & " 		,A.EDU_YN"
		sDef = sDef & " FROM	TB6004 A	"
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
		sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'"
		sDef = sDef & "	ORDER BY "
		sDef = sDef & "			A.RELATION "

		call BoraDetailSheetGen	(sDef, BoraInit, 31, 2)    

%>
</div>
</td></tr></table>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>


