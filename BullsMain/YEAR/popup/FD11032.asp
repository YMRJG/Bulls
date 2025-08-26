<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<%
	DIM COM_CODE	,BASE_YEAR	,EMP_NO		,CALCU_YN		,Mid_Calcu_YN

	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF
%>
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
function getSexFromJuminNo(JuminNo){
/*
주민등록번호에서 성별 가져오기
*/

	var JuminNo2 = JuminNo.substring(7,8);
	//alert(JuminNo2);
	if ( JuminNo2 == "1" || JuminNo2 == "3" || JuminNo2 == "5" || JuminNo2 == "7" ) {
			return "Man";
	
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
	
	// 부녀자공제는 여자일 경우만
	if ( getValue("S1_WOMAN") == "Y" &&  getSexFromJuminNo(getValue("S1_SELF_JUMIN_NO")) == "Man" ) {
		alert("부녀자공제는 본인이 여자일 경우만 설정할 수 있습니다.");
		return false;
	}
	

	var upcnt = 0;
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);


		if(conf=="Y"){
			var jno = getFieldValue("S2_JUMIN_NO",i);
			var relation = getFieldValue("S2_RELATION",i);
			var basic = getFieldValue("S2_BASIC",i);
			var baby = getFieldValue("S2_BABY",i);
			var Handi =	 getFieldValue("S2_HANDI",i);

			if(getFieldValue("S2_BORA_MODE",i) == "INS"||getFieldValue("S2_BORA_MODE",i) == "UPD"){
				upcnt = upcnt + 1
			}	

			if(Jumin_Check(jno)){
			}else{
				alert("주민번호가 잘못되었습니다");		
				document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
				return false;			
			}
			
			// 만21세이상 자녀 일경우 기본공제여부 체크, 단 장애인 체크시 허용
			if ((relation == "4" || relation == "A021") && getAgeFromJuminNo(jno) > 20 && basic == "Y" && Handi == "N" ) {
				//alert(getAgeFromJuminNo(jno));
				alert("자녀의 경우 기본공제 설정은 20세 이하여야 합니다.");		
				document.getElementById("S2_TROW" + i + "_BABY").focus();		
				return false;
			}
			
			// 남자 만21세이상 만60세이하 여자 만21세이상 만55세이하 형제자매 일경우 기본공제여부 체크, 단 장애인 체크시 허용
			if ( ( relation == "5" || relation == "A025" || relation == "A029" || relation == "A033" || relation == "A037") && ((getSexFromJuminNo(jno) == "Man" && getAgeFromJuminNo(jno) > 20 && getAgeFromJuminNo(jno) < 60) || (getSexFromJuminNo(jno) == "Woman" && getAgeFromJuminNo(jno) > 20 && getAgeFromJuminNo(jno) < 55)) && basic == "Y" && Handi == "N" ) {
				//alert(getAgeFromJuminNo(jno));
				alert("형제자매의 경우 기본공제 설정은 \n남자일 경우 20세 이하 60세 이상 \n여자일 경우 20세 이하 55세 이상 \n이여야 합니다.");		
				document.getElementById("S2_TROW" + i + "_BASIC").focus();		
				return false;
			}
			
			// (만)7세이상 자녀 일경우 자녀양육비여부 체크
			if ( (relation == "4" || relation == "A021") && getAgeFromJuminNo(jno) > 6 && baby == "Y" ) {
				//alert(getAgeFromJuminNo(jno));
				alert("자녀의 경우 자녀양육비 설정은 6세 이하여야 합니다.");		
				document.getElementById("S2_TROW" + i + "_BABY").focus();		
				return false;
			}


			// 가족관계가 자녀가 아닌경우 자녀양육비 가 체크되면 안됨.
			if ( relation != "4" && relation != "A021" && baby == "Y" ) {
				alert("자녀양육비는 직계비속만 설정할 수 있습니다.");
				document.getElementById("S2_TROW" + i + "_BABY").focus();
				return false;
			}
			
			
		}
	}
	
	if (getValue("S1_BORA_CONFIRM") == "Y" && getValue("S1_BORA_MODE")=="INS"){
		UpdateMaster();
		meUnload();
	}
	
	if (upcnt == 0){
		return false;
	}
	return true;
	
}
function afterDeleteData(){
	meUnload();
	SearchData();
	return true;
}
function afterSendData(){
	meUnload();
	SearchData();
	return true;
}

function UpdateMaster(){
	var BoraData = new DataDictionary("G_FD11002_1");
	BoraData.sheet = "1";
	BoraData.controltype = "E";

//	var BaseYear = getValue("S1_BASE_YEAR")	;
	BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));		
	BoraData.addPara("HANDI",getValue("S1_HANDI"));		
	BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
	BoraData.addPara("WOMAN",getValue("S1_WOMAN"));
	BoraData.addPara("WORKER","<%=BORAUSERID%>");	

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

		opener.form.action=ActionUrl;
		opener.form.submit();
}
</script>

<%	


	EMP_NO =BoraGetValue(BoraInit, "EMP_NO") 	

	If Emp_No = "" Then 
		EMP_NO =Request("EMP_NO") 	
	End If 

	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR") 	
	IF BASE_YEAR = "" THEN
		BASE_YEAR = REQUEST("BASE_YEAR")
	END IF

	IF BASE_YEAR = "" THEN
		BASE_YEAR = "2007"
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

	sDef = ""                              
	sDef = sDef & " SELECT	''										AS BORA_CONFIRM"
	sDef = sDef & "			,''										AS BORA_MODE"
	sDef = sDef & "			,1										AS BORA_SER"
	sDef = sDef & "			,A.COM_CODE								AS COM_CODE"
	sDef = sDef & "			,A.EMP_NO								AS EMP_NO "
	sDef = sDef & "			,'"& BASE_YEAR &"'						AS BASE_YEAR"
	sDef = sDef & "			,'본인'									AS SELF_RELATION "
	sDef = sDef & "			,A.K_NAME								AS SELF_K_NAME"
	sDef = sDef & "			,A.JUMIN_NO1 + '-' + A.JUMIN_NO2		AS SELF_JUMIN_NO"
	sDef = sDef & "			,ISNULL(A.HANDICAP_TYPE,'N')			AS HANDI"
	sDef = sDef & "			,ISNULL(B.WOMAN,'N')					AS WOMAN"
	sDef = sDef & "			,ISNULL(A.ADDRESS,'')					AS ADDRESS"
	sDef = sDef & "	FROM 	TB1001 A"
	sDef = sDef & "			LEFT OUTER JOIN TB2001 B"
	sDef = sDef & "		ON	A.COM_CODE = B.COM_CODE "
	sDef = sDef & "		AND	A.EMP_NO = B.EMP_NO "
	sDef = sDef & "	WHERE	1 =1 "
	sDef = sDef & "		AND A.COM_CODE ='"& Com_Code &"'"
	sDef = sDef & "		AND A.EMP_NO ='"& Emp_No &"'"
	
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
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("HANDI",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"HANDI",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("WOMAN",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%;TEXT-ALIGN:CENTER;"><%=BoraGetTag(Rs,"WOMAN",1)%></TD>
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
		sDef = ""
		sDef = sDef & " SELECT	 A.COM_CODE "
		sDef = sDef & " 		,A.BASE_YEAR "
		sDef = sDef & " 		,A.NUM "
		sDef = sDef & " 		,A.EMP_NO "
		sDef = sDef & " 		,A.RELATION "
		sDef = sDef & " 		,COMMON.DBO.F_FINDCODE('AAAA','135',A.RELATION) AS RELATION_NAME "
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
		sDef = sDef & " 		,A.CHILDBIRTH_YN"				
		sDef = sDef & " FROM	TB6004 A	"
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
		sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'"
		IF COM_CODE = "Y024" THEN
			sDef = sDef & "		and (A.Relation <> 'A00001' OR A.RELATION IS NULL)"
		ELSE
			sDef = sDef & "		and (A.Relation <> Case When Len(Isnull(A.Relation,'')) = 1 Then '0' Else 'A000' End OR A.RELATION IS NULL)"
		END IF
		sDef = sDef & "	ORDER BY "
		sDef = sDef & "			A.RELATION "

		call BoraDetailSheetGen	(sDef, BoraInit, -1, 2)    

%>
</div>
</td></tr></table>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>


