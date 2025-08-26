<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->

<%
	DIM	Display_Yn
	DIM COM_CODE,	COM_NAME,				BASE_YEAR,  SEARCH_GUBUN,	PRINT_ORDER,		NOT_RECEIVE_YN_CNT	
	Dim Rs1,		DOCUMENT_CHECK_TYPE,	SDEF1,		K_NAME,			i,					EMP_NO
	Dim DOCUMENT_CHECK_TYPE_NAME,			ADMIN_NAME 

	COM_CODE = BoraGetvalue(Borainit,"COM_CODE")
	If COM_CODE = "" Then
			COM_CODE = BORACOMCODE
	End If

	EMP_NO = BoraGetvalue(Borainit,"EMP_NO")
	
	IF EMP_NO = "" THEN 
	
		EMP_NO = REQUEST("EMP_NO")
	
	END IF 
	
	K_NAME = BoraGetvalue(Borainit,"K_NAME")	
	
	IF K_NAME = "" THEN 
	
		K_NAME = REQUEST("K_NAME")	
	END IF 
	
	
'	RESPONSE.WRITE "EMP_NO  :" & EMP_NO & "<BR>"
'	RESPONSE.WRITE "K_NAME  :" & K_NAME & "<BR>"	

	BASE_YEAR =BoraGetValue(BoraInit, "BASE_YEAR")
	IF BORASELFCALL <> "Y" OR BASE_YEAR = "" THEN
		BASE_YEAR = "2016"
	END IF
	
	'F_GET_ADMIN_NAME

	sDef = ""
	sDef = sDef & " SELECT 	 																									"
	sDef = sDef & "			 ISNULL(DOCUMENT_CHECK_TYPE,'')										  AS DOCUMENT_CHECK_TYPE		"		
	sDef = sDef & "			,COMMON.DBO.F_FINDCODE('AAAA','220',ISNULL(DOCUMENT_CHECK_TYPE,''))	  AS DOCUMENT_CHECK_TYPE_NAME	"
	sDef = sDef & "			,COMMON.DBO.F_GET_ADMIN_NAME(COM_CODE)										  AS ADMIN_NAME					"	
	sDef = sDef & " FROM 	ASP_COMMON.DBO.TB7001 																					"
	sDef = sDef & " WHERE 	1=1																									"
	sDef = sDef & "	AND		COM_CODE = '" & Com_Code & "' "
	
'	response.write sdef
'	response.end 																	
	
	Set Rs1 = Dbcon.Execute (sDef)
	
	If Not (Rs1.EOF and Rs1.BOF) Then
		DOCUMENT_CHECK_TYPE = Rs1("DOCUMENT_CHECK_TYPE")
		DOCUMENT_CHECK_TYPE_NAME = Rs1("DOCUMENT_CHECK_TYPE_NAME")
		ADMIN_NAME = Rs1("ADMIN_NAME")		
	End If 
	
	Set Rs1 = Nothing	 

	SDEF1 = ""
	SDEF1 = SDEF1 & " SELECT             								"		
	SDEF1 = SDEF1 & " 			count(*)   as NOT_RECEIVE_YN_CNT                        	"
	SDEF1 = SDEF1 & " FROM		TB6033                           		"
	SDEF1 = SDEF1 & " WHERE		1=1                               		"
	SDEF1 = SDEF1 & " AND		COM_CODE = '"& COM_CODE &"'     		"
	SDEF1 = SDEF1 & " AND		BASE_YEAR = '"& BASE_YEAR &"'   		"
	SDEF1 = SDEF1 & " AND		ISNULL(RECEIVE_YN,'') <> 'Y'   		"
	SDEF1 = SDEF1 & " AND		ISNULL(YEAR_CALCU_TYPE,'') IN ('A010','A020' )	"		

	Set Rs1 = Dbcon.Execute (sDef1)	
	
	If Not (Rs1.EOF and Rs1.BOF) Then
	
		NOT_RECEIVE_YN_CNT  = Rs1("NOT_RECEIVE_YN_CNT")
	
	End If 
	
	Set Rs1 = Nothing	 	
	
	
	IF NOT_RECEIVE_YN_CNT < 10  tHEN
	
		SDEF1 = ""
		SDEF1 = SDEF1 & " SELECT             								"		
		SDEF1 = SDEF1 & " 			B.K_NAME                            	"
		SDEF1 = SDEF1 & " FROM		TB6033 A                          		"
		SDEF1 = SDEF1 & " 			INNER JOIN TB1001 B                 	"
		SDEF1 = SDEF1 & " 			ON A.COM_CODE = B.COM_CODE          	"
		SDEF1 = SDEF1 & " 			AND A.EMP_NO = B.EMP_NO             	"
		SDEF1 = SDEF1 & " WHERE		1=1                               		"
		SDEF1 = SDEF1 & " AND		A.COM_CODE = '"& COM_CODE &"'     		"
		SDEF1 = SDEF1 & " AND		A.BASE_YEAR = '"& BASE_YEAR &"'   		"
		SDEF1 = SDEF1 & " AND		ISNULL(A.RECEIVE_YN,'') <> 'Y'   		"
		SDEF1 = SDEF1 & " AND		ISNULL(A.YEAR_CALCU_TYPE,'') IN ('A010','A020' )	"		
		SDEF1 = SDEF1 & " ORDER BY A.EMP_NO							   		"		
		
		Set Rs1 = Dbcon.Execute (sDef1)	
		
		K_NAME = ""
		i = 0
		
		If Not (Rs1.EOF and Rs1.BOF) Then
			While Not Rs1.EOF  
			
				If i = 0 Then 
				
					K_NAME = K_NAME & Rs1("K_NAME")
	
				Else 	
				
					K_NAME = K_NAME & " ," &Rs1("K_NAME")			
	
				End If 	
				
			i = i + 1
	  		Rs1.MoveNext
	   	  	wEnd
	   	  	
	   	 End If 
	
	ELSE 
	
		SDEF1 = ""
		SDEF1 = SDEF1 & " SELECT     TOP 1         							"		
		SDEF1 = SDEF1 & " 			 B.K_NAME  AS K_NAME					"
		SDEF1 = SDEF1 & " FROM		TB6033 A                          		"
		SDEF1 = SDEF1 & " 			INNER JOIN TB1001 B                 	"
		SDEF1 = SDEF1 & " 			ON A.COM_CODE = B.COM_CODE          	"
		SDEF1 = SDEF1 & " 			AND A.EMP_NO = B.EMP_NO             	"
		SDEF1 = SDEF1 & " WHERE		1=1                               		"
		SDEF1 = SDEF1 & " AND		A.COM_CODE = '"& COM_CODE &"'     		"
		SDEF1 = SDEF1 & " AND		A.BASE_YEAR = '"& BASE_YEAR &"'   		"
		SDEF1 = SDEF1 & " AND		ISNULL(A.RECEIVE_YN,'') <> 'Y'   		"
		SDEF1 = SDEF1 & " AND		ISNULL(A.YEAR_CALCU_TYPE,'') IN ('A010','A020' )	"		
		SDEF1 = SDEF1 & " ORDER BY A.EMP_NO							   		"		
		
		'RESPONSE.WRITE SDEF1
		'RESPONSE.END 
		
		Set Rs1 = Dbcon.Execute (sDef1)		
		
		If Not (Rs1.EOF and Rs1.BOF) Then		
			K_NAME = Rs1("K_NAME") & " 외" & NOT_RECEIVE_YN_CNT & "명"

		END  IF 		
   	 
   END IF 
   		'RESPONSE.WRITE SDEF1
		'RESPONSE.END 

	Set Rs1 = Nothing	 
%>


<HTML>

<HEAD>

<meta http-equiv="Content-Language" content="ko">
<meta http-equiv="Content-Type" content="text/html; charset=ks_c_5601-1987">


<link href="basic.css" rel=stylesheet type=text/css>

<SCRIPT>
function Print2()
{
open("FD06002_Sum.asp?COM_CODE=<%=COM_CODE%>&Base_year=<%=Base_year%>","d","scrollbars=auto,center=yes,border=thin,help=no,status=no,toolbar=no,menubar=yes,resizable=yes,left=500,top=500,width=1500");


}
function dataViewerSet(fieldName)
{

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

function Print(){
	PrintXml(1);
}

function dataProc(no)
{
	if(no == "1"){

		var BoraData = new DataDictionary("P_FD06002_A009"); /* 출력물 호출하는 프로시저 명 */

		if(getValue("S1_PRINT_ORDER") == "A0104" || getValue("S1_PRINT_ORDER") == "A0204") {
			BoraData.addRpx("FD06002_A002"); /* 부서별 스킵 */ 
		} else {
			BoraData.addRpx("FD06002_A001"); /* 전체  */ 		
		}

		BoraData.addParaValue(getSendValue("S1_COM_CODE"));						
		BoraData.addParaValue(getSendValue("S1_EMP_NO"));							
		BoraData.addParaValue(getSendValue("S1_BASE_YEAR"));
		BoraData.addParaValue(getSendValue("S1_PRINT_TYPE"));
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
		BoraData.addParaValue(getSendValue("S1_EMP_NO"));					
		BoraData.addParaValue(getSendValue("S1_BASE_YEAR"));			
		BoraData.addParaValue("'A010'");
		BoraData.addParaValue("'<%=BoraUserId%>'");
		BoraData.addParaValue("'<%=Session("User_Gubun")%>'");

		return BoraData;
	}
}



function Release(no)
{
	var Process = no; 
	var cnt = CHK_CNT();
	var ConfirmMessage;
	
	var DOCUMENT_CHECK_TYPE = "<%=DOCUMENT_CHECK_TYPE%>";
	var ADMIN_NAME = "<%=ADMIN_NAME%>"
	
	if (DOCUMENT_CHECK_TYPE == "A010") { 
	
		alert("서류 검토중에는 출고 및 예약을 처리할 수 없습니다.")
		return ;
	
	} else if (DOCUMENT_CHECK_TYPE == "A030") { 
	
		alert("서류검토중이여서 출고 불가 합니다.\n 담당자("+ADMIN_NAME+")");
		return ;

	//2011년도 추가내역 정원식/함용철 2012-01-30 미입고 ,수기입력은 출고되지 않도록 처리
	} else if (DOCUMENT_CHECK_TYPE == "A003" || DOCUMENT_CHECK_TYPE == "A040"  ) { 
	
		alert(" 미입고 , 수기입력인 상태에서는 출고 및 예약을 처리할 수 없습니다.\n 담당자("+ADMIN_NAME+")");
		return ;


	} else {
	
		if (cnt == 0) {
		
			alert("대상을 선택하여 주시기 바랍니다.")
			return;

		} else if (cnt > 1) {
		
			alert("서류 출고 및 예약은 한건씩 처리가능합니다.")
			return;

		} else {
	
			var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
			for(var i=1;i<=rcnt;i++){
			
				var conf = getFieldValue("S2_BORA_CONFIRM",i);
				var Emp_No = getFieldValue("S2_EMP_NO",i);		 
				var K_Name = getFieldValue("S2_K_NAME",i);		
				var Receive_Yn = getFieldValue("S2_RECEIVE_YN",i);						
				var Ser = getFieldValue("S2_SER",i);										
				
				if (conf == "Y") {
				
					if (Receive_Yn != "Y") {
					
						alert("접수되지 않은 서류는 출고 및 예약을 처리할 수 없습니다.");
						return;
				
					} else {

						if (Process == "A010") {
						
							ConfirmMessage = K_Name+"("+Emp_No+")"+"의 연말정산 서류 출고요청 신청을 처리 하시겠습니까? "
						
						} else {
						
							ConfirmMessage = K_Name+"("+Emp_No+")"+"의 연말정산 서류 출고예약 신청을 처리 하시겠습니까? "	
						}
					
						if ( confirm(ConfirmMessage) == true ) {	
						
	
							var BoraData = new DataDictionary("G_FD06002_3");
							BoraData.sheet = "1";
							BoraData.controltype = "F";
				
							BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));		
							BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));
							BoraData.addPara("EMP_NO",Emp_No);
							BoraData.addPara("YEAR_SER",Ser);							
							BoraData.addPara("PROCESS",Process);						
							BoraData.addPara("USER_ID",'<%=SESSION("USER_ID")%>');
							
							var DataValue = SelectData(BoraData);
							var ReturnValue = SelectValue(DataValue,"RETURN_MESSAGE");
							alert(ReturnValue);
							SearchData();
					
						}
					}				
	
				} //수정여부 끝
	
			}// for끝 		
		}

	}// (DOCUMENT_CHECK_TYPE 끝 	
}// 함수 끝 

function CHK_CNT() {

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	var cnt=0;	
	
	for(var i=1;i<=rcnt;i++){
	
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		
		if (conf == "Y") {		
			cnt = parseInt(cnt) + 1 ;
		}	
	}
	
	return cnt
}



function batchJob(no)
{

		var ConfirmMessage;

		if ( no == "1" ) {
				ConfirmMessage = getValue("S1_BASE_YEAR") + "년도 연말정산 대상자를 생성하시겠습니까?";
				
		} else if ( no == "2")  {
				ConfirmMessage = "기존 입력한 모든 DATA가 삭제됩니다. 초기화 하시겠습니까?";
		
		} else {
				ConfirmMessage = " 연말정산 대상자의 일련번호를 자동 생성하시겠습니까? ";
		
		}
		
		
		if ( confirm(ConfirmMessage) == true ) {


				// 연말정산 대상자 일련번호 자동생성
				if ( no == "3" ) {
							var BoraData = new DataDictionary("G_FD06002_2");
							BoraData.sheet = "1";
							BoraData.controltype = "F";
				
				
							//EXEC P_FD06002_A005 #?COM_CODE#, #?BASE_YEAR#, #?PRINT_ORDER#, #?USER_ID#
							BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));		
							BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));
							BoraData.addPara("PRINT_ORDER",getValue("S1_PRINT_ORDER"));
							BoraData.addPara("USER_ID",'<%=SESSION("USER_ID")%>');
							
				// 연말정산 대상자 생성 & 초기화
				} else {
								
							var BoraData = new DataDictionary("G_FD06002_1");
							BoraData.sheet = "1";
							BoraData.controltype = "F";
				
				
							//EXEC P_FD06002_A001 #?COM_CODE#, #?BASE_YEAR#, #?USER_ID#, #?JOB_GUBUN#
							BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));		
							BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));
							BoraData.addPara("USER_ID",'<%=SESSION("USER_ID")%>');
							BoraData.addPara("JOB_GUBUN",no);			
				}
					
					
				var DataValue = SelectData(BoraData);
				
				var ReturnValue = SelectValue(DataValue,"RETURN_MESSAGE");
	
				alert(ReturnValue);
				
				SearchData();
		}
}


function DeleteProcess(){

	var ConfirmMessage = "전체 연말정산 대상자를 삭제하시겠습니까? ";
	
	if ( confirm(ConfirmMessage) == true ) {	
		var BoraData = new DataDictionary("G_FD06002_4");
		BoraData.sheet = "1";
		BoraData.controltype = "F";
		BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));			
		var DataValue = SelectData(BoraData);
		
		var ReturnValue = SelectValue(DataValue,"RETURN_MESSAGE");
		alert(ReturnValue);
		SearchData();
	}
}


function beforeSendData(){

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	var printOrder = getValue("S1_PRINT_ORDER");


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
			
/*
			var strSer = getFieldValue("S2_SER",i);			
		
			if (strSer != ""){		
				if (printOrder == "A010" || printOrder == "A020" || printOrder == "A050"){
					if (strSer.indexOf("-") <= 0){
						alert("번호 부여기준이 [부서별-사번순][부서별-가나다순][사업장별-가나다순]일 경우에는\n일련번호는[999-9999]형식(숫자3자리이내-숫자4자리이내)으로 입력해야 합니다.");
						document.getElementById("S2_TROW" + i + "_SER").focus();
						return false;
					}
				}else if (printOrder == "A030" || printOrder == "A040"){
					if (strSer.indexOf("-") > 0){
						alert("번호 부여기준이 [전체-가나다순][전체-사번순]일 경우에는\n일련번호는[99999999]형식(숫자8자리이내)으로 입력해야 합니다.");
						document.getElementById("S2_TROW" + i + "_SER").focus();
						return false;
					}				
				}
						
				if (strSer.indexOf("-") > 0){			
					if ( (strSer.substring(0, strSer.indexOf("-"))).length > 3 ){
						alert("번호 부여기준이 [부서별-사번순][부서별-가나다순][사업장별-가나다순]일 경우에는\n일련번호는[999-9999]형식(숫자3자리이내-숫자4자리이내)으로 입력해야 합니다.");
						document.getElementById("S2_TROW" + i + "_SER").focus();
						return false;
					}
					
					if ( (strSer.substring(strSer.indexOf("-")+1, strSer.length)).length > 4 ){
						alert("번호 부여기준이 [부서별-사번순][부서별-가나다순][사업장별-가나다순]일 경우에는\n일련번호는[999-9999]형식(숫자3자리이내-숫자4자리이내)으로 입력해야 합니다.");
						document.getElementById("S2_TROW" + i + "_SER").focus();
						return false;
					}
				
				
					var leftStr = "000" + strSer.substring(0, strSer.indexOf("-"));
					var rightStr = "0000" + strSer.substring(strSer.indexOf("-")+1, strSer.length);
					
					var mdLeftStr = (leftStr).substring(leftStr.length, leftStr.length - 3);
					var mdRightStr = (rightStr).substring(rightStr.length, rightStr.length - 4);
					
					var inputValue = mdLeftStr + "-" + mdRightStr;
					
					setFieldValue("S2_SER",i, inputValue);
				}else{
					if ( strSer.length > 8 ){
						alert("번호 부여기준이 [전체-가나다순][전체-사번순]일 경우에는\n일련번호는[99999999]형식(숫자8자리이내)으로 입력해야 합니다.");
						document.getElementById("S2_TROW" + i + "_SER").focus();
						return false;
					}
				
					var fullStr = "00000000" + strSer;
					
					var inputValue = (fullStr).substring(fullStr.length, fullStr.length - 8);
					
					setFieldValue("S2_SER",i, inputValue);		
				}				
			}
*/


		}
	}	
	
	//일련번호 체크
	var insSerCnt = 0
	var strInsSer = ""
	
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		
		if(conf=="Y" && getFieldValue("S2_BORA_MODE",i) == "UPD" && getFieldValue("S2_SER",i) != "" && getFieldValue("S2_TEMPNUM",i) == ""){		
			strInsSer +=getFieldValue("S2_SER",i); + "▷";
			insSerCnt = parseInt(insSerCnt) + 1 ;		
		}
	}
	
	if (insSerCnt > 0){	
		var BoraData = new DataDictionary("G_FD06002_5");
		BoraData.sheet = "1";
		BoraData.controltype = "F";
		BoraData.addPara("BASE_YEAR",getValue("S1_BASE_YEAR"));			
		BoraData.addPara("SERNUM",strInsSer);
		var DataValue = SelectData(BoraData);
		
		var ReturnValue = SelectValue(DataValue,"RETURN_MESSAGE");

		if (ReturnValue != ""){
			alert(ReturnValue);
			return false;
		}
	}

	return true;
}

function afterSendData(){
	SearchData();
}

function NUMCHECK(){

	var inputValue = "";
	var strSer = getValue("S2_YEARNUM");	
	
	if (strSer != ""){	
		if (strSer.indexOf("-") > 0){	
			var leftStr = "000" + strSer.substring(0, strSer.indexOf("-"));
			var rightStr = "0000" + strSer.substring(strSer.indexOf("-")+1, strSer.length);
			
			var mdLeftStr = (leftStr).substring(leftStr.length, leftStr.length - 3);
			var mdRightStr = (rightStr).substring(rightStr.length, rightStr.length - 4);
			
			inputValue = mdLeftStr + "-" + mdRightStr;
		}else{
			var fullStr = "00000000" + strSer;
			
			inputValue = (fullStr).substring(fullStr.length, fullStr.length - 8);
		}
		setValue("S2_SER",inputValue);	
	} else {
		setValue("S2_SER",inputValue);		
	}
}

function afterinitializeScreen(){
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
	for(var i=1;i<=rcnt;i++){
		var yearNumYN = getFieldValue("S2_YEARNUM",i);
	
		if (yearNumYN != ""){
			document.getElementById("S2_TROW" + i + "_YEARNUM").readOnly = true;
			document.getElementById("S2_TROW" + i + "_YEARNUM").style.background = "#C0C0C0";	
		}
	}
}

</SCRIPT>
</HEAD>
<!--include virtual="/Common/BoraCabViewer.asp" -->
<%	


	SDEF = "EXEC P_FD06002_A004 '"& COM_CODE &"', '"& BASE_YEAR &"'  ,'"& EMP_NO &"'	" 
	

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly 
	
	
%>

<BODY BGCOLOR="#FFFFFF" onload="initializeScreen();">
<div id="wrap">
<DIV STYLE=DISPLAY:NONE>
		<%= BoraGetTag(Rs, "BORA_CONFIRM",1)%>
		<%= BoraGetTag(Rs, "BORA_MODE",1) %>
		<%= BoraGetTag(Rs, "BORA_SER",1) %>
		<%= BoraGetTag(Rs, "COM_CODE",1) %>		
		
</DIV>

<table border="0" cellspacing="0" style="border-collapse: collapse" id="AutoNumber2" width="759">
	<tr>
 
        <td width="305" height="28"><b>연말정산 &gt; 대상자관리</b></td>
        <td width="422" height="28" align="right"></td>
    </tr>
</table>

<div ID="S1">

<TABLE align='center' border='0' style='border-collapse: collapse;padding:1;' width='100%'  cellpadding='0' cellspacing='0'>
	<TR>
		<TD STYLE="WIDTH:85%"><font size = "3" color = "RED"><b><%=K_NAME%></b></font></TD>
		<TD STYLE="WIDTH:15%" align = "right"><font size = "3" color = "BLUE"><b><%=DOCUMENT_CHECK_TYPE_NAME%></b></font></TD>
	</TR>
</TABLE>
<BR>
<TABLE align='center' border='1' style='border-collapse: collapse;padding:1;' width='100%' bordercolor='#C3C3C3' cellpadding='0' cellspacing='0'>
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("TOT_CNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"TOT_CNT",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("IPAYVIEW_CNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"IPAYVIEW_CNT",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("PAYROLL_CNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"PAYROLL_CNT",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("EXEMPTION_CNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"EXEMPTION_CNT",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("NOCOUNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"NOCOUNT",1)%></TD>
	</TR>
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("DATA_SAVE_CNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"DATA_SAVE_CNT",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("RECEIVE_YN_CNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"RECEIVE_YN_CNT",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"><%=BoraGetLabel("NOT_RECEIVE_YN_CNT",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%=BoraGetTag(Rs,"NOT_RECEIVE_YN_CNT",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:10%"></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"></TD>
	</TR>
	
</TABLE>
<BR>
<TABLE align='center' border='1' style='border-collapse: collapse;padding:1;' width='100%' bordercolor='#C3C3C3' cellpadding='0' cellspacing='0'>
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("BASE_YEAR",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:15%"><%=BoraGetTag(Rs,"BASE_YEAR",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("PRINT_ORDER",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:15%" ><%=BoraGetTag(Rs,"PRINT_ORDER",1)%></TD>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("PRINT_TYPE",1)%></TD>
		<TD CLASS="BORAWRITEDETAIL" STYLE="WIDTH:15%" ><%=BoraGetTag(Rs,"PRINT_TYPE",1)%></TD>
	</TR>
	<TR>
		<TD CLASS="BORAWRITELABEL" STYLE="WIDTH:15%"><%=BoraGetLabel("K_NAME",1)%></TD>
		<TD  colspan='5'>
		<%=BoraGetTag(Rs,"EMP_NO",1)%>&nbsp;<%=BoraGetTag(Rs,"K_NAME",1)%>&nbsp;&nbsp;&nbsp;
		<Input type="button" value="출고요청" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="P" Onclick='javascript:Release("A010");'>
		<Input type="button" value="출고예약" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="O" Onclick='javascript:Release("A020");'>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
		</TD>
	</TR>   
	<TR>

		<TD ALIGN="RIGHT" colspan='6'>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
<% 	IF UCASE(LEFT(Session("User_ID"),7)) = "PAYCALL" OR UCASE(LEFT(Session("User_ID"),7)) = "PAYTEMP" THEN %>
			<Input type="button" value="조회" id=SEARCH_BTN class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="F" Onclick="javascript:SearchData();">
			<Input type="button" value="엑셀받기" id=PRINT_BTN  class=EXCEL_BTN  name=PEXCEL_BTN ACCESSKEY="E" HIDEFOCUS="true" Onclick='javascript:Excel2(1);'>					
<% 	ELSE %>
			<Input type="button" value="일련번호생성" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="N" Onclick='javascript:batchJob(3);'>
			<Input type="button" value="대상자생성" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="G" Onclick='javascript:batchJob(1);'>
			<Input type="button" value="전체삭제" id=DEL_BTN class="DEL_BTN" name=DEL_BTN ACCESSKEY="D" Onclick='javascript:DeleteProcess();'>
			<!--Input type="button" value="초기화" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:batchJob(2);'-->
			<Input type="button" value="조회" id=SEARCH_BTN class="SEARCH_BTN" name=SEARCH_BTN ACCESSKEY="F" Onclick="javascript:SearchData();">
			<Input type="button" value="저장" id=SAVE_BTN class="SAVE_BTN" name=SAVE_BTN ACCESSKEY="S" Onclick='javascript:SendData();'>
			<Input type="button" value="엑셀받기" id=PRINT_BTN  class=EXCEL_BTN  name=PEXCEL_BTN ACCESSKEY="E" HIDEFOCUS="true" Onclick='javascript:Excel2(1);'>					
			<Input type="button" value="대상자리스트" id=PRINT_BTN  class=PRINT_BTN  name=PRINT_BTN ACCESSKEY="P" Onclick='javascript:Print(1);' >
			<Input type="button" value="제출자집계표" id=PRINT_BTN  class=PRINT_BTN2  name=PRINT_BTN2  Onclick='javascript:Print2(1);' >

<% 	END IF %>			
		</TD>
	</TR>   
</TABLE>
</div>

<div align='center' ID="S2" >
<%

	SDEF = ""
	SDEF = "EXEC P_FD06002_A002 '"& COM_CODE &"','"& EMP_NO &"' ,'"& BASE_YEAR &"', 'A010', '"& BoraUserId &"', 'A001'" 
	
	call BoraDetailSheetGen(sDef, BoraInit, 20, 2)    

%>
</div>


<!--#include virtual="/COMMON/BoraBottom.asp"-->
</div>
</BODY>
</HTML>
