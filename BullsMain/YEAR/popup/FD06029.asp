<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>이월기부금 공제등록</title>
<link href="basic.css" rel="stylesheet" type="text/css">
<link href="/css/style.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript">
/******* 자료사전 *******/
function dataViewerSet(fieldName){
	if(fieldName == "S1_EMP_NO"){ 
		var BoraData = new DataDictionary("D_TB1001_13");

		BoraData.addMapping("S1_EMP_NO", "EMP_NO");
		BoraData.addMapping("S1_K_NAME", "K_NAME");

		BoraData.addCurrentField("EMP_NO");
		BoraData.addSecondField("K_NAME");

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
	
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		var mode = getFieldValue("S2_BORA_MODE",i);		

		if(conf=="Y"){		
//			if (jumin == "") {
//				alert("대상자 주민등록 번호는 필수 입력 사항 입니다.")
//				document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
//				return false;			
//			} 
//			
//			if(Jumin_Check(jumin)){
//			}else{
//				alert("주민번호가 잘못되었습니다");		
//				document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
//				return false;			
//			}
		}	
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
	var ActionUrl = ActionUrl.replace(".ASP","_PROC.ASP");	
	var ActionUrl = ActionUrl.replace(".HTML","_PROC.HTML");
	
	ActionUrl = ActionUrl + "?Open_Ref=human"

	opener.form.action=ActionUrl;
	opener.form.submit();
}

function delComma(Amt){
	while(Amt.indexOf(",")!=-1){ 
		Amt= Amt.replace(",",""); 
	}
	
	return Amt;
}

function dataExcel2(no){
	if(no == "1"){
		var BoraData = new DataDictionary("P_FD06029_A001"); /* 출력물 호출하는 프로시저 명 */
		BoraData.addRpx("FD06029"); /* 프로그램 명 */
		BoraData.addSheet("20");

		BoraData.addParaValue(getSendValue("S1_COM_CODE"));						
		BoraData.addParaValue(getSendValue("S1_BASE_YEAR"));			
		BoraData.addParaValue(getSendValue("S1_EMP_NO"));					
		BoraData.addParaValue(getSendValue("S1_DONATION_TYPE"));	
		//BoraData.addParaValue("'<%=BoraUserId%>'");
		//BoraData.addParaValue("'<%=Session("User_Gubun")%>'");

		return BoraData;
	}
}

//function afterinitializeScreen(){
//	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");	

//화면에서 디폴트로 5행(RowCnt_basic)의 입력행을 만들어 준다.
//	var RowCnt_basic = 5;
//	var RowCnt = getCurrentRowCnt(2);
//	var RowCnt2 = RowCnt_basic - parseInt(RowCnt);
//	var RowCnt_focus = parseInt(RowCnt) + 1;

//	if (RowCnt < RowCnt_basic) {	
//		for(var kk = 1; kk <= RowCnt2; kk++) {
//			BoraTable.RowInsert(2);
//		}

//		if(RowCnt == 1){
//			document.getElementById("S2_TROW"+"1"+"_DONATION_AMT").focus();
//		}else{
//			document.getElementById("S2_TROW"+RowCnt_focus+"_DONATION_AMT").focus();
//		}
//	}else{
//		return;
//	}

//}

function afterRowInsert() {
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");	
}
</script>
<%		
	DIM COM_CODE	,BASE_YEAR	,EMP_NO		,SEARCH_GUBUN
	DIM	K_NAME		,DONATION_TYPE		

	COM_CODE = BORACOMCODE

	IF COM_CODE = "" THEN 
		COM_CODE = BoraGetValue(BoraInit, "COM_CODE")
	END IF

	EMP_NO =BoraGetValue(BoraInit, "EMP_NO") 	

	If Emp_No = "" Then 
		EMP_NO =REQUEST("EMP_NO") 	
	End If 

	
	
	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR") 	

	If BASE_YEAR = "" Then 
		BASE_YEAR =REQUEST("BASE_YEAR") 	
	End If 

	SEARCH_GUBUN =BoraGetValue(BoraInit, "SEARCH_GUBUN") 	

	IF SEARCH_GUBUN = "" THEN
		SEARCH_GUBUN = REQUEST("SEARCH_GUBUN")
	END If
	
	IF SEARCH_GUBUN = "" THEN
		SEARCH_GUBUN = "A001"
	END IF
	
	K_NAME =BoraGetValue(BoraInit, "K_NAME") 
	
	If K_NAME = "" Then 
		K_NAME =REQUEST("K_NAME") 	
	End If 	
	
	DONATION_TYPE =BoraGetValue(BoraInit, "DONATION_TYPE") 	

	If DONATION_TYPE = "" Then 
		DONATION_TYPE =REQUEST("DONATION_TYPE") 	
	End If 		
	
	sDef = ""                              
	sDef = sDef & " SELECT	 ''					AS BORA_CONFIRM		"
	sDef = sDef & "			,''					AS BORA_MODE		"
	sDef = sDef & "			,1					AS BORA_SER			"
	sDef = sDef & "			,'"& COM_CODE &"'	AS COM_CODE			"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YEAR		"
	sDef = sDef & "			,'"& EMP_NO &"'		AS EMP_NO			"
	sDef = sDef & "			,'"& SEARCH_GUBUN &"'	AS SEARCH_GUBUN "	
	sDef = sDef & "			,'"& K_NAME &"'		AS K_NAME			"	
	sDef = sDef & "			,'"& DONATION_TYPE &"'		AS DONATION_TYPE			"		

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
%>
<BODY BGCOLOR="#FFFFFF" onLoad="initializeScreen();">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"SEARCH_GUBUN",1)%>
</div>
<div id="wrap">
			<!-- 위치 시작 -->
		    <table width="100%" border="0" cellpadding="0" cellspacing="0">
				<tr>
		        	<td height=30> 연말정산> <b>이월기부금 명세서</b></td>
		        </tr>
			</table>
<br>
<div CLASS="BUTTON_DIV11">
<TABLE align='left' border='1' style='border-collapse: collapse;padding:1;' width=100% bordercolor='#C3C3C3' cellpadding='0' cellspacing='0'>
	<TR>
		<TD style="BACKGROUND-COLOR: #c4c4c4;width:10%;FONT-SIZE: 9pt;FONT-FAMILY: Verdana;COLOR:#000000;text-align:center"><%=BoraGetLabel("BASE_YEAR",1)%></TD>
		<TD style="BACKGROUND-COLOR: #ffffff;width:10%;FONT-SIZE: 9pt;FONT-FAMILY: Verdana;COLOR:#000000;"><%=BoraGetTag(Rs,"BASE_YEAR",1)%></TD>
		<TD style="BACKGROUND-COLOR: #c4c4c4;width:10%;FONT-SIZE: 9pt;FONT-FAMILY: Verdana;COLOR:#000000;text-align:center"><%=BoraGetLabel("EMP_NO",1)%></TD>
		<TD style="BACKGROUND-COLOR: #ffffff;width:10%;FONT-SIZE: 9pt;FONT-FAMILY: Verdana;COLOR:#000000;"><%=BoraGetTag(Rs,"EMP_NO",1)%></TD>
		<TD style="BACKGROUND-COLOR: #ffffff;width:10%;FONT-SIZE: 9pt;FONT-FAMILY: Verdana;COLOR:#000000;"><%=BoraGetTag(Rs,"K_NAME",1)%></TD>		
		<TD style="BACKGROUND-COLOR: #c4c4c4;width:13%;FONT-SIZE: 9pt;FONT-FAMILY: Verdana;COLOR:#000000;text-align:center"><%=BoraGetLabel("DONATION_TYPE",1)%></TD>
		<TD style="BACKGROUND-COLOR: #ffffff;width:10%;FONT-SIZE: 9pt;FONT-FAMILY: Verdana;COLOR:#000000;"><%=BoraGetTag(Rs,"DONATION_TYPE",1)%></TD>
		<TD ALIGN="RIGHT" CLASS="BORAWRITELABEL">
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="엑셀받기" class=EXCEL_BTN  id=EXCEL_BTN name=EXCEL_BTN ACCESSKEY="E" Onclick='javascript:Excel2(1);'>
			<Input type="button" HIDEFOCUS="true" TABINDEX=9999 value="조회" id=SEARCH_BTN	class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">	
		</TD>
	</TR>
</TABLE>
</div>
<br>
<div align="center" ID="S1">

</div>
<br>
<!--<table width=100%>
	<tr>
		<TD ALIGN="RIGHT"><a href="javascript:Get_Data();"><img border="0" src="../images/Btn_Bef_Import_Data.gif" alt="기부금이월공제등록"></a></TD>			
	</tr>	
</TABLE> -->
<div align="center" ID="S2">
<%		
		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.COM_CODE										AS COM_CODE				"
		sDef = sDef & "			,A.EMP_NO											AS EMP_NO				"
		sDef = sDef & "			,DBO.F_KNAME(A.COM_CODE,A.EMP_NO)			AS K_NAME				"				
		sDef = sDef & "			,A.BASE_YEAR										AS BASE_YEAR			"
		sDef = sDef & "			,A.DATA_TYPE										AS DATA_TYPE			"		
		sDef = sDef & "			,A.DONATION_TYPE								AS DONATION_TYPE		"		
		sDef = sDef & "			,A.DONATION_YEAR								AS DONATION_YEAR		"
'		sDef = sDef & "			,A.DONATION_TRANS_YEAR								AS DONATION_TRANS_YEAR		"
		sDef = sDef & "			,ISNULL(A.DONATION_AMT,0)					AS DONATION_AMT			"
		sDef = sDef & "			,ISNULL(A.BEF_DEDU_AMT,0)					AS BEF_DEDU_AMT			"							
		sDef = sDef & "			,ISNULL(A.DONATION_DEDU_AMT,0)		AS DONATION_DEDU_AMT	"			
		sDef = sDef & "			,ISNULL(A.DEDU_AMT,0)						AS DEDU_AMT	"	
		sDef = sDef & "			,ISNULL(A.EXTINCTION_AMT,0)				AS EXTINCTION_AMT	"	
		sDef = sDef & "			,ISNULL(A.TRANSFER_AMT,0)					AS TRANSFER_AMT	"	
		sDef = sDef & " FROM	TB6038 A							"			
		sDef = sDef & " WHERE										"	
		sDef = sDef & "			1 = 1								"
		sDef = sDef & "			AND A.COM_CODE = '"& COM_CODE &"'	"
		'sDef = sDef & "			AND A.EMP_NO = '"& EMP_NO &"'"
		sDef = sDef & "			AND A.EMP_NO LIKE '%" &EMP_NO & "%' "					
		sDef = sDef & "			AND A.BASE_YEAR LIKE '" &BASE_YEAR & "%' "
		sDef = sDef & "			AND DBO.F_KNAME(A.COM_CODE,A.EMP_NO) LIKE '%" &K_NAME & "%' "		
		sDef = sDef & "			AND A.DONATION_TYPE LIKE '%" &DONATION_TYPE & "%' "				
		
		'If DONATION_TYPE <> "" Then				
		'	sDef = sDef & "			AND A.DONATION_TYPE = '"& DONATION_TYPE &"'"		
		'End If
		
		sDef = sDef & "			AND ISNULL(A.DONATION_AMT,0) > 0			"						
		sDef = sDef & "			AND A.DATA_TYPE = 'A020'			"			
		
		sDef = sDef & "	ORDER BY A.BASE_YEAR,DBO.F_KNAME(A.COM_CODE,A.EMP_NO),A.DONATION_TYPE	,A.DONATION_YEAR DESC"

		'response.write sDef

	call BoraDetailSheetGen	(sDef, BoraInit, 30, 2)
%>
</div>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</div>
</BODY>
</html>


