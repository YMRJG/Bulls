<!--#include file="../dbCon/Dbcon.asp"-->
<!--#include virtual="/Helloinc/HelloGlobal.asp"-->
<!--#include file="FD11_Img_Handl.asp"-->
<%
Dim sDef,	Rs,	Base_Year,	Num
Dim Docu_Type,	Docu_Send_Date,	Docu_Send_Type
Dim Receipt_Yn,	Submit_Yn,	Process

Process = Request("Process")
Com_Code = Request("Com_Code")
Base_Year = Request("Base_Year")
Emp_No = Request("Emp_No")
Num = Request("Num")

Docu_Type = Request("Docu_Type")
Docu_Send_Date = Request("Docu_Send_Date")
Docu_Send_Type = Request("Docu_Send_Type")


sDef = ""
sDef = sDef & " Exec Common.dbo.P_FD11021_A001 "
sDef = sDef & " 		 @PROCESS			= '"& PROCESS &"'"
sDef = sDef & " 		,@COM_CODE			= '"& COM_CODE &"'"
sDef = sDef & " 		,@BASE_YEAR			= '"& BASE_YEAR &"'"
sDef = sDef & " 		,@EMP_NO			= '"& EMP_NO &"'"
sDef = sDef & " 		,@NUM				= '"& NUM &"'"
sDef = sDef & " 		,@DOCU_TYPE			= '"& DOCU_TYPE &"'"
sDef = sDef & " 		,@DOCU_SEND_DATE	= '"& DOCU_SEND_DATE &"'"
sDef = sDef & " 		,@DOCU_SEND_TYPE	= '"& DOCU_SEND_TYPE &"'"
sDef = sDef & " 		,@USER_ID			= '"& EMP_NO &"'"

Dbcon.Execute (sDef)


If Dbcon.Errors.Count > 0 then
%>
	<script language='javascript'>
		alert("<%= Dbcon.Errors.item(0).Description %>");
		history.back(-1);
	</script>
<%	
	Response.End
Else
%>
	<script langauge="javascript">
		opener.form.submit();
		alert("처리되었습니다!");
		window.close();
	</script>
<%
End If

	
Dbcon.Close
Set Dbcon = Nothing
%>




