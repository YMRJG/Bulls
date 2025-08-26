<%

   Com_Code1 = Request("Com_Code")         

'   Response.Write " Com_Code1 :" & Com_Code1	                  
   Base_Year = Request("Base_Year")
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
		SDEF = SDEF & " EXEC 		 P_FD08_OLD_YEARCALCU_DATA					"           
		SDEF = SDEF & " 				 @COM_CODE = '"& Com_Code1 &"'		"           
		SDEF = SDEF & " 				,@Base_Year = '2008'				"    
                                                                                

'	response.write sdef
'	response.end 	
	Set Rs = dbcon.execute(sDef)                                                  
                                                                                
%>                                                                              
<!--#include virtual="/PRINT/RsToXml.asp"-->													        
