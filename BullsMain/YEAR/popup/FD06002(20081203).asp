<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->

<HTML>

<HEAD>

<meta http-equiv="Content-Language" content="ko">
<meta http-equiv="Content-Type" content="text/html; charset=ks_c_5601-1987">


<link href="/common/basic.css" rel="stylesheet" type="text/css">

<SCRIPT>

function dataViewerSet(fieldName)
{

/*	
	if(fieldName == "S1_USER_ID"){
 
		var BoraData = new DataDictionary("D_ADMIN_LIST");
		BoraData.addMapping("S1_USER_ID", "ADMIN_ID");
		BoraData.addMapping("S1_USER_NAME", "ADMIN_NAME");
		BoraData.addCurrentField("ADMIN_ID");
		BoraData.addSecondField("ADMIN_NAME");
		BoraData.addSheetWidth("400");
		BoraData.addSheetHeight("650");
		return BoraData;
	
	}
*/	
	
}

function Print(){
	PrintXml(1);
//alert("ffff");
}
function dataProc(no)
{
	if(no == "1"){

		var BoraData = new DataDictionary("P_FD06002_A002"); /* 출력물 호출하는 프로시저 명 */

		if(getValue("S1_PRINT_ORDER") == "A015") {
			BoraData.addRpx("FD06002_A002"); /* 부서별 스킵 */ 
		} else {
			BoraData.addRpx("FD06002_A001"); /* 전체  */ 		
		}

		BoraData.addParaValue(getSendValue("S1_COM_CODE"));						
		BoraData.addParaValue(getSendValue("S1_BASE_YEAR"));			
		BoraData.addParaValue("'A010'");
		BoraData.addParaValue(getSendValue("S1_PRINT_ORDER"));


		return BoraData;
	}

}

function dataExcel2(no)
{
	if(no == "1"){

		var BoraData = new DataDictionary("P_FD06002_A002"); /* 출력물 호출하는 프로시저 명 */
		BoraData.addRpx("FD06002"); /* 프로그램 명 */
		BoraData.addSheet("20");

		BoraData.addParaValue(getSendValue("S1_COM_CODE"));						
		BoraData.addParaValue(getSendValue("S1_BASE_YEAR"));			
		BoraData.addParaValue(getSendValue("S1_SEARCH_GUBUN"));
		BoraData.addParaValue(getSendValue("S1_PRINT_ORDER"));

		return BoraData;
	}
}


function batchJob(no)
{

		var ConfirmMessage;

		if ( no == "1" ) {
				ConfirmMessage = getValue("S1_BASE_YEAR") + "년도 연말정산 대상자를 생성하시겠습니까?";
				
		} else {
				ConfirmMessage = "기존 입력한 모든 DATA가 삭제됩니다. 초기화 하시겠습니까?";
		
		}
		
		
		if ( confirm(ConfirmMessage) == true ) {

			var BoraData = new DataDictionary("G_FD06002_1");
			BoraData.sheet = "1";
			BoraData.controltype = "F";


			//EXEC P_FD06002_A001 #?COM_CODE#, #?BASE_YEAR#, #?USER_ID#, #?JOB_GUBUN#
			BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));		
			BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));
			BoraData.addPara("USER_ID",'<%=SESSION("USER_ID")%>');
			BoraData.addPara("JOB_GUBUN",no);			
					
			var DataValue = SelectData(BoraData);
			
			var ReturnValue = SelectValue(DataValue,"RETURN_MESSAGE");

			alert(ReturnValue);
			
			SearchData();
		}


}



function beforeSendData(){

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);

		if(conf=="Y"){
			var ApplyYn = getFieldValue("S2_APPLY_YN",i);
			var Rmk = getFieldValue("S2_RMK",i);
			
			//대상에서 제외된 사람의 경우 반드시 비고 필수입력 체크
			if( ApplyYn == "N" && Rmk == "" ) {
				alert("대상제외자에 한하여 반드시 제외사유를 비고에 입력하셔야 합니다.");
				document.getElementById("S2_TROW" + i + "_RMK").focus();		
				return false;			
			}
			
		}
		
	}	
	
	return true;

}


</SCRIPT>
</HEAD>
<!--#include virtual="/Common/BoraCabViewer.asp" -->
<%	


	DIM 	COM_CODE,	COM_NAME,	BASE_YEAR, SEARCH_GUBUN,	PRINT_ORDER
	
	COM_CODE = BoraGetvalue(Borainit,"COM_CODE")
	If COM_CODE = "" Then
			COM_CODE = BORACOMCODE
	End If


	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR")
	IF BORASELFCALL <> "Y" OR BASE_YEAR = "" THEN
		BASE_YEAR = LEFT(NOW,4)
	END IF


	SEARCH_GUBUN = BoraGetvalue(Borainit,"SEARCH_GUBUN")
	IF SEARCH_GUBUN = "" THEN
			SEARCH_GUBUN = "A000"
	END IF

	
	PRINT_ORDER = BoraGetvalue(Borainit,"PRINT_ORDER")
	IF PRINT_ORDER = "" THEN
			PRINT_ORDER = "A010"
	END IF

	

	SDEF = "EXEC P_FD06002_A004 '"& COM_CODE &"', '"& BASE_YEAR &"', '"& SEARCH_GUBUN &"', '"& PRINT_ORDER &"' " 
	

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly 
	
	
%>

<BODY BGCOLOR="#FFFFFF" onload="initializeScreen();">
<DIV STYLE=DISPLAY:NONE>
		<%= BoraGetTag(Rs, "BORA_CONFIRM",1)%>
		<%= BoraGetTag(Rs, "BORA_MODE",1) %>
		<%= BoraGetTag(Rs, "BORA_SER",1) %>
		<%= BoraGetTag(Rs, "COM_CODE",1) %>		
		
</DIV>

<table border=0 width=600 cellpadding=0 cellspacing=0 align="center"><tr><td>
<table border="0" cellspacing="0" style="border-collapse: collapse" id="AutoNumber2" width="759">
	<tr>

        <td width="305" height="28">☞ 현재위치: 연말정산 > <b>대상자관리</b> </td>
        <td width="422" height="28" align="right"></td>
    </tr>
</table>

<TABLE width="759"><TR><TD>

<div class="MASTER_DIV" align='center' ID="S1">

<TABLE align='center' border='1' style='border-collapse: collapse;padding:1;' width='100%' bordercolor='#C3C3C3' cellpadding='0' cellspacing='0'>
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("TOT_CNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"TOT_CNT",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("IPAYVIEW_CNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"IPAYVIEW_CNT",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("PAYROLL_CNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"PAYROLL_CNT",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("NOCOUNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"NOCOUNT",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("DATA_SAVE_CNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"DATA_SAVE_CNT",1)%></TD>
	</TR>
</TABLE>
<BR>


<TABLE align='center' border='1' style='border-collapse: collapse;padding:1;' width='100%' bordercolor='#C3C3C3' cellpadding='0' cellspacing='0'>
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("BASE_YEAR",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:15%"><%=BoraGetTag(Rs,"BASE_YEAR",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("SEARCH_GUBUN",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"SEARCH_GUBUN",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("PRINT_ORDER",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:20%"><%=BoraGetTag(Rs,"PRINT_ORDER",1)%></TD>
	</TR>
	<TR>
		<TD ALIGN="RIGHT" colspan='6'>
			<Input type="button" value="조회" id=SEARCH_BTN class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="Q" Onclick="javascript:SearchData();">
			<Input type="button" value="대상자생성" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:batchJob(1);'>
			<Input type="button" value="초기화" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:batchJob(2);'>
			<Input type="button" value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
			<!-- Input type="button" value="삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteData();' -->
			<Input type="button" HIDEFOCUS="true" tabindex=9999 value="엑셀받기" class=EXCEL_BTN  id=EXCEL_BTN name=EXCEL_BTN ACCESSKEY="E" Onclick='javascript:Excel2(1);'>					
			<Input type="button" value="출력" id=PRINT_BTN  class=PRINT_BTN  name=PRINT_BTN ACCESSKEY="P" Onclick='javascript:Print(1);' >
		</TD>
	</TR>   
</TABLE>
</div>
</TD></TR><tr><td>


<div align='center' ID="S2" >
<%


	SDEF = "EXEC P_FD06002_A002 '"& COM_CODE &"', '"& BASE_YEAR &"', '"& SEARCH_GUBUN &"' , '"& PRINT_ORDER &"' " 
	
	''RESPONSE.WRITE SDEF
	
	call BoraDetailSheetGen(sDef, BoraInit, 20, 2)    

%>
</div>
</TD></TR></TABLE>

<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</HTML>
