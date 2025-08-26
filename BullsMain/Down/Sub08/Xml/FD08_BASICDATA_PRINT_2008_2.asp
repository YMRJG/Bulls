<%

   Com_Code = Request("Com_Code")                           
   Emp_No_From = Request("Emp_No_From")
   Emp_No_To = Request("Emp_No_To")     
   Base_Year = Request("Base_Year")
	 Ser_From = Request("Ser_From")
	 Ser_To = Request("Ser_To")   
   
%>

<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%                                                                              
                                                                                
'===================================================                            
' XML 객체 생성                                                                 
'===================================================                            
Set Doc = Server.CreateObject("MSXML2.DomDocument")                             
                                                                                
		SDEF = ""                                                                 
		SDEF = SDEF & " EXEC 		 P_FD08_BASICDATA_PRINT_2							"           
		SDEF = SDEF & " 				 @COM_CODE = '"& Com_Code &"'					"           
		SDEF = SDEF & " 				,@EMP_NO = '"& Emp_No_From &"'				"           
		SDEF = SDEF & " 				,@Base_Year = '"& Base_Year &"'				"    
		SDEF = SDEF & " 				,@Ser_From = '"& Ser_From &"'				"    
		SDEF = SDEF & " 				,@Ser_To = '"& Ser_To &"'				"    				
                                                                                
	Set Rs = dbcon.execute(sDef)                                                  
                                                                                
%>                                                                              
<!--#include virtual="/PRINT/RsToXml.asp"-->													        
