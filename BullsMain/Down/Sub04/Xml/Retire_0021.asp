<% 'Com_Code = Request("Com_Code") %>

<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

'COM_CODE = Request("Com_Code")
EMP_NO = Request("Emp_No")
BASE_YYMM = Left(Request("Base_Yymm"),7)
RETIRE_DATE = Left(Request("Base_Yymm"),10)
RCPT_GUBUN = Request("Rcpt_Gubun")
PRINT_DATE = Request("Print_Date")

'===================================================
' 응답 속성 설정
'===================================================
Response.ContentType = "text/xml"

'===================================================
' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf

'******************************************************************************************************************

	sDef = ""
	sDef = sDef & "		EXEC P_RETIRE_0021_PRINT "
	sDef = sDef & " 			 @COM_CODE = '" & COM_CODE &"'				"
	sDef = sDef & " 			,@EMP_NO = '" & EMP_NO &"'						"
	sDef = sDef & " 			,@BASE_YYMM = '" & BASE_YYMM &"'			"
	sDef = sDef & " 			,@RETIRE_DATE = '" & RETIRE_DATE &"'			"
	sDef = sDef & " 			,@PRINT_DATE = '" & PRINT_DATE	&"'   "
	sDef = sDef & " 			,@RCPT_GUBUN = '" & RCPT_GUBUN &"'		"

'	RESPONSE.WRITE SDEF
  'RESPONSE.END

	Set Rs = Dbcon.Execute(sDef)

%>

<DETAIL>
	<COM_CODE>		<%=RS("COM_CODE")%>     		</COM_CODE>                 
		<EMP_NO>                <%=RS("EMP_NO")%>                      </EMP_NO>             
		<REGI_NO>               <%=RS("REGI_NO")%>                     </REGI_NO>            
		<COM_NAME>		<%="<![CDATA[" & Rs("COM_NAME") & "]]>"%>	</COM_NAME>		
		<BOSS_NAME>		<%="<![CDATA[" & Rs("BOSS_NAME") & "]]>"%>	</BOSS_NAME>				
		<BUBIN_NUM>             <%=RS("BUBIN_NUM")%>                   </BUBIN_NUM>          
		<COM_ADDR>		<%="<![CDATA[" & Rs("COM_ADDR") & "]]>"%>	</COM_ADDR>				
		<K_NAME>		<%="<![CDATA[" & Rs("K_NAME") & "]]>"%>	</K_NAME>				
		<JUMIN_NO>              <%=RS("JUMIN_NO")%>                    </JUMIN_NO>           
		<ADDRESS>		<%="<![CDATA[" & Rs("ADDRESS") & "]]>"%>	</ADDRESS>						
		<BASE_SDATE>             <%=RS("BASE_SDATE")%>                   </BASE_SDATE>          
		<BASE_EDATE>             <%=RS("BASE_EDATE")%>                   </BASE_EDATE>          		
		<OLD_COM_NAME1>		<%="<![CDATA[" & Rs("OLD_COM_NAME_1") & "]]>"%>	</OLD_COM_NAME1>						
		<OLD_COM_NAME2>		<%="<![CDATA[" & Rs("OLD_COM_NAME_2") & "]]>"%>	</OLD_COM_NAME2>								
		<OLD_REGI_NO1>          <%=RS("OLD_REGI_NUM_1")%>                </OLD_REGI_NO1>       
		<OLD_REGI_NO2>          <%=RS("OLD_REGI_NUM_2")%>                </OLD_REGI_NO2>       
		<RETIRE_PAY>            <%=RS("RETIRE_PAY")%>                  </RETIRE_PAY>         
		<OLD_RETIRE_PAY1>       <%=RS("OLD_GPAY_1")%>             </OLD_RETIRE_PAY1>    
		<OLD_RETIRE_PAY2>       <%=RS("OLD_GPAY_2")%>             </OLD_RETIRE_PAY2>    
		<TOT_RERITE_PAY>        <%=RS("TOT_RERITE_PAY")%>              </TOT_RERITE_PAY>     
		<ADD_PAY>               <%=RS("ADD_PAY")%>                     </ADD_PAY>            
		<OLD_ADD_PAY1>          <%=RS("OLD_HONR_GPAY_1")%>                </OLD_ADD_PAY1>       
		<OLD_ADD_PAY2>          <%=RS("OLD_HONR_GPAY_2")%>                </OLD_ADD_PAY2>       
		<TOT_ADD_PAY>           <%=RS("TOT_ADD_PAY")%>                 </TOT_ADD_PAY>        
		<LUMP_SUM_PAY>          <%=RS("LUMP_SUM_PAY")%>                </LUMP_SUM_PAY>       
		<OLD_LUMP_SUM_PAY1>     <%=RS("OLD_LUMP_SUM_PAY1")%>           </OLD_LUMP_SUM_PAY1>  
		<OLD_LUMP_SUM_PAY2>     <%=RS("OLD_LUMP_SUM_PAY1")%>           </OLD_LUMP_SUM_PAY2>  
		<TOT_LUMP_SUM_PAY>      <%=RS("TOT_LUMP_SUM_PAY")%>            </TOT_LUMP_SUM_PAY>   
		<GPAY>                  <%=RS("GPAY")%>                        </GPAY>               
		<OLD_GPAY1>             <%=RS("OLD_GPAY1")%>                   </OLD_GPAY1>          
		<OLD_GPAY2>             <%=RS("OLD_GPAY2")%>                   </OLD_GPAY2>          
		<TOT_GPAY>              <%=RS("TOT_GPAY")%>                    </TOT_GPAY>  
		<ENTER_DATE>            <%=RS("ENTER_DATE")%>                  </ENTER_DATE>         
		<RETIRE_DATE>           <%=RS("RETIRE_DATE")%>                 </RETIRE_DATE>        
		<WORK_MONTH>           <%=RS("WORK_MONTH")%>                   </WORK_MONTH>        		
		<NON_APP_MONTH>        <%=RS("NON_APP_MONTH")%>             	 </NON_APP_MONTH>
		<DUPLI_MONTH>          <%=RS("DUPLI_MONTH")%>            			 </DUPLI_MONTH>		
		<WORK_YEAR>         	 <%=RS("WORK_YEAR")%>            			 	 </WORK_YEAR>				
		<EXLAW_ENTER_DATE>                 </EXLAW_ENTER_DATE>						
		<EXLAW_RETIRE_DATE>               </EXLAW_RETIRE_DATE>						
		<EXLAW_WORK_MONTH>                 </EXLAW_WORK_MONTH>						
		<EXLAW_NON_APP_MONTH>           </EXLAW_NON_APP_MONTH>						
		<RP_COM_NAME>          <%=RS("RP_COM_NAME")%>            			</RP_COM_NAME>														
		<RP_REGI_NO>           <%=RS("RP_REGI_NO")%>            			</RP_REGI_NO>														
		<RP_BANK_NO>           <%=RS("RP_BANK_NO")%>            			</RP_BANK_NO>														
		<RP_TAXDELAY_AMT>      <%=RS("RP_TAXDELAY_AMT")%>            	</RP_TAXDELAY_AMT>														
		<RP_TRANSFER_DATE>     <%=RS("RP_TRANSFER_DATE")%>            </RP_TRANSFER_DATE>														
		<JIK_IN>          			<%=JIK_IN%>                						 </JIK_IN>       				
		<RETIRE_CAUSE_1>				<%=RS("RETIRE_CAUSE_1")%>							 </RETIRE_CAUSE_1>		
		<RETIRE_CAUSE_2>				<%=RS("RETIRE_CAUSE_2")%>							 </RETIRE_CAUSE_2>		
		<RETIRE_CAUSE_3>				<%=RS("RETIRE_CAUSE_3")%>							 </RETIRE_CAUSE_3>		
		<RETIRE_CAUSE_4>				<%=RS("RETIRE_CAUSE_4")%>							 </RETIRE_CAUSE_4>		
		<RETIRE_CAUSE_5>				<%=RS("RETIRE_CAUSE_5")%>							 </RETIRE_CAUSE_5>		
		<RETIRE_CAUSE_6>				<%=RS("RETIRE_CAUSE_6")%>							 </RETIRE_CAUSE_6>			
		<PRINT_DATE>            <%=RS("PRINT_DATE")%>                  </PRINT_DATE>         
		<INOUT_GUBUN1>          <%=RS("INOUT_GUBUN1")%>                </INOUT_GUBUN1>       
		<INOUT_GUBUN3>          <%=RS("INOUT_GUBUN3")%>                </INOUT_GUBUN3>       
		<RCPT_GUBUN>          	<%=RCPT_GUBUN%>                		</RCPT_GUBUN>       	
		<EXLAW_DUPLI_MONTH>								 </EXLAW_DUPLI_MONTH> 												
		<EXLAW_WORK_YEAR>			  					 </EXLAW_WORK_YEAR> 														

		<RP_HONR_TAXDELAY_AMT>      <%=RS("RP_HONR_TAXDELAY_AMT")%>            	</RP_HONR_TAXDELAY_AMT>			
	
</DETAIL>
