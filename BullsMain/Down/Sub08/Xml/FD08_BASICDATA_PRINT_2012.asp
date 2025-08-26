<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->

<%
Set Doc = Server.CreateObject("MSXML2.DomDocument")  

   Com_Code = Request("Com_Code")                           
   Emp_No_From = Request("Emp_No_From")
   Emp_No_To = Request("Emp_No_To")     
   Base_Year = Request("Base_Year")

	'-- Server 이미지경로 (서버반영시 출력 할때는 주석처리한다)
	Up_Dir_Jpg= "D:\My_App\ASP1\Print\IMAGES\QR_CODE\"&COM_CODE&"\"&Emp_No_From&".JPG"    
	
	Set Fso = CreateObject("Scripting.FileSystemObject")
	
	If (Fso.FileExists(Up_Dir_Jpg)) Then
		QR_CODE = "" & HelloURLasp & "/Print/IMAGES/QR_CODE/" & Com_Code & "/"&Emp_No_From&".jpg"
	Else
		QR_CODE = "" 
	End If
	   	
	Set Fso = Nothing        
	
'Response.Write "   HelloURLasp     >>>>>"  &   HelloURLasp       & "<br>"      
'Response.End
                                                                              
'===================================================                            
' XML 객체 생성                                                                 
'===================================================

'		SDEF = ""
'		SDEF = SDEF & " UPDATE TB6006 "
'		SDEF = SDEF & " SET PRINT_YN = CONVERT(VARCHAR, GETDATE(), 120) "
'		SDEF = SDEF & " WHERE COM_CODE = '" & COM_CODE & "' "
'		SDEF = SDEF & " 	AND EMP_NO = '" & EMP_NO_FROM & "' "
'		SDEF = SDEF & " 	AND BASE_YEAR = '" & BASE_YEAR & "' "
'		
'		RESPONSE.WRITE SDEF
'		RESPONSE.END
		
'		Set Rs = dbcon.execute(sDef)

		SDEF = ""                                                                 
		SDEF = SDEF & " EXEC 		 P_FD08_BASICDATA_PRINT_2012											"           
		SDEF = SDEF & " 				 @COM_CODE = '"& Com_Code &"'					"           
		SDEF = SDEF & " 				,@EMP_NO = '"& Emp_No_From &"'				"           
		SDEF = SDEF & " 				,@Base_Year = '"& Base_Year &"'				"    
		SDEF = SDEF & " 				,@QR_CODE = '"& QR_CODE &"'				"    		
'		RESPONSE.WRITE SDEF
'		RESPONSE.END
                                                                                
	Set Rs = dbcon.execute(sDef)                                                  
                                                                                
%><!--#include virtual="/PRINT/RsToXml.asp"-->
