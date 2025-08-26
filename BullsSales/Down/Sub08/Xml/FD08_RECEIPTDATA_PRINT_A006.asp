<%
	Com_Code		= Request("Com_Code")
	Base_Year		= Request("Base_Year")
	MID_CALCU_YN	= Request("Year_Len")
	EMP_NO_FROM		= Request("Emp_No1")
	EMP_NO_TO		= Request("Emp_No2")
	Fac_Code_From	= Request("Fac_Code_From")
	Fac_Code_To		= Request("Fac_Code_To")
	Print_Page		= Request("Print_Page")
	PRINT_DATE		= Request("Base_Ymd")
	Rcpt_Gubun		= Request("Rcpt_Gubun")
	Jik_In			= Request("Jik_In")
	Target_All		= Request("Target_All")
%>

<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->

<% 
Up_Dir_Gif = "D:\My_App\asp1\Mnu08\Image\"&Com_Code&"\A001\"&Com_Code&".gif"
Up_Dir_Jpg = "D:\My_App\asp1\Mnu08\Image\"&Com_Code&"\A001\"&Com_Code&".jpg"

Set Fso = CreateObject("Scripting.FileSystemObject")

If (Fso.FileExists(Up_Dir_Gif)) Then
	Jik_In = "" & HelloURLasp & "/Mnu08/Image/"&Com_Code&"/A001/"&Com_Code&".gif"
ElseIf (Fso.FileExists(Up_Dir_Jpg)) Then
	Jik_In = "" & HelloURLasp & "/Mnu08/Image/"&Com_Code&"/A001/"&Com_Code&".jpg"
Else
	Jik_In = "" & HelloURLasp & "/image/blank.gif"
End If
   	
Set Fso = Nothing

If Target_All = "On" Then 

	EMP_NO_FROM	= "0000000000"
	EMP_NO_TO	= "ZZZZZZZZZZ"

End If 

'===================================================                            
'	XML 객체 생성                                                                 
'	정산결과내역, 원천징수영수증, 원천징수부 모두 같은 프로시저를 사용한다
'===================================================                            
Set Doc = Server.CreateObject("MSXML2.DomDocument")

	sDef = ""
	sDef = sDef & "		EXEC	P_YEAR_RESULT_BUSINESS_MAIN_2			"
	sDef = sDef & " 			 @COM_CODE		= '" & COM_CODE &"'		"			'회사코드
	sDef = sDef & " 			,@BASE_YEAR		= '" & BASE_YEAR &"'	"			'기준년도
	sDef = sDef & " 			,@MID_CALCU_YN	= '" & MID_CALCU_YN &"'	"			'중도정산여부
	sDef = sDef & " 			,@EMP_NO_FROM	= '" & EMP_NO_FROM &"'	"			'From사번
	sDef = sDef & " 			,@EMP_NO_TO		= '" & EMP_NO_TO &"'	"			'To사번
	sDef = sDef & " 			,@FAC_CODE_FROM	= '" & FAC_CODE_FROM &"'"			'From사업장
	sDef = sDef & " 			,@FAC_CODE_TO	= '" & FAC_CODE_TO &"'	"			'To사업장
	sDef = sDef & " 			,@PRINT_PAGE	= '" & PRINT_PAGE &"'	"			'출력Page
	sDef = sDef & " 			,@PRINT_DATE	= '" & PRINT_DATE &"'	"			'영수일자
	sDef = sDef & " 			,@RCPT_GUBUN	= '" & RCPT_GUBUN &"'	"			'영수구분 A001:발행자보고용 A002:소득자보관용 A003:발행자보관용
	sDef = sDef & " 			,@JIK_IN		= '" & JIK_IN &"'		"			'직인

 
	Set Rs = Dbcon.Execute(sDef)
	
'Response.Write "sDef >>>> " & sDef & "<br>"
'Response.End	

%><!--#include virtual="/PRINT/RsToXml.asp"-->
