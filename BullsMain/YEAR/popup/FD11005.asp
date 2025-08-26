<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/COMMON/BoraScript.asp"-->
<html>
<head>
<title>보험료공제등록</title>
<link href="/common/basic.css" rel="stylesheet" type="text/css">
<meta http-equiv="Content-Type" content="text/html; charset=euc-kr">
<%	
	DIM COM_CODE	,BASE_YEAR	,EMP_NO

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
	IF BASE_YEAR = "" THEN
		BASE_YEAR = "2006"
	END IF	
	
	sDef = ""                              
	sDef = sDef & " SELECT	 ''					AS BORA_CONFIRM"
	sDef = sDef & "			,''					AS BORA_MODE"
	sDef = sDef & "			,1					AS BORA_SER"
	sDef = sDef & "			,'"& COM_CODE &"'	AS COM_CODE"
	sDef = sDef & "			,'"& BASE_YEAR &"'	AS BASE_YEAR"
	sDef = sDef & "			,'"& EMP_NO &"'		AS EMP_NO"

	Rs.Open sDef, DBCon, adOpenForwardOnly , adLockReadOnly

%>
<script language="javascript">

/******* 자료사전 *******/
function dataViewerSet(fieldName)
{

		/**** 사원번호자료사전 *****/
		if(fieldName == "S2_JUMIN_NO"){
			var BoraData = new DataDictionary("D_TB6004_1_2006");
			BoraData.addCondition(new Condition("A.BASE_YEAR", OPERATION_EQUALS,"'" + getValue("S1_BASE_YEAR") + "'"));
			BoraData.addPara("PARA1", getValue("S1_BASE_YEAR"));
			BoraData.addPara("EMP_NO",getValue("S1_EMP_NO"));
			BoraData.addMapping("S2_JUMIN_NO", "JUMIN_NO");
			BoraData.addMapping("S2_K_NAME", "K_NAME");
			BoraData.addMapping("S2_TAX_DEDU_NUM", "NUM");
			
			BoraData.addCurrentField("A.JUMIN_NO");
			BoraData.addSecondField("A.K_NAME");

			BoraData.addSheetWidth("400");
			BoraData.addSheetHeight("500");
			return BoraData;
		}
		

}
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

function beforeSendData(){

	var rcnt = BoraScreen.getScreenInfo(2, "record_counter");
	for(var i=1;i<=rcnt;i++){
		var conf = getFieldValue("S2_BORA_CONFIRM",i);
		
		if(conf=="Y"){
			var jno = getFieldValue("S2_JUMIN_NO",i);
			var ndg = getFieldValue("S2_NTS_DATA_GUBUN",i);
			var eia = getFieldValue("S2_ETC_INSU_AMT",i);
			var hia = getFieldValue("S2_HANDI_INSU_AMT",i);
			
			while(eia.indexOf(",")!=-1){
			eia = eia.replace(",","");
			}
			while(hia.indexOf(",")!=-1){
			hia = hia.replace(",","");
			}

			if(Jumin_Check(jno)){
			}else{
				alert("주민번호가 잘못되었습니다");		
				document.getElementById("S2_TROW" + i + "_JUMIN_NO").focus();		
				return false;			
			}
			
			if(ndg == ""){
				alert("국세청자료 선택은 필수입니다");		
				document.getElementById("S2_TROW" + i + "_NTS_DATA_GUBUN").focus();		
				return false;			
			}
			
			//일반보험료 또는 장애인전용 둘중하나에는 금액이 존재해야 함.
			//if( eval(eia) + eval(hia) == 0 ) {
			//	alert("일반보험료 또는 장애인전용 둘 중 한곳은 보험료 금액을 입력하여야 합니다.");		
			//	document.getElementById("S2_TROW" + i + "_ETC_INSU_AMT").focus();		
			//	return false;			
			//}
		}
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
	var BoraData = new DataDictionary("G_FD11005_1");
	BoraData.sheet = "1";
	BoraData.controltype = "F";
	BoraData.addPara("PARA1",getValue("S1_BASE_YEAR"));
	BoraData.addPara("PARA2",getValue("S1_EMP_NO"));
	var DataValue = SelectData(BoraData);
	
	var EtcInsuAmt = SelectValue(DataValue,"ETC_INSU_AMT");
	var HandiInsuAmt = SelectValue(DataValue,"HANDI_INSU_AMT");

	if(opener!=null){
		if (opener.form.Etc_Insu_Amt != null){
			
			opener.form.Etc_Insu_Amt.value = addComma(EtcInsuAmt);
			if(EtcInsuAmt==0 && HandiInsuAmt==0){
				opener.form.Etc_Insu_Amt.readOnly = false;
				opener.form.Etc_Insu_Amt.style.borderStyle = "solid";
			}else{
				opener.form.Etc_Insu_Amt.readOnly = true;
				opener.form.Etc_Insu_Amt.style.borderStyle = "none";
			}
		}	
		if (opener.form.Handi_Insu_Amt != null){
			opener.form.Handi_Insu_Amt.value = addComma(HandiInsuAmt);
			if(EtcInsuAmt==0 && HandiInsuAmt==0){
				opener.form.Handi_Insu_Amt.readOnly = false;
				opener.form.Handi_Insu_Amt.style.borderStyle = "solid";
			}else{
				opener.form.Handi_Insu_Amt.readOnly = true;
				opener.form.Handi_Insu_Amt.style.borderStyle = "none";
			}			
		}	
	}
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
<BODY BGCOLOR="#FFFFFF" onload="initializeScreen();">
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
				<font color="blue">※주민번호 입력란을 더블클릭하시면 등록된 부양가족을 선택하실 수 있습니다.</font><br>
				<font color="red">※삭제시에는 삭제할 항목을 체크후 삭제버튼을 클릭하세요.</font><br>
		</td>
	</TR>	
</TABLE>
</div>

<div align="center" ID="S2">
<%	
		sDef = ""
		sDef = sDef & " SELECT	"
		sDef = sDef & " 		 A.COM_CODE"
		sDef = sDef & " 		,A.EMP_NO"
		sDef = sDef & " 		,A.BASE_YEAR"
		sDef = sDef & " 		,A.IDX"
		sDef = sDef & " 		,A.ETC_INSU_AMT"
		sDef = sDef & " 		,A.HANDI_INSU_AMT"
		sDef = sDef & " 		,A.NTS_DATA_GUBUN"
		sDef = sDef & " 		,A.TAX_DEDU_NUM"
		sDef = sDef & " 		,B.K_NAME"
		sDef = sDef & " 		,B.JUMIN_NO"
		sDef = sDef & " FROM	TB6015 A	"
		sDef = sDef & "			LEFT OUTER JOIN TB6004 B"
		sDef = sDef & "			ON A.TAX_DEDU_NUM = B.NUM"
		sDef = sDeF & "			AND A.COM_CODE = B.COM_CODE"
		sDef = sDeF & "			AND A.EMP_NO = B.EMP_NO"
		sDef = sDef	& "			AND A.BASE_YEAR = B.BASE_YEAR"
		sDef = sDef & " WHERE	1=1			"
		sDef = sDef & "		AND A.COM_CODE = '"& COM_CODE &"'"
		sDef = sDef & "		AND A.BASE_YEAR = '"& BASE_YEAR &"'"
		sDef = sDef & "		AND A.EMP_NO = '"& EMP_NO &"'"

		call BoraDetailSheetGen	(sDef, BoraInit, 31, 2)    

%>
</div>
<!--#include virtual="/COMMON/BoraBottom.asp"-->
</BODY>
</html>


