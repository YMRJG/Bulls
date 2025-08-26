<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%

Server.ScriptTimeOut = 600

'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

Com_Code = MyRequest(Request("Com_Code"),"x") 
Base_Yymm = MyRequest(Request("Base_Yymm"),"x")
Fac_Code_To = MyRequest(Request("Fac_Code_To"),"x")
Fac_Code_From = MyRequest(Request("Fac_Code_From"),"x")
Rcpt_Gubun = MyRequest(Request("Rcpt_Gubun"),"x")
Jumin_No = MyRequest(Request("Jumin_No"),"x")

'/**** A001:발행자보고용 A002:소득자보관용 A003:발행자 보관용  ALL:모두출력 ****/

If Rcpt_Gubun = "" Then
	Rcpt_Gubun = "A002"
End If 

Up_Dir_Gif = "D:\My_App\ASP1\images\Com_Sign\FD12\"&COM_CODE&"\A003\"&Com_Code&".gif"
Up_Dir_Jpg = "D:\My_App\ASP1\images\Com_Sign\FD12\"&COM_CODE&"\A003\"&Com_Code&".jpg"

Set Fso = CreateObject("Scripting.FileSystemObject")

If (Fso.FileExists(Up_Dir_Gif)) Then
	Jik_In = "" & HelloURLPaycentero & "/images/Com_Sign/FD12/"&COM_CODE&"/A003/" & Com_Code & ".gif"
ElseIf (Fso.FileExists(Up_Dir_Jpg)) Then
	Jik_In = "" & HelloURLPaycentero & "/images/Com_Sign/FD12/"&COM_CODE&"/A003/" & Com_Code & ".jpg"
Else
	Jik_In = "" 
End If

Set Fso = Nothing


'***************************************************메인쿼리*****************************************************************
sDef = ""
sDef = sDef & " EXEC P_TAX_0014_A003_XML 																"
sDef = sDef & "														 @COM_CODE = '"& COM_CODE &"'	"
sDef = sDef & "														,@JUMIN_NO = '"& JUMIN_NO &"'	"
sDef = sDef & "														,@FAC_CODE_FROM = '"& FAC_CODE_FROM &"'	"
sDef = sDef & "														,@FAC_CODE_TO = '"& FAC_CODE_TO &"'	"
sDef = sDef & "														,@RCPT_GUBUN = '"& RCPT_GUBUN &"'	"
sDef = sDef & "														,@BASE_YEAR = '"& BASE_YYMM &"'	"
sDef = sDef & "														,@JIK_IN = '"& JIK_IN &"'	"
'RESPONSE.WRITE SDEF
'RESPONSE.END 



'***************************************************메인쿼리끝***************************************************************

%><!--#include file="../../RsToXml.asp"-->
