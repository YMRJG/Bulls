<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<html>
<head>
<title>종전근무지 이월기부금 공제등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript">


/******* 자료사전 *******/
function dataViewerSet(fieldName)
{
		if(fieldName == "S1_REGI_NO"){
			var BoraData = new DataDictionary("D_TB6043_2");
			
			BoraData.addPara("EMP_NO", getValue("S1_EMP_NO"));
			BoraData.addPara("BASE_YEAR", getValue("S1_BASE_YEAR"));			

			BoraData.addMapping("S1_COM_NAME", "COM_NAME");
			BoraData.addMapping("S1_REGI_NO", "REGI_NO");
			BoraData.addMapping("S1_SER", "SER");

			BoraData.addCurrentField("OLD_CUST_NAME");
			BoraData.addSecondField("OLD_CUST_CODE");

			BoraData.addSheetWidth("400");
			BoraData.addSheetHeight("650");
			return BoraData;
		}
}

function beforeSearchData(){
	return true;
}

function beforeSendData(){

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
//	var ser = getFieldValue("S1_SER",1);	
//	if (ser == "0") {
//		alert("종전근무지를 선택하신후 등록하시기 바랍니다.")
//		return false;			
//	} 	
	
	
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);
		
		var DONATION_AMT = delComma(getFieldValue("S2_DONATION_AMT",i));
		var BEF_DEDU_AMT = delComma(getFieldValue("S2_BEF_DEDU_AMT",i));
		var DEDU_AMT = delComma(getFieldValue("S2_DEDU_AMT",i));
		var EXTINCTION_AMT = delComma(getFieldValue("S2_EXTINCTION_AMT",i));
		var TRANSFER_AMT = delComma(getFieldValue("S2_TRANSFER_AMT",i));

		if (DONATION_AMT < 0) {
		alert("기부금액은 마이너스를 입력할 수 없습니다");
   	document.getElementById("S2_TROW" + i + "_DONATION_AMT").focus();		
   	return;
		}
		
		if (BEF_DEDU_AMT < 0) {
		alert("전년까지 공제된 금액은 마이너스를 입력할 수 없습니다");
   	document.getElementById("S2_TROW" + i + "_BEF_DEDU_AMT").focus();		
   	return;
		}
		
		if (DEDU_AMT < 0) {
		alert("해당년도 공제금액은 마이너스를 입력할 수 없습니다");
   	document.getElementById("S2_TROW" + i + "_DEDU_AMT").focus();		
   	return;
		}
		
		if (EXTINCTION_AMT < 0) {
		alert("해당년도 소멸금액은 마이너스를 입력할 수 없습니다");
   	document.getElementById("S2_TROW" + i + "_EXTINCTION_AMT").focus();		
   	return;
		}
		
		if (TRANSFER_AMT < 0) {
		alert("해당년도 이월금액은 마이너스를 입력할 수 없습니다");
   	document.getElementById("S2_TROW" + i + "_TRANSFER_AMT").focus();		
   	return;
		}
		
	}	
	return true;
}
	
function afterDeleteData(){
	//meUnload();
	SearchData();
	return true;
}
function afterSendData(){
	//meUnload();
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

//function meUnload(){
//		var openerPage = opener.location;
//		var openerPageStr = openerPage.toString();
//		var openerPageDim = openerPageStr.split("/");
//		var openerPageName = openerPageDim[openerPageDim.length-1].split("?");
//
//		var ActionUrl = openerPageName[0].toUpperCase();	
//		var ActionUrl = ActionUrl.replace(".ASP","_PROC.ASP");	
//		var ActionUrl = ActionUrl.replace(".HTML","_PROC.HTML");
//		
//		ActionUrl = ActionUrl + "?Open_Ref=human"
//
//		opener.form.action=ActionUrl;
//		opener.form.submit();
//}

function delComma(Amt){

	while(Amt.indexOf(",")!=-1){ 
			Amt= Amt.replace(",",""); 
	}
	
	return Amt;
}

function afterinitializeScreen(){

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	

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
			document.getElementById("S2_TROW"+"1"+"_DONATION_YEAR").focus();
		}else{
			document.getElementById("S2_TROW"+RowCnt_focus+"_DONATION_YEAR").focus();
		}
	}else{
		return;
	}

}

function afterRowInsert() {

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
}

//주민번호 체크
function Jumin_Check(Jumin_No){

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
	return true; 
}

// 공제대상금액 자동계산 함수(공제대상금액 = 기부금액-전년까지 공제된 금액)
function DONATION_CALCULATE(){
	

	var RowCnt = getCurrentRowCnt(2);
	var DONATION_AMT = delComma(getFieldValue("S2_DONATION_AMT",RowCnt));		 
	var BEF_DEDU_AMT = delComma(getFieldValue("S2_BEF_DEDU_AMT",RowCnt));		 
	var DONATION_DEDU_AMT = delComma(getFieldValue("S2_DONATION_DEDU_AMT",RowCnt));	
	
	if ( DONATION_AMT == "" ) DONATION_AMT = "0";		 						
	if ( BEF_DEDU_AMT == "" ) BEF_DEDU_AMT = "0";	
	if ( DONATION_DEDU_AMT == "" ) DONATION_DEDU_AMT = "0";			
		
	setFieldValue("S2_DONATION_DEDU_AMT",RowCnt,(eval(DONATION_AMT) - eval(BEF_DEDU_AMT))) 
	
		

}

// 년도 체크
function DONATION_YEAR_CHECK(){
	

	//alert("AA");
	var RowCnt = getCurrentRowCnt(2);
	var DONATION_YEAR = getFieldValue("S2_DONATION_YEAR",RowCnt);
	if (DONATION_YEAR > "2013")
	{
	alert("2014년 기부금은 기초자료등록 기부금공제 화면에서 입력하시기 바랍니다.");
	return false;
	}
	//setFieldValue("S2_DONATION_YEAR",RowCnt,"");
	//alert(DONATION_YEAR);
	
		

}


function Get_Data(){

	if (confirm("전년도 공제내역을 가져 오실 경우 입력된 데이터는 모두 삭제 됩니다.\n진행하시겠습니까?")) {
		var BoraData = new DataDictionary("G_FD11189_1");
		BoraData.sheet = "1";
		BoraData.controltype = "E";
	
		BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));
		BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));
		BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));		
		BoraData.addPara("USER_ID","<%=Session("User_ID")%>");		
	
		var DataValue = SelectData(BoraData);
		alert("처리되었습니다.");
		SearchData();
	}
	
}


function SEARCHDATA(){

		SearchData();
}


function SER_COPY(){
	

	//var RowCnt = getCurrentRowCnt(2);
	//var SER = getValue("S1_SER");		 
		
	//setFieldValue("S2_SER",RowCnt,SER) 

}

</script>
<%	
	
	DIM COM_CODE	,BASE_YEAR	,EMP_NO		,SEARCH_GUBUN
	DIM COM_NAME	,REGI_NO	,DATA_TYPE, DISPLAY_OFFTYPE	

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
	END IF

	SEARCH_GUBUN =BoraGetValue(BoraInit, "SEARCH_GUBUN") 	
	IF SEARCH_GUBUN = "" THEN
		SEARCH_GUBUN = REQUEST("SEARCH_GUBUN")
	END IF
	IF SEARCH_GUBUN = "" THEN
		SEARCH_GUBUN = "A001"
	END IF
	
	COM_NAME = BoraGetValue(BoraInit, "COM_NAME")
	IF COM_NAME = "" THEN
			COM_NAME = REQUEST("COM_NAME")
	END IF

	REGI_NO = BoraGetValue(BoraInit, "REGI_NO")
	IF REGI_NO = "" THEN
		REGI_NO = REQUEST("REGI_NO")
	END IF
	
	DATA_TYPE = BoraGetValue(BoraInit, "DATA_TYPE")
	IF DATA_TYPE = "" THEN
		DATA_TYPE = REQUEST("DATA_TYPE")
	END IF
	
	
	
	sDef = ""
	sDef = sDef & " SELECT 	 CASE WHEN REPLACE(ISNULL(B.SUBMIT_TERM,''),' ' ,'') = '' THEN 'Y'"
	sDef = sDef & "				  Else  (CASE WHEN B.SUBMIT_TERM < CONVERT(VARCHAR(10),GETDATE(),120) THEN 'Y' ELSE 'N' END) END  AS DISPLAY_OFFTYPE "
	sDef = sDef & "			,A.PRINT_YN "
	sDef = sDef & " FROM 	TB6006 A "
	sDef = sDef & " 		INNER JOIN ASP_COMMON.DBO.TB7001 B "
	sDef = sDef & " 	ON	A.COM_CODE = B.COM_CODE "
	sDef = sDef & " WHERE 	1=1 "
	sDef = sDef & "		AND	A.COM_CODE = '" & Com_Code & "'"
	sDef = sDef & "		AND	A.EMP_NO = '"& Emp_No &"'"
	sDef = sDef & "		AND	A.BASE_YEAR = '"& Base_Year &"'"
	
	Set Rs = DbCon.Execute(sDef)

	If Not (Rs.EOF and Rs.BOF) Then
		DISPLAY_OFFTYPE = Rs("DISPLAY_OFFTYPE")
	Else
		DISPLAY_OFFTYPE = "Y"
	End If
	
	Rs.Close 	
	

	sDef = ""                              
	sDef = sDef & " SELECT	 ''					AS BORA_CONFIRM		"
	sDef = sDef & "			,''					AS BORA_MODE		"
	sDef = sDef & "			,1					AS BORA_SER			"
	sDef = sDef & "			,'"& COM_CODE &"'	AS COM_CODE			"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YEAR		"
	sDef = sDef & "			,'"& EMP_NO &"'		AS EMP_NO			"
	sDef = sDef & "			,'"& SEARCH_GUBUN &"'	AS SEARCH_GUBUN "
	
	sDef = sDef & "			,'"& COM_NAME &"'	AS COM_NAME	"
	sDef = sDef & "			,'"& REGI_NO &"'	AS REGI_NO	"
	sDef = sDef & "			,'"& DATA_TYPE &"'	AS DATA_TYPE	"

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly


%>
<body oncontextmenu='return false' ondragstart='return false' onselectstart='return false' BGCOLOR="#FFFFFF" onLoad="initializeScreen();">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
<%=BoraGetTag(Rs,"EMP_NO",1)%>
<%=BoraGetTag(Rs,"SEARCH_GUBUN",1)%>
<%=BoraGetTag(Rs,"DATA_TYPE",1)%>
			

</div>
<div CLASS="BUTTON_DIV" ID="S1">
<table width=100%>
	<TR>
<!--		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("COM_NAME",1)%><%=BoraGetTag(Rs,"COM_NAME",1)%><%=BoraGetTag(Rs,"REGI_NO",1)%></TD> -->
		<TD ALIGN="LEFT" style="BACKGROUND-COLOR: #C6D9ED" >
			<B><%="종전근무지"%></B><%=BoraGetTag(Rs,"REGI_NO",1)%><%=BoraGetTag(Rs,"COM_NAME",1)%>
			<!--<input type="button" value="전년도 공제내역 가져오기" Onclick="javascript:Get_Data();"> -->
		</TD>
		<TD ALIGN="RIGHT" style="BACKGROUND-COLOR: #C6D9ED">		
			<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">	
			<% If Display_OffType = "N" then %>		
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
			<% End If %>
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
		</TD>
	</TR>
	<TR>
		<TD align="left" colspan ="2">
			<font color="blue">※삭제 시에는 항목의 맨 앞에 "V" 체크 표기 되어야만 합니다.<br>									   
							  <!-- ※이월기부금 공제 등록은 본인에 한해서만 등록 할 수 있습니다.<br>-->
							   ※종전근무지를 입력하고 조회후 등록하시기 바랍니다.<br>
							   ※종전 근무지에서 발급 받은 "기부금명세서(4.기부금 조정명세 란 금액)" 내역을 입력합니다.<br>							   
		   </font>		
		</td>
	</TR>
</div>
<br>
<div align="center" ID="S1">

</div><br>
<div align="center" ID="S2">
	<%	
		
			sDef = ""
			sDef = sDef & " SELECT"
			sDef = sDef & "			 A.COM_CODE									AS COM_CODE				"
			sDef = sDef & "			,A.EMP_NO									AS EMP_NO				"
			sDef = sDef & "			,A.BASE_YEAR								AS BASE_YEAR			"
			sDef = sDef & "			,A.DATA_TYPE								AS DATA_TYPE			"
			sDef = sDef & "			,A.DONATION_TYPE							AS DONATION_TYPE		"		
			sDef = sDef & "			,A.DONATION_YEAR							AS DONATION_YEAR		"
			sDef = sDef & "			,ISNULL(A.DONATION_AMT,0)					AS DONATION_AMT			"
			sDef = sDef & "			,ISNULL(A.BEF_DEDU_AMT,0)					AS BEF_DEDU_AMT			"							
			sDef = sDef & "			,ISNULL(A.DONATION_DEDU_AMT,0)				AS DONATION_DEDU_AMT	"		
			
			sDef = sDef & "			,ISNULL(A.DEDU_AMT,0)						AS DEDU_AMT	"	
			sDef = sDef & "			,ISNULL(A.EXTINCTION_AMT,0)					AS EXTINCTION_AMT	"	
			sDef = sDef & "			,ISNULL(A.TRANSFER_AMT,0)					AS TRANSFER_AMT	"		
	
			sDef = sDef & " FROM	TB6039 A							"
			
			sDef = sDef & " WHERE										"	
			sDef = sDef & "			1 = 1								"
			sDef = sDef & "			AND A.COM_CODE = '"& COM_CODE &"'	"
			sDef = sDef & "			AND A.EMP_NO = '"& EMP_NO &"'"
			sDef = sDef & "			AND A.BASE_YEAR = '"& BASE_YEAR &"'	"

			sDef = sDef & "	ORDER BY A.DONATION_YEAR					"
			
		call BoraDetailSheetGen	(sDef, BoraInit, 30, 2)    

	%>
</div>
<BR>
<div CLASS="BUTTON_DIV">
	<table width=100%>
		<TR>
			<TD align="right">
				<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
				<% If Display_OffType = "N" then %>	
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="행추가" id=ADDROW_BTN class="ADDROW_BTN" name=ADDROW_BTN ACCESSKEY="A" Onclick="BoraTable.RowInsert(2);">
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();'>
				<% End If %>
				<Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' >
			</TD>
		</TR>
	</TABLE>
</div>	
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>
