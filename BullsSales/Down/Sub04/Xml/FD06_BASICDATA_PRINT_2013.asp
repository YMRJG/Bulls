<!--#include virtual="/COMMON/DBConnect.asp"-->                                 
<!--#include virtual = "/Common/RevReportPara.asp"-->                           
<!--#include virtual="/HelloInc/HelloGlobal.asp"-->                             
                                                                                
<%                       

'===================================================                            
' XML 객체 생성                                                                 
'===================================================                            
Set Doc = Server.CreateObject("MSXML2.DomDocument")  	     
                                                       
     Com_Code = Request("Com_Code")                           
     Emp_No_From = Request("Emp_No_From")
     Emp_No_To = Request("Emp_No_To")     
     Base_Year = Request("Base_Year")
     
	'-- Local 이미지경로 (서버반영시 출력 할때는 주석처리한다)
	'Up_Dir_Jpg= "D:\MY_APP\REPORTSRV\IMAGES\QR_CODE\"&COM_CODE&"\"&Emp_No_From&".JPG"      
	
	'-- Server 이미지경로 (로컬반영시 출력 할때는 주석처리한다)
	Up_Dir_Jpg= "D:\REPORT_FILE\IMAGES\QR_CODE\"&COM_CODE&"\"&Emp_No_From&".JPG"      
	
	
	Set Fso = CreateObject("Scripting.FileSystemObject")
	
	If (Fso.FileExists(Up_Dir_Jpg)) Then
		QR_CODE = "" & HELLOURLINSARPT & "/IMAGES/QR_CODE/"&COM_CODE&"/"&Emp_No_From&".JPG"
	Else
		QR_CODE = ""
	End If

	Set Fso = Nothing 
	
	SDEF = ""                                                                 
	SDEF = SDEF & " EXEC P_FD06_BASICDATA_PRINT_2013											"           
	SDEF = SDEF & " 				 @COM_CODE = '"& Com_Code &"'					"           
	SDEF = SDEF & " 				,@EMP_NO = '"& Emp_No_From &"'				"           
	SDEF = SDEF & " 				,@Base_Year = '"& Base_Year &"'				"     
	SDEF = SDEF & " 				,@QR_CODE = '"& QR_CODE &"'				"    	
	
	'response.write QR_CODE
	'response.end
			
	Set Rs = dbcon.execute(sDef)                                                  

%><!--#include virtual="/REXPRESS/RsToXml.asp"-->												        
