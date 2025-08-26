<% Com_Code = Request("Com_Code") %>

<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->

<%

Dim	COM_CODE	,EMP_NO		,BASE_YAER,	i


'===================================================
' XML 객체 생성
'===================================================
Set Doc = Server.CreateObject("MSXML2.DomDocument")

COM_CODE = REQUEST("COM_CODE")
EMP_NO = REQUEST("EMP_NO")
Base_Year = REQUEST("Base_Year")


'***************************************************메인쿼리*****************************************************************

	sDef = ""
	sDef = sDef & " P_YEAR_CALCU_REPORT_SUB1_2006	 '"& COM_CODE &"'"                                 
	sDef = sDef & " 				 ,'"& EMP_NO &"'"				   
	sDef = sDef & " 				 ,'"& Base_Year &"'"				   
	sDef = sDef & " 				 ,'A020'"	

'	RESPONSE.WRITE SDEF
'	RESPONSE.END
	
	Set Rs = dbcon.execute(sDef)
'***************************************************메인쿼리끝***************************************************************
Rs.Save Doc, 1 'adPersistXML

'===================================================
' 응답 속성 설정
'===================================================
Response.ContentType = "text/xml"
' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf
%>

<ROOT>
<%
	 i = 2
	 While Not Rs.EOF 
	 
 %>

	<DETAIL>
		<IDX_NO>			<%=i%>						</IDX_NO>
		<EMP_COUNT>			<%=RS("EMP_COUNT")%>              		</EMP_COUNT>              
		<SUM_INSU_NTS_AMT>             	<%=RS("SUM_INSU_NTS_AMT")%>       		</SUM_INSU_NTS_AMT>       
		<SUM_INSU_ETC_AMT>             	<%=RS("SUM_INSU_ETC_AMT")%>       		</SUM_INSU_ETC_AMT>       
		<SUM_MEDI_NTS_AMT>             	<%=RS("SUM_MEDI_NTS_AMT")%>       		</SUM_MEDI_NTS_AMT>       
		<SUM_MEDI_ETC_AMT>             	<%=RS("SUM_MEDI_ETC_AMT")%>       		</SUM_MEDI_ETC_AMT>       
		<SUM_EDU_NTS_AMT>              	<%=RS("SUM_EDU_NTS_AMT")%>        		</SUM_EDU_NTS_AMT>        
		<SUM_EDU_ETC_AMT>              	<%=RS("SUM_EDU_ETC_AMT")%>        		</SUM_EDU_ETC_AMT>        
		<SUM_CREDIT_NTS_AMT>           	<%=RS("SUM_CREDIT_NTS_AMT")%>     		</SUM_CREDIT_NTS_AMT>     
		<SUM_CREDIT_ETC_AMT>           	<%=RS("SUM_CREDIT_ETC_AMT")%>     		</SUM_CREDIT_ETC_AMT>     
		<SUM_CASH_NTS_AMT>             	<%=RS("SUM_CASH_NTS_AMT")%>       		</SUM_CASH_NTS_AMT>       
		<SUM_CASH_ETC_AMT>             	<%=RS("SUM_CASH_ETC_AMT")%>       		</SUM_CASH_ETC_AMT>       
		<SUM_DONATION_NTS_AMT>         	<%=RS("SUM_DONATION_NTS_AMT")%>   		</SUM_DONATION_NTS_AMT>   
		<SUM_DONATION_ETC_AMT>         	<%=RS("SUM_DONATION_ETC_AMT")%>   		</SUM_DONATION_ETC_AMT>   
		<ME_RELATION>                  	<%=RS("ME_RELATION")%>            		</ME_RELATION>            
		<ME_FOREIGNER>                 	<%=RS("ME_FOREIGNER")%>           		</ME_FOREIGNER>           
		<ME_K_NAME>                    	<%=RS("ME_K_NAME")%>              		</ME_K_NAME>              
		<ME_JUMIN_NO>                  	<%=RS("ME_JUMIN_NO")%>            		</ME_JUMIN_NO>            
		<ME_BASIC>                     	<%=RS("ME_BASIC")%>               		</ME_BASIC>               
		<ME_HANDI>                     	<%=RS("ME_HANDI")%>               		</ME_HANDI>               
		<ME_BABY>                      	<%=RS("ME_BABY")%>                		</ME_BABY>                
		<ME_INSU_NTS_AMT>              	<%=RS("ME_INSU_NTS_AMT")%>        		</ME_INSU_NTS_AMT>        
		<ME_INSU_ETC_AMT>              	<%=RS("ME_INSU_ETC_AMT")%>        		</ME_INSU_ETC_AMT>        
		<ME_MEDI_NTS_AMT>              	<%=RS("ME_MEDI_NTS_AMT")%>        		</ME_MEDI_NTS_AMT>        
		<ME_MEDI_ETC_AMT>              	<%=RS("ME_MEDI_ETC_AMT")%>        		</ME_MEDI_ETC_AMT>        
		<ME_EDU_NTS_AMT>               	<%=RS("ME_EDU_NTS_AMT")%>         		</ME_EDU_NTS_AMT>         
		<ME_EDU_ETC_AMT>               	<%=RS("ME_EDU_ETC_AMT")%>         		</ME_EDU_ETC_AMT>         
		<ME_CREDIT_NTS_AMT>            	<%=RS("ME_CREDIT_NTS_AMT")%>      		</ME_CREDIT_NTS_AMT>      
		<ME_CREDIT_ETC_AMT>            	<%=RS("ME_CREDIT_ETC_AMT")%>      		</ME_CREDIT_ETC_AMT>      
		<ME_CASH_NTS_AMT>              	<%=RS("ME_CASH_NTS_AMT")%>        		</ME_CASH_NTS_AMT>        
		<ME_CASH_ETC_AMT>              	<%=RS("ME_CASH_ETC_AMT")%>        		</ME_CASH_ETC_AMT>        
		<ME_DONATION_NTS_AMT>          	<%=RS("ME_DONATION_NTS_AMT")%>    		</ME_DONATION_NTS_AMT>    
		<ME_DONATION_ETC_AMT>          	<%=RS("ME_DONATION_ETC_AMT")%>    		</ME_DONATION_ETC_AMT>    
		<FAMILY_RELATION>              	<%=RS("FAMILY_RELATION")%>        		</FAMILY_RELATION>        
		<FAMILY_FOREIGNER>             	<%=RS("FAMILY_FOREIGNER")%>       		</FAMILY_FOREIGNER>       
		<FAMILY_K_NAME>                	<%=RS("FAMILY_K_NAME")%>          		</FAMILY_K_NAME>          
		<FAMILY_JUMIN_NO>              	<%=RS("FAMILY_JUMIN_NO")%>        		</FAMILY_JUMIN_NO>        
		<FAMILY_BASIC>                 	<%=RS("FAMILY_BASIC")%>           		</FAMILY_BASIC>           
		<FAMILY_HANDI>                 	<%=RS("FAMILY_HANDI")%>           		</FAMILY_HANDI>           
		<FAMILY_BABY>                  	<%=RS("FAMILY_BABY")%>            		</FAMILY_BABY>            
		<FAMILY_INSU_NTS_AMT>          	<%=RS("FAMILY_INSU_NTS_AMT")%>    		</FAMILY_INSU_NTS_AMT>    
		<FAMILY_INSU_ETC_AMT>          	<%=RS("FAMILY_INSU_ETC_AMT")%>    		</FAMILY_INSU_ETC_AMT>    
		<FAMILY_MEDI_NTS_AMT>          	<%=RS("FAMILY_MEDI_NTS_AMT")%>    		</FAMILY_MEDI_NTS_AMT>    
		<FAMILY_MEDI_ETC_AMT>          	<%=RS("FAMILY_MEDI_ETC_AMT")%>    		</FAMILY_MEDI_ETC_AMT>    
		<FAMILY_EDU_NTS_AMT>           	<%=RS("FAMILY_EDU_NTS_AMT")%>     		</FAMILY_EDU_NTS_AMT>     
		<FAMILY_EDU_ETC_AMT>           	<%=RS("FAMILY_EDU_ETC_AMT")%>     		</FAMILY_EDU_ETC_AMT>     
		<FAMILY_CREDIT_NTS_AMT>        	<%=RS("FAMILY_CREDIT_NTS_AMT")%>  		</FAMILY_CREDIT_NTS_AMT>  
		<FAMILY_CREDIT_ETC_AMT>        	<%=RS("FAMILY_CREDIT_ETC_AMT")%>  		</FAMILY_CREDIT_ETC_AMT>  
		<FAMILY_CASH_NTS_AMT>          	<%=RS("FAMILY_CASH_NTS_AMT")%>    		</FAMILY_CASH_NTS_AMT>    
		<FAMILY_CASH_ETC_AMT>          	<%=RS("FAMILY_CASH_ETC_AMT")%>    		</FAMILY_CASH_ETC_AMT>    
		<FAMILY_DONATION_NTS_AMT>      	<%=RS("FAMILY_DONATION_NTS_AMT")%>		</FAMILY_DONATION_NTS_AMT>
		<FAMILY_DONATION_ETC_AMT>      	<%=RS("FAMILY_DONATION_ETC_AMT")%>		</FAMILY_DONATION_ETC_AMT>	


	</DETAIL><% Rs.MoveNext
	i = i + 1
	 
wEnd %></ROOT><%
Set Rs = Nothing
Set Doc = Nothing
%>
<!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
