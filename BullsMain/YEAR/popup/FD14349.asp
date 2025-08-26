<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<!--#include file="YearAcc_Base_Year.asp"-->
<html>
<head>
<title>장기집합투자증권저축</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<script language="javascript">
/******* 자료사전 *******/
function dataViewerSet(fieldName){
	/**** 사원번호자료사전 *****/
	if(fieldName == "S2_JUMIN_NO"){
		var BoraData = new DataDictionary("D_TB6004_1");
		BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
		BoraData.addQuery("(A.RELATION = 'A000')");		
		BoraData.addQuery("RELATION IS NOT NULL");				
		BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
		BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
		BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
		BoraData.addMapping("S2_K_NAME", "K_NAME");
		BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");
		
//			BoraData.addCurrentField("A.JUMIN_NO");
		BoraData.addCurrentField("COMMON.DBO.F_GET_DECRYPT_JUMINNO(ISNULL(A.JUMIN_NO,0),'A010')");
		BoraData.addSecondField("A.K_NAME");

		BoraData.addSheetWidth("400");
		BoraData.addSheetHeight("500");
		return BoraData;
	}
	
	if(fieldName == "S2_FC_CODE"){	
		var ele = event.srcElement;
		var SheetNo = BoraScreen.getSheetNo(ele.id);
		var RowCnt = BoraScreen.getRowCnt(ele.id);
		var eleName = ele.id
	
		open("bank_code.asp?FIELD_NAME="+eleName,"xpinfo","width=420,height=620,top=30,scrollbars=yes,center=yes,border=thin,help=yes,status=no,toolbar=no");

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
		var idx = getFieldValue("S2_IDX",i);		 
		var jumin = getFieldValue("S2_JUMIN_NO",i);		
		var k_name = getFieldValue("S2_K_NAME",i); 		
		var TaxDeduNum = getFieldValue("S2_TAX_DEDU_NUM",i);
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);	
		
		var Fc_Code	= getFieldValue("S2_FC_CODE",i);	
		var Finance_Company	= getFieldValue("S2_FINANCE_COMPANY",i);
		var Bank_No	= getFieldValue("S2_BANK_NO",i);					
			
		var Detail_Gubun = getFieldValue("S2_DETAIL_GUBUN",i);				
		var NtsDataGubun = getFieldValue("S2_NTS_DATA_GUBUN",i);
		
		var tamt = delComma(getFieldValue("S2_PAYMENT",i));		
		
		var tamt_exc_2 = delComma(getFieldValue("S2_PAYMENT_EXC_2",i));				
		
		if ( tamt == "" ) tamt = "0";	
		if ( tamt_exc_2 == "" ) tamt_exc_2 = "0";		
		
		if (tamt < 0){
			alert("불입금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_PAYMENT").focus();
			return;	
		}
		
		if (tamt_exc_2 < 0){
			alert("기타제외금액은 마이너스를 입력하실 수 없습니다.");
			document.getElementById("S2_PAYMENT_EXC_2").focus();
			return;	
		}		
		
		if(conf=="Y"){			
			if (jumin == "") {
				alert("대상자 주민등록 번호는 필수 입력 사항 입니다.")
				document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
				return false;			
			} 
			
			if(Jumin_Check(jumin)){
			}else{
				alert("주민번호가 잘못되었습니다");		
				document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
				return false;			
			}
			
			//if (Detail_Gubun == "") {
			//	alert("공제구분은 필수 입력 사항 입니다.")
			//	document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").focus();		
			//	return false;			
			//} 
			
			if (Fc_Code == "") {
				alert("금융기관코드는 필수 입력 사항 입니다.")
				document.getElementById("S2_TROW" + i + "_FC_CODE").focus();		
				return false;			
			} 						
			
			if (Finance_Company == "") {
				alert("금융기관은 필수 입력 사항 입니다.")
				document.getElementById("S2_TROW" + i + "_FINANCE_COMPANY").focus();		
				return false;			
			} 		
			
			if (Bank_No == "") {
				alert("계좌번호는 필수 입력 사항 입니다.")
				document.getElementById("S2_TROW" + i + "_BANK_NO").focus();		
				return false;			
			} 				

			if ((eval(tamt) == 0 )) {
				alert("불입금액은 필수 입력 사항 입니다.");		
				document.getElementById("S2_TROW" + i + "_PAYMENT").focus();		
				return false;		
			}
			
			if (eval(tamt) < eval(tamt_exc_2)) {
				alert("기타 제외금액이 불입금액을 초과 하였습니다.");		
				document.getElementById("S2_TROW" + i + "_PAYMENT_EXC_2").focus();		
				return false;										
			}					
			
			if (NtsDataGubun == "") {
				alert("국세청 자료 구분은 필수 입력 사항 입니다.")
				document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").focus();		
				return false;			
			} 
		}	
	}	
	return true;
}

function afterDeleteData(){
	SearchData(); //' 여기서 미리한번 SearchData()를 해야 제대로 반영된것이 보이는 현상있음
	meUnload();
	SearchData();
	return true;
}

function afterSendData(){
	SearchData(); //' 여기서 미리한번 SearchData()를 해야 제대로 반영된것이 보이는 현상있음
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

function afterinitializeScreen(){
	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	
	for(var i=1;i<=rcnt;i++){	
		var e_file_yn = getFieldValue("S2_E_FILE_YN",i);		
		
		if (e_file_yn == "Y"){
			document.getElementById("S2_TROW" + i + "_JUMIN_NO").readOnly = true;
			document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").disabled = true;
			document.getElementById("S2_TROW" + i + "_FC_CODE").readOnly = true;						
			document.getElementById("S2_TROW" + i + "_FINANCE_COMPANY").readOnly = true;	
			document.getElementById("S2_TROW" + i + "_BANK_NO").readOnly = true;								
			document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").disabled = true;		
			document.getElementById("S2_TROW" + i + "_PAYMENT").readOnly = true;					

			//document.getElementById("S2_TROW" + i + "_DETAIL_GUBUN").style.background = "#C0C0C0";
			//document.getElementById("S2_TROW" + i + "_FC_CODE").style.background = "#C0C0C0";			
			document.getElementById("S2_TROW" + i + "_FINANCE_COMPANY").style.background = "#C0C0C0";
			document.getElementById("S2_TROW" + i + "_BANK_NO").style.background = "#C0C0C0";				
			//document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").style.background = "#C0C0C0";	
			document.getElementById("S2_TROW" + i + "_PAYMENT").style.background = "#C0C0C0";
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
	
	//document.getElementById("S2_TROW" + rcnt + "_DETAIL_GUBUN").style.background = "#FFFFFF";
	//document.getElementById("S2_TROW" + rcnt + "_FC_CODE").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_FINANCE_COMPANY").style.background = "#FFFFFF";
	document.getElementById("S2_TROW" + rcnt + "_BANK_NO").style.background = "#FFFFFF";				
	//document.getElementById("S2_TROW" + rcnt + "_NTS_DATA_GUBUN").style.background = "#FFFFFF";		
	document.getElementById("S2_TROW" + rcnt + "_PAYMENT").style.background = "#FFFFFF";
}

//주민번호 체크
function Jumin_Check(Jumin_No){
	var juminCheckYn = true;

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

/*--------------------------------------------------정정내역 스크립트-------------------------------------------------------*/
function BatchProcess(Gubun) {
	if ( Gubun == "Delete" && confirm("정정내역을 삭제하시겠습니까?") == true) {
		var BoraData = new DataDictionary("G_FD06010_A001");

		BoraData.sheet = "1";
		BoraData.controltype = "F";

		BoraData.addPara("COM_CODE",getValue("S1_COM_CODE"));
		BoraData.addPara("BASE_YEAR",getValue("S3_BASE_YEAR"));
		BoraData.addPara("EMP_NO",getValue("S3_EMP_NO"));
		BoraData.addPara("PROGRAM_NAME","FD06017");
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
	sDef = sDef & " SELECT	 ''					AS BORA_CONFIRM		"
	sDef = sDef & "			,''					AS BORA_MODE		"
	sDef = sDef & "			,1					AS BORA_SER			"
	sDef = sDef & "			,'"& COM_CODE &"'	AS COM_CODE			"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YEAR		"
	sDef = sDef & "			,'"& EMP_NO &"'		AS EMP_NO			"
	sDef = sDef & "			,'"& SEARCH_GUBUN &"'	AS SEARCH_GUBUN "
	
	'각 금액별 합계금액 보여줌 -이웅-
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A080','A010','A080')		AS ETC_AMT	"		
	sDef = sDef & "			,DBO.F_GET_NTS_AMT('"& COM_CODE &"','"& EMP_NO &"','"& BASE_YEAR &"','A080','A020','A080')		AS NTS_AMT	"

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly
%>
<BODY BGCOLOR="#FFFFFF" onLoad="initializeScreen();">
<div style="display:none">
<%=BoraGetTag(Rs,"BORA_CONFIRM",1)%>
<%=BoraGetTag(Rs,"BORA_MODE",1)%>
<%=BoraGetTag(Rs,"BORA_SER",1)%>
<%=BoraGetTag(Rs,"COM_CODE",1)%>
<%=BoraGetTag(Rs,"BASE_YEAR",1)%>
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
								   ※장기집합투자증권저축공제 등록은 본인에 한해서만 등록 할 수 있습니다.<br>
								   ※주민번호 입력란을 더블클릭 하시면 등록된 대상자를 선택하실 수 있습니다.<br>
								   <!--※장기잡합투자증권저축공제는 2000.12.31 이전 가입한 연금에 대한 공제입니다.<br>
								   ※연금저축공제는 2001.01.01 이후 가입한 연금에 대한 공제입니다.<br>-->									   
			   </font>	
				<font color="red">									   
								   ※주민번호가 공란인 자료는 본인 및 부양가족등록에 먼저 등록 하셔야 합니다.<br>
								   ※처리결과가 "오류" 및 "공백"인 금액은 소득세액공제신고서 출력 및 연말정산에 반영되지 않습니다. 오류내역을 확인하여 주시기 바랍니다.<br>									   									   												   
						           ※국세청 전자파일 가져오기로 저장하신 금액은 수정이 불가 합니다.<br>
						           ※기타(회사지원 등)금액은 기타제외금액 항목에 입력하여 주시기 바랍니다.<br>  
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
<div align="center" ID="S2">
	<%
		sDef = ""
		sDef = sDef & " SELECT"
		sDef = sDef & "			 A.COM_CODE								AS COM_CODE				"
		sDef = sDef & "			,A.EMP_NO									AS EMP_NO				"
		sDef = sDef & "			,A.BASE_YEAR								AS BASE_YEAR			"
		sDef = sDef & "			,A.IDX											AS IDX					"
		sDef = sDef & "			,ISNULL(A.DATA_GUBUN,'')				AS DATA_GUBUN			"
		sDef = sDef & "			,ISNULL(A.DETAIL_GUBUN,'')			AS DETAIL_GUBUN			"
		sDef = sDef & "			,ISNULL(A.FC_CODE,'')					AS FC_CODE				"
		sDef = sDef & "			,ISNULL(A.FINANCE_COMPANY,'')	AS FINANCE_COMPANY		"
		sDef = sDef & "			,ISNULL(A.BANK_NO,'')					AS BANK_NO				"		
		sDef = sDef & "			,ISNULL(A.PAYMENT,0)					AS PAYMENT				"
		sDef = sDef & "			,ISNULL(A.DEDU_AMT,0)				AS DEDU_AMT				"							
		sDef = sDef & "			,ISNULL(A.EXCEPTION_AMT1,0)		AS EXCEPTION_AMT1		"	
		
		'주민등록번호,성명 추가 - 이웅 -2010.12.21-		
		sDef = sDef & "			,COMMON.DBO.F_GET_DECRYPT_JUMINNO_OLD_BACKUP(ISNULL(B.JUMIN_NO,''),'A010')			AS JUMIN_NO		"		
		sDef = sDef & "			,ISNULL(B.K_NAME,'')						AS K_NAME				"	
		sDef = sDef & "			,A.TAX_DEDU_NUM						AS TAX_DEDU_NUM			"							

		'전자파일,반영여부 추가 -이웅--2010.12.21-
		sDef = sDef & "			,ISNULL(A.E_FILE_YN,'')					AS E_FILE_YN			"
		
		sDef = sDef & "			,ISNULL(A.NTS_DATA_GUBUN,'')		AS NTS_DATA_GUBUN		"			
										
		'원본금액,입력금액 추가 -이웅-2010.12.27-							
		sDef = sDef & "			,ISNULL(A.E_PAYMENT,0)				AS E_PAYMENT			"							
		sDef = sDef & "			,ISNULL(A.I_PAYMENT,0)				AS I_PAYMENT			"
		sDef = sDef & "			,ISNULL(A.PAYMENT_EXC_2,0)		AS PAYMENT_EXC_2		"			
									
		sDef = sDef & "			,CASE 	WHEN ISNULL(A.I_PAYMENT,0) <> ISNULL(A.PAYMENT,0) - ISNULL(A.PAYMENT_EXC_2,0) THEN '<img border=0 src=../images/Modify_btn.gif>'	"
		sDef = sDef & "			 ELSE 	'<img border=0 src=../images/Modify_btn2.gif>' END AS	MODIFY_YN	"

		sDef = sDef & " FROM	TB6027 A"
		
		sDef = sDef & " 		LEFT OUTER JOIN TB6004 B ON ( A.COM_CODE = B.COM_CODE AND A.EMP_NO = B.EMP_NO AND A.BASE_YEAR = B.BASE_YEAR AND A.TAX_DEDU_NUM = B.NUM )"

		sDef = sDef & " WHERE"
		sDef = sDef & "			1 = 1"
		sDef = sDef & "			AND A.COM_CODE = '"& COM_CODE &"'	"
		sDef = sDef & "			AND A.EMP_NO = '"& EMP_NO &"' "
		sDef = sDef & "			AND A.BASE_YEAR = '"& BASE_YEAR &"' "
		sDef = sDef & "			AND A.DATA_GUBUN = 'A080' "
		sDef = sDef & "			AND ("
		sDef = sDef & "					('"& SEARCH_GUBUN &"' = 'A001' AND 1 = 1 )"
		sDef = sDef & "					OR"
		sDef = sDef & "					('"& SEARCH_GUBUN &"' = 'A002' AND ISNULL(A.I_PAYMENT,0) <> ISNULL(A.PAYMENT,0) - ISNULL(A.PAYMENT_EXC_2,0))	"
		sDef = sDef & "				)"		
		sDef = sDef & "	ORDER BY A.E_FILE_YN"
		sDef = sDef & "			,A.TAX_DEDU_NUM"
If UCase(session("user_id")) = "ALTOMA" then
'response.write sDef
'response.End
End if
		call BoraDetailSheetGen	(sDef, BoraInit, 30, 2)
	%>
</div>
<BR>
<div CLASS="BUTTON_DIV">
<table width=100%>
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
<%
	Rs.Close

	SDEF = ""	
	SDEF = SDEF & " EXEC P_FD06010_A002"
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

<%'=BoraGetTag(Rs,"WORKER_ANNUITY",3)%>
<%=BoraGetTag(Rs,"WORKER_ZIPHAP",3)%>
<%=BoraGetTag(Rs,"WORKER",3)%>

<%=BoraGetTag(Rs,"DUMMY_FIELD",3)%>
<%=BoraGetTag(Rs,"ADDDOCU_ZIPHAP",3)%>

<%=BoraGetTag(Rs,"ZIPHAP",3)%>
<%=BoraGetTag(Rs,"PAY_ZIPHAP",3)%>
<%=BoraGetTag(Rs,"NOTE_ZIPHAP",3)%>
<%=BoraGetTag(Rs,"WORKERNAME_ZIPHAP",3)%>
</div>
<!--
<DIV class="MASTER_DIV" align='center' id="S3">
<TABLE CLASS="BORAWRITETABLE" STYLE="WIDTH:800" border="1" bordercolor="#C3C3C3">
	<TR>
		<TD STYLE="WIDTH:13%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">대구분</TD>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">중구분</TD>
		<TD STYLE="WIDTH:8%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경전금액</TD>
		<TD STYLE="WIDTH:8%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">변경후금액</TD>
		<TD STYLE="WIDTH:29%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">정정사유</TD>	
		<TD STYLE="WIDTH:10%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1" ALIGN="CENTER">입력자</TD>
	</TR>
	<TR>
		<TD STYLE="WIDTH:13%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">장기집합투자증권저축공제</TD>
		<TD STYLE="WIDTH:12%; HEIGHT:30PX; BACKGROUND-COLOR:#E1E1E1;" ALIGN="CENTER">장기집합투자증권저축</TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"ZIPHAP",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:8%"><%'=BoraGetTag(Rs,"PAY_ZIPHAP",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:29%"><%'=BoraGetTag(Rs,"NOTE_ZIPHAP",3)%></TD>
		<TD ALIGN="LEFT"  CLASS="BORAWRITEDETAIL" STYLE="WIDTH:10%"><%'=BoraGetTag(Rs,"WORKERNAME_ZIPHAP",3)%></TD>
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
		<TD align="right"><Input type="button" HIDEFOCUS="true" tabindex=9999 value="닫기" class=CLOSE_BTN  id=CLOSE_BTN name=CLOSE_BTN ACCESSKEY="E" Onclick='javascript:self.close();' ></TD>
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
