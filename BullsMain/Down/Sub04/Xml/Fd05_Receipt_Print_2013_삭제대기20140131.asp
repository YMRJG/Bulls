<%
'Option Explicit
%>
<!--#include virtual="/COMMON/DBConnect.asp"-->
<!--#include virtual="/HelloInc/HelloGlobal.asp"-->
<%
	'XML 객체 생성
	Set Doc = Server.CreateObject("MSXML2.DomDocument")

	'Com_Code = SelectValue(RecvPrintPara,"Com_Code")
	'Emp_No = SelectValue(RecvPrintPara,"Emp_No")
	'Base_Yymm = SelectValue(RecvPrintPara,"Base_Yymm")
	'FromDate = SelectValue(RecvPrintPara,"FromDate")
	'ToDate = SelectValue(RecvPrintPara,"ToDate")
	'CheckGubun = SelectValue(RecvPrintPara,"CheckGubun")
	'Print_Date = SelectValue(RecvPrintPara,"Print_Date")
	'Ipayview_Yn = SelectValue(RecvPrintPara,"Ipayview_Yn")
	'Jik_In_Yn = SelectValue(RecvPrintPara,"Jik_In_Yn")
	'User_Gubun = SelectValue(RecvPrintPara,"User_Gubun")
	'User_ID = SelectValue(RecvPrintPara,"User_ID")
	'Base_Yymm = Replace(Replace(Base_Yymm,"New",""),"Old","")
	'Rcpt_Gubun = SelectValue(RecvPrintPara,"Rcpt_Gubun")

	Com_Code = Request("Com_Code")
	Emp_No = Request("Emp_No")
	Base_Yymm = Request("Base_Yymm")
	FromDate = Request("FromDate")
	ToDate = Request("ToDate")
	CheckGubun = Request("CheckGubun")
	Print_Date = Request("Print_Date")
	Ipayview_Yn = Request("Ipayview_Yn")
	Jik_In_Yn = Request("Jik_In_Yn")
	User_Gubun = Request("User_Gubun")
	User_ID = Request("User_ID")
	Rcpt_Gubun = Request("Rcpt_Gubun")

	Base_Yymm = Left(Replace(Replace(Base_Yymm,"New",""),"Old",""), 7)
	Retire_Date = Right(Replace(Replace(Request("Base_Yymm"),"New",""),"Old",""), 10)

	'출력물 호출 사이트 결정 (ipayview에서 출력하는지 여부)
	If Ipayview_Yn = "" Then
		Ipayview_Yn = "N"
	End If

	'직인 출력여부
	If Jik_In_Yn = "" Then
		Jik_In_Yn = "Y"
	End If

	If Rcpt_Gubun = "A001" Then
		Rcpt_Gubun_Name = "( 발행자 보고용 )"
	ElseIF Rcpt_Gubun = "A002" Then
		Rcpt_Gubun_Name = "( 소득자 보관용 )"
	ElseIF Rcpt_Gubun = "A003" Then
		Rcpt_Gubun_Name = "( 발행자 보관용 )"
	End IF

	'-- Server 이미지경로 (로컬서 출력 할때는 주석처리한다)
	Up_Dir_Gif = "D:\Report_File\REXPRESS\PUBLIC\FD05\Images\"&Com_Code&"\A002\"&Com_Code&".gif"
	Up_Dir_Jpg = "D:\Report_File\REXPRESS\PUBLIC\FD05\Images\"&Com_Code&"\A002\"&Com_Code&".jpg"

	'-- Server 이미지경로 (서버반영시 출력 할때는 주석처리한다)
	'Up_Dir_Gif = "D:\My_App\ReportSrv\REXPRESS\PUBLIC\FD05\Images\"&Com_Code&"\A002\"&Com_Code&".gif"
	'Up_Dir_Jpg = "D:\My_App\ReportSrv\REXPRESS\PUBLIC\FD05\Images\"&Com_Code&"\A002\"&Com_Code&".jpg"

	Set Fso = CreateObject("Scripting.FileSystemObject")

	If (Fso.FileExists(Up_Dir_Gif)) Then
		Jik_In = "" & HelloURLInsaRpt & "/REXPRESS/PUBLIC/FD05/Images/"&Com_Code&"/A002/"&Com_Code&".gif"
	ElseIf (Fso.FileExists(Up_Dir_Jpg)) Then
		Jik_In = "" & HelloURLInsaRpt & "/REXPRESS/PUBLIC/FD05/Images/"&Com_Code&"/A002/"&Com_Code&".jpg"
	Else
		Jik_In = "" & HelloURLInsaRpt & "/REXPRESS/PUBLIC/FD05/Images/blank.gif"
	End If

	Set Fso = Nothing

	'' 직인파일이 있어도 직인이 출력되지 않기를 원하면 제어할수 있다.
	'' 출력물 호출하는 사이트에 따라 직인을 보여주기 여부를 결정할수 있다.
	'' ex)P903은   Ipayview에서 현재원 징수부를 출력할때는 직인을 보여주지 않는다.
	If Jik_In_Yn = "N" Then
		Jik_In = ""
	ElseIf Ipayview_Yn = "Y" and Com_Code = "P903" Then
		Jik_In = ""
	'이지바이오 ipayview에서만 직인출력
	ElseIf Ipayview_Yn = "N" and Com_Code = "P047" Then
		Jik_In = ""
	'흥국화재해상보험(주) iPayview에서는 직인 출력안함
	ElseIf Ipayview_Yn = "Y" and Com_Code = "P337" Then
		Jik_In = ""
	End If

	'******************************************************************************************************************
		sDef = ""
		sDef = sDef & "	EXEC P_FD05_RECEIPT_PRINT_2013 					"
		sDef = sDef & "	 				 '" & Com_Code & "'		"
		sDef = sDef & "					,'" & Base_Yymm & "'		"
		sDef = sDef & "					,'" & Retire_Date & "'		"
		sDef = sDef & "					,'" & FromDate & "'		"
		sDef = sDef & "					,'" & ToDate & "'		"
		sDef = sDef & "					,'" & Emp_No & "'		"
		sDef = sDef & "					,'" & Print_Date & "'		"
		sDef = sDef & "					,'" & User_Gubun & "'		"
		sDef = sDef & "					,'" & Rcpt_Gubun & "'		"
		sDef = sDef & "					,'" & User_ID & "'		"

		Set Rs = Dbcon.Execute(sDef)
	'******************************************************************************************************************

	Response.ContentType = "text/xml"

	'===================================================
	' 출력
	'===================================================

	Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf
%>
<ROOT>

<%
	While Not Rs.EOF
		If Not(Rs.BOF and Rs.EOF) Then
%>

	<DETAIL>
		<COM_CODE>				<%=RS("COM_CODE")%>     					</COM_CODE>
		<EMP_NO>                <%=RS("EMP_NO")%>                      		</EMP_NO>
		<REGI_NO>               <%=RS("REGI_NO")%>                     		</REGI_NO>
		<COM_NAME>				<%="<![CDATA[" & Rs("COM_NAME") & "]]>"%>	</COM_NAME>
		<BOSS_NAME>				<%="<![CDATA[" & Rs("BOSS_NAME") & "]]>"%>	</BOSS_NAME>
		<BUBIN_NUM>             <%=RS("BUBIN_NUM")%>                   		</BUBIN_NUM>
		<COM_ADDR>				<%="<![CDATA[" & Rs("COM_ADDR") & "]]>"%>	</COM_ADDR>
		<K_NAME>				<%="<![CDATA[" & Rs("K_NAME") & "]]>"%>		</K_NAME>
		<JUMIN_NO>              <%=RS("JUMIN_NO")%>							</JUMIN_NO>
		<ADDRESS>				<%="<![CDATA[" & Rs("ADDRESS") & "]]>"%>	</ADDRESS>
		<BASE_SDATE>            <%=RS("BASE_SDATE")%>						</BASE_SDATE>
		<BASE_EDATE>            <%=RS("BASE_EDATE")%>						</BASE_EDATE>
		<OLD_COM_NAME1>			<%="<![CDATA[" & Rs("OLD_COM_NAME1") & "]]>"%>	</OLD_COM_NAME1>
		<OLD_COM_NAME2>			<%="<![CDATA[" & Rs("OLD_COM_NAME2") & "]]>"%>	</OLD_COM_NAME2>
		<OLD_REGI_NO1>          <%=RS("OLD_REGI_NO1")%>						</OLD_REGI_NO1>
		<OLD_REGI_NO2>          <%=RS("OLD_REGI_NO2")%>						</OLD_REGI_NO2>
		<TOT_RERITE_PAY>            <%=RS("TOT_RERITE_PAY")%>						</TOT_RERITE_PAY>
		<TOTAL_GPAY>       <%=RS("TOTAL_GPAY")%>					</TOTAL_GPAY>
		<TOTAL_RETIRE_PAY>       <%=RS("TOTAL_RETIRE_PAY")%>					</TOTAL_RETIRE_PAY>
		<TOT_GPAY>              <%=RS("TOT_GPAY")%>							</TOT_GPAY>
		<TAX_FREE_AMT>			<%=RS("TAX_FREE_AMT")%>						</TAX_FREE_AMT>
		<OLD_TAX_FREE1>			<%=RS("OLD_TAX_FREE1")%>					</OLD_TAX_FREE1>
		<OLD_TAX_FREE2>			<%=RS("OLD_TAX_FREE2")%>					</OLD_TAX_FREE2>
		<TOT_TAX_FREE>			<%=RS("TOT_TAX_FREE")%>						</TOT_TAX_FREE>
		
		<RP_OT_TOT_AMT>			<%=Rs("RP_OT_TOT_AMT")%>					</RP_OT_TOT_AMT>
		<RP_OT_MON_AMT>			<%=Rs("RP_OT_MON_AMT")%>					</RP_OT_MON_AMT>
		<RP_OT_PAYIN_AMT>		<%=Rs("RP_OT_PAYIN_AMT")%>					</RP_OT_PAYIN_AMT>
		<RP_OT_DEDU_AMT>		<%=Rs("RP_OT_DEDU_AMT")%>					</RP_OT_DEDU_AMT>
		<RP_OT_PAYMENT>			<%=Rs("RP_OT_PAYMENT")%>					</RP_OT_PAYMENT>
		
		<ENTER_DATE>            <%=RS("ENTER_DATE")%>						</ENTER_DATE>
		<RETIRE_DATE>           <%=RS("RETIRE_DATE")%>						</RETIRE_DATE>
		<OLD_ENTER_DATE>        <%=RS("OLD_ENTER_DATE")%>					</OLD_ENTER_DATE>
		<OLD_RETIRE_DATE>       <%=RS("OLD_RETIRE_DATE")%>					</OLD_RETIRE_DATE>
		<WORK_MONTH>       		<%=RS("WORK_MONTH")%>						</WORK_MONTH>
		<OLD_WORK_MONTH>       	<%=RS("OLD_WORK_MONTH")%>					</OLD_WORK_MONTH>
		<EXC_CALCU_MONTH>      	<%=RS("EXC_CALCU_MONTH")%>     				</EXC_CALCU_MONTH>
		<OLD_EXC_CALCU_MONTH>   <%=RS("OLD_EXC_CALCU_MONTH")%>				</OLD_EXC_CALCU_MONTH>
		<WORK_YEAR>   			<%=RS("WORK_YEAR")%>   						</WORK_YEAR>
		<OLD_WORK_YEAR>   		<%=RS("OLD_WORK_YEAR")%>					</OLD_WORK_YEAR>
		<EXLAW_ENTER_DATE>   	<%=RS("EXLAW_ENTER_DATE")%>					</EXLAW_ENTER_DATE>
		<OLD_EXLAW_ENTER_DATE>  <%=RS("OLD_EXLAW_ENTER_DATE")%>				</OLD_EXLAW_ENTER_DATE>
		<EXLAW_RETIRE_DATE>  	<%=RS("EXLAW_RETIRE_DATE")%>				</EXLAW_RETIRE_DATE>
		<OLD_EXLAW_RETIRE_DATE> <%=RS("OLD_EXLAW_RETIRE_DATE")%>			</OLD_EXLAW_RETIRE_DATE>
		<EXLAW_WORK_MONTH>  	<%=RS("EXLAW_WORK_MONTH")%>					</EXLAW_WORK_MONTH>
		<OLD_EXLAW_WORK_MONTH>  <%=RS("OLD_EXLAW_WORK_MONTH")%>				</OLD_EXLAW_WORK_MONTH>
		<EXLAW_EXC_CALCU_MONTH>  <%=RS("EXLAW_EXC_CALCU_MONTH")%>			</EXLAW_EXC_CALCU_MONTH>
		<OLD_EXLAW_EXC_CALCU_MONTH>  <%=RS("OLD_EXLAW_EXC_CALCU_MONTH")%>   </OLD_EXLAW_EXC_CALCU_MONTH>
		<EXLAW_WORK_YEAR>  		<%=RS("EXLAW_WORK_YEAR")%>           		</EXLAW_WORK_YEAR>
		<OLD_EXLAW_WORK_YEAR>	<%=RS("OLD_EXLAW_WORK_YEAR")%>        		</OLD_EXLAW_WORK_YEAR>
		<ALL_TOT_RERITE_PAY>	<%=RS("ALL_TOT_RERITE_PAY")%>        		</ALL_TOT_RERITE_PAY>
		<RETIRE_EARN>  			<%=RS("RETIRE_EARN")%>         				</RETIRE_EARN>
		<EXLAW_RETIRE_EARN>		<%=RS("EXLAW_RETIRE_EARN")%>        		</EXLAW_RETIRE_EARN>
		<ALL_TOT_RETIRE_EARN>	<%=RS("ALL_TOT_RETIRE_EARN")%>        		</ALL_TOT_RETIRE_EARN>
		<TAX_STAN>  			<%=RS("TAX_STAN")%>        					</TAX_STAN>
		<EXLAW_TAX_STAN>  		<%=RS("EXLAW_TAX_STAN")%>        			</EXLAW_TAX_STAN>
		<ALL_TOT_TAX_STAN>		<%=RS("ALL_TOT_TAX_STAN")%>        			</ALL_TOT_TAX_STAN>
		<TAX_STAN_AVG>			<%=RS("TAX_STAN_AVG")%>        	 			</TAX_STAN_AVG>
		<EXLAW_TAX_STAN_AVG>	<%=RS("EXLAW_TAX_STAN_AVG")%>        		</EXLAW_TAX_STAN_AVG>
		<ALL_TOT_TAX_STAN_AVG>  <%=RS("ALL_TOT_TAX_STAN_AVG")%>        		</ALL_TOT_TAX_STAN_AVG>
		<TAX_YEAR_AVG>			<%=RS("TAX_YEAR_AVG")%>        				</TAX_YEAR_AVG>
		<EXLAW_TAX_YEAR_AVG>	<%=RS("EXLAW_TAX_YEAR_AVG")%>        		</EXLAW_TAX_YEAR_AVG>
		<ALL_TOT_TAX_YEAR_AVG>  <%=RS("ALL_TOT_TAX_YEAR_AVG")%>        		</ALL_TOT_TAX_YEAR_AVG>
		<CALCU_TAX>  			<%=RS("CALCU_TAX")%>        	 			</CALCU_TAX>
		<EXLAW_CALCU_TAX>  		<%=RS("EXLAW_CALCU_TAX")%>        			</EXLAW_CALCU_TAX>
		<ALL_TOT_CALCU_TAX>  	<%=RS("ALL_TOT_CALCU_TAX")%>        		</ALL_TOT_CALCU_TAX>
		<TAX_DEDU>				<%=RS("TAX_DEDU")%> 						</TAX_DEDU>
		<EXLAW_TAX_DEDU>		<%=RS("EXLAW_TAX_DEDU")%> 					</EXLAW_TAX_DEDU>
		<TOT_TAX_DEDU>			<%=RS("TOT_TAX_DEDU")%> 					</TOT_TAX_DEDU>
		<RESULT_TAX>  			<%=RS("RESULT_TAX")%>        				</RESULT_TAX>
		<EXLAW_RESULT_TAX>  	<%=RS("EXLAW_RESULT_TAX")%>        			</EXLAW_RESULT_TAX>
		<ALL_TOT_RESULT_TAX>  	<%=RS("ALL_TOT_RESULT_TAX")%>        		</ALL_TOT_RESULT_TAX>
		<DECI_INCOME>  			<%=RS("DECI_INCOME")%>        	 			</DECI_INCOME>
		<DECI_JUMIN>  			<%=RS("DECI_JUMIN")%>        	 			</DECI_JUMIN>
		<DECI_AFDC>  			<%=RS("DECI_AFDC")%>        	 			</DECI_AFDC>
		<ALL_TOT_DECI>  		<%=RS("ALL_TOT_DECI")%>        	 			</ALL_TOT_DECI>
		<PAID_INCOME>  			<%=RS("PAID_INCOME")%>        	 			</PAID_INCOME>
		<PAID_JUMIN>  			<%=RS("PAID_JUMIN")%>        	 			</PAID_JUMIN>
		<PAID_AFDC>  			<%=RS("PAID_AFDC")%>        	 			</PAID_AFDC>

		<ALL_TOT_PAID>  		<%=RS("ALL_TOT_PAID")%>        	 			</ALL_TOT_PAID>
		<ALL_TOT_PAID_RP>  		<%=RS("ALL_TOT_PAID_RP")%>        	 		</ALL_TOT_PAID_RP>
		<BAL_INCOME>  			<%=RS("BAL_INCOME")%>        	 			</BAL_INCOME>
		<BAL_JUMIN>  			<%=RS("BAL_JUMIN")%>        	 			</BAL_JUMIN>
		<BAL_AFDC>  			<%=RS("BAL_AFDC")%>        	 				</BAL_AFDC>
		<ALL_TOT_BAL>  			<%=RS("ALL_TOT_BAL")%>        	 			</ALL_TOT_BAL>
		<PRINT_DATE>            <%=RS("PRINT_DATE")%>						</PRINT_DATE>
		<INOUT_GUBUN1>          <%=RS("INOUT_GUBUN1")%>						</INOUT_GUBUN1>
		<INOUT_GUBUN3>          <%=RS("INOUT_GUBUN3")%>						</INOUT_GUBUN3>
		<JIK_IN>          		<%=JIK_IN%>                					</JIK_IN>
		<OLD_EXC_CALCU_MONTH>	<%=RS("OLD_EXC_CALCU_MONTH")%>				</OLD_EXC_CALCU_MONTH>
		<RETIRE_CAUSE_1>		<%=RS("RETIRE_CAUSE_1")%>					</RETIRE_CAUSE_1>
		<RETIRE_CAUSE_2>		<%=RS("RETIRE_CAUSE_2")%>					</RETIRE_CAUSE_2>
		<RETIRE_CAUSE_3>		<%=RS("RETIRE_CAUSE_3")%>					</RETIRE_CAUSE_3>
		<RETIRE_CAUSE_4>		<%=RS("RETIRE_CAUSE_4")%>					</RETIRE_CAUSE_4>
		<RETIRE_CAUSE_5>		<%=RS("RETIRE_CAUSE_5")%>					</RETIRE_CAUSE_5>
		<RETIRE_CAUSE_6>		<%=RS("RETIRE_CAUSE_6")%>					</RETIRE_CAUSE_6>
		<RETIRE_CAUSE_7>		<%=RS("RETIRE_CAUSE_7")%>					</RETIRE_CAUSE_7>
		<RETIRE_CAUSE_8>		<%=RS("RETIRE_CAUSE_8")%>					</RETIRE_CAUSE_8>
		<CAL_RERITE_PAY>		<%=RS("CAL_RERITE_PAY")%>					</CAL_RERITE_PAY>
		<CAL_ADD_PAY>			<%=RS("CAL_ADD_PAY")%>						</CAL_ADD_PAY>

		<EXLAW_TAXDELAY_AMT>	<%=RS("EXLAW_TAXDELAY_AMT")%>				</EXLAW_TAXDELAY_AMT>
		<TAXDELAY_AMT>			<%=RS("TAXDELAY_AMT")%>						</TAXDELAY_AMT>
		<RP_CAL_RERITE_PAY>		<%=RS("RP_CAL_RERITE_PAY")%>				</RP_CAL_RERITE_PAY>
		<RP_CAL_RERITE_PAY_2>		<%=RS("RP_CAL_RERITE_PAY_2")%>				</RP_CAL_RERITE_PAY_2>
		<RP_CAL_ADD_PAY>		<%=RS("RP_CAL_ADD_PAY")%>					</RP_CAL_ADD_PAY>
		<RP_RETIRE_EARN>		<%=RS("RP_RETIRE_EARN")%>					</RP_RETIRE_EARN>
		<RP_EXLAW_RETIRE_EARN>	<%=RS("RP_EXLAW_RETIRE_EARN")%>				</RP_EXLAW_RETIRE_EARN>
		<RP_TAX_STAN>			<%=RS("RP_TAX_STAN")%>						</RP_TAX_STAN>
		<RP_EXLAW_TAX_STAN>		<%=RS("RP_EXLAW_TAX_STAN")%>				</RP_EXLAW_TAX_STAN>
		<RP_TAX_STAN_AVG>		<%=RS("RP_TAX_STAN_AVG")%>					</RP_TAX_STAN_AVG>
		<RP_EXLAW_TAX_STAN_AVG>	<%=RS("RP_EXLAW_TAX_STAN_AVG")%>			</RP_EXLAW_TAX_STAN_AVG>
		<RP_TAX_YEAR_AVG>		<%=RS("RP_TAX_YEAR_AVG")%>					</RP_TAX_YEAR_AVG>
		<RP_EXLAW_TAX_YEAR_AVG>	<%=RS("RP_EXLAW_TAX_YEAR_AVG")%>			</RP_EXLAW_TAX_YEAR_AVG>

		<HONR_RETIRE_ANNUITY>   <%=Rs("HONR_RETIRE_ANNUITY")%>        		</HONR_RETIRE_ANNUITY>
		<OLD_HONR_RETIRE_ANNUITY_1>  <%=Rs("OLD_HONR_RETIRE_ANNUITY_1")%>  	</OLD_HONR_RETIRE_ANNUITY_1>
		<OLD_HONR_RETIRE_ANNUITY_2>  <%=Rs("OLD_HONR_RETIRE_ANNUITY_2")%>  	</OLD_HONR_RETIRE_ANNUITY_2>
		<CUR_GPAY_TOTAL>        <%=Rs("CUR_GPAY_TOTAL")%>					</CUR_GPAY_TOTAL>
		<HONR_GPAY_TOTAL>       <%=Rs("HONR_GPAY_TOTAL")%>            	    </HONR_GPAY_TOTAL>
		<OLD_GPAY_TOTAL_1>      <%=Rs("OLD_GPAY_TOTAL_1")%>           	    </OLD_GPAY_TOTAL_1>
		<OLD_HONR_GPAY_TOTAL_1> <%=Rs("OLD_HONR_GPAY_TOTAL_1")%>      	    </OLD_HONR_GPAY_TOTAL_1>
		<OLD_GPAY_TOTAL_2>      <%=Rs("OLD_GPAY_TOTAL_2")%>           	    </OLD_GPAY_TOTAL_2>
		<OLD_HONR_GPAY_TOTAL_2> <%=Rs("OLD_HONR_GPAY_TOTAL_2")%>			</OLD_HONR_GPAY_TOTAL_2>
		<TOT_OLD_RETIRE_ANNUITY><%=Rs("TOT_OLD_RETIRE_ANNUITY")%>			</TOT_OLD_RETIRE_ANNUITY>
		<TOT_OLD_HONR_RETIRE_ANNUITY>	<%=Rs("TOT_OLD_HONR_RETIRE_ANNUITY")%> </TOT_OLD_HONR_RETIRE_ANNUITY>
		<OLD_TAXDELAY_AMT>      <%=Rs("OLD_TAXDELAY_AMT")%>					</OLD_TAXDELAY_AMT>
		<FRGN_PAID_TAX>         <%=Rs("FRGN_PAID_TAX")%>              		</FRGN_PAID_TAX>
		<EXLAW_FRGN_PAID_TAX>   <%=Rs("EXLAW_FRGN_PAID_TAX")%>				</EXLAW_FRGN_PAID_TAX>
		<TOTAL_FRGN_PAID_TAX>   <%=Rs("TOTAL_FRGN_PAID_TAX")%>				</TOTAL_FRGN_PAID_TAX>
		<TAXMAN>				<%="<![CDATA[" & Rs("TAXMAN") & "]]>"%>		</TAXMAN>
		<RCPT_GUBUN>			<%=RS("RCPT_GUBUN")%>						</RCPT_GUBUN>
		<RP_TAXDELAY_AMT>	<%=RS("RP_TAXDELAY_AMT")%>			</RP_TAXDELAY_AMT>
		<RP_TAXDELAY_AMT_1>	<%=RS("RP_TAXDELAY_AMT_1")%>			</RP_TAXDELAY_AMT_1>
		<RP_COM_NAME>			<%=RS("RP_COM_NAME")%>					</RP_COM_NAME>
		<RP_REGI_NO>			<%=RS("RP_REGI_NO")%>						</RP_REGI_NO>
		<RP_BANK_NO>			<%=RS("RP_BANK_NO")%>						</RP_BANK_NO>
		<RP_TRANSFER_DATE><%=RS("RP_TRANSFER_DATE")%>			</RP_TRANSFER_DATE>
		<RP_EXPIRY_DATE><%=RS("RP_EXPIRY_DATE")%>			</RP_EXPIRY_DATE>
		<RP_TAXDELAY_DECI_AMT>	<%=RS("RP_TAXDELAY_DECI_AMT")%>			</RP_TAXDELAY_DECI_AMT>
		<RETIRE_BANK_NO>	<%=RS("RETIRE_BANK_NO")%>			</RETIRE_BANK_NO>
		
		<RP_OT_TOT_AMT>	<%=RS("RP_OT_TOT_AMT")%>			</RP_OT_TOT_AMT>
		<RP_OT_MON_AMT>	<%=RS("RP_OT_MON_AMT")%>			</RP_OT_MON_AMT>
		<RP_OT_PAYIN_AMT>	<%=RS("RP_OT_PAYIN_AMT")%>			</RP_OT_PAYIN_AMT>
		<RP_OT_DEDU_AMT>	<%=RS("RP_OT_DEDU_AMT")%>			</RP_OT_DEDU_AMT>
		<RP_OT_PAYMENT>	<%=RS("RP_OT_PAYMENT")%>			</RP_OT_PAYMENT>
		<RP_OT_RECEIVE_AMT><%=RS("RP_OT_RECEIVE_AMT")%></RP_OT_RECEIVE_AMT>
		<EXLAW_TAXDELAY_AMT_1><%=RS("EXLAW_TAXDELAY_AMT_1")%></EXLAW_TAXDELAY_AMT_1>
		<TAXDELAY_AMT_1><%=RS("TAXDELAY_AMT_1")%></TAXDELAY_AMT_1>
		<RP_CAL_ADD_PAY_2><%=RS("RP_CAL_ADD_PAY_2")%></RP_CAL_ADD_PAY_2>
		
		<OLD_TAX_STAN><%=RS("OLD_TAX_STAN")%></OLD_TAX_STAN>
		<NOW_TAX_STAN><%=RS("NOW_TAX_STAN")%></NOW_TAX_STAN>
		
		<TEMP_OLD_WORK_YEAR><%=RS("TEMP_OLD_WORK_YEAR")%></TEMP_OLD_WORK_YEAR>
		<TEMP_NOW_WORK_YEAR><%=RS("TEMP_NOW_WORK_YEAR")%></TEMP_NOW_WORK_YEAR>
		
		<JUGNRUL><%=RS("JUGNRUL")%></JUGNRUL>
		<ALL_WORK_YEAR><%=RS("ALL_WORK_YEAR")%></ALL_WORK_YEAR>
		
		<ANNUITY_JOIN_DATE><%=RS("ANNUITY_JOIN_DATE")%></ANNUITY_JOIN_DATE>
		<OFFICER_MIDCALC_AMT><%=RS("OFFICER_MIDCALC_AMT")%></OFFICER_MIDCALC_AMT>
		<END_DATE><%=RS("END_DATE")%></END_DATE>
		<TEMP_OLD_RETIRE_DATE><%=RS("TEMP_OLD_RETIRE_DATE")%></TEMP_OLD_RETIRE_DATE>		
		<TEMP_TAX_STAN><%=RS("TEMP_TAX_STAN")%></TEMP_TAX_STAN>		
		<TOTAL_WORK_YEAR><%=RS("TOTAL_WORK_YEAR")%></TOTAL_WORK_YEAR>

		<OLD_END_DATE><%=RS("OLD_END_DATE")%></OLD_END_DATE>		
		<OLD_BASE_DATE><%=RS("OLD_BASE_DATE")%></OLD_BASE_DATE>		
		<TEMP_ENTER_DATE><%=RS("TEMP_ENTER_DATE")%></TEMP_ENTER_DATE>		
		
		<ANBUN_OLD_ENTER_DATE><%=RS("ANBUN_OLD_ENTER_DATE")%></ANBUN_OLD_ENTER_DATE>
		<ANBUN_OLD_BASE_DATE><%=RS("ANBUN_OLD_BASE_DATE")%></ANBUN_OLD_BASE_DATE>
		<ANBUN_OLD_RETIRE_DATE><%=RS("ANBUN_OLD_RETIRE_DATE")%></ANBUN_OLD_RETIRE_DATE>
		<ANBUN_OLD_END_DATE><%=RS("ANBUN_OLD_END_DATE")%></ANBUN_OLD_END_DATE>
		<ANBUN_OLD_WORK_MONTH><%=RS("ANBUN_OLD_WORK_MONTH")%></ANBUN_OLD_WORK_MONTH>		
		
		<ANBUN_NOW_ENTER_DATE><%=RS("ANBUN_NOW_ENTER_DATE")%></ANBUN_NOW_ENTER_DATE>
		<ANBUN_NOW_BASE_DATE><%=RS("ANBUN_NOW_BASE_DATE")%></ANBUN_NOW_BASE_DATE>
		<ANBUN_NOW_RETIRE_DATE><%=RS("ANBUN_NOW_RETIRE_DATE")%></ANBUN_NOW_RETIRE_DATE>
		<ANBUN_NOW_END_DATE><%=RS("ANBUN_NOW_END_DATE")%></ANBUN_NOW_END_DATE>
		<ANBUN_NOW_WORK_MONTH><%=RS("ANBUN_NOW_WORK_MONTH")%></ANBUN_NOW_WORK_MONTH>
		
		<TOTAL_TAX_STAN><%=RS("TOTAL_TAX_STAN")%></TOTAL_TAX_STAN>
		<TOTAL_TAX_STAN_AVG><%=RS("TOTAL_TAX_STAN_AVG")%></TOTAL_TAX_STAN_AVG>
		<CHNG_TAX_STAN><%=RS("CHNG_TAX_STAN")%></CHNG_TAX_STAN>
		<CHAN_TAX_YEAR_AVG><%=RS("CHAN_TAX_YEAR_AVG")%></CHAN_TAX_YEAR_AVG>
		<TOTAL_TAX_YEAR_AVG><%=RS("TOTAL_TAX_YEAR_AVG")%></TOTAL_TAX_YEAR_AVG>
		
		<TOTAL_CALCU_TAX><%=RS("TOTAL_CALCU_TAX")%></TOTAL_CALCU_TAX>
		<TOTAL_OLD_CALCU_TAX><%=RS("TOTAL_OLD_CALCU_TAX")%></TOTAL_OLD_CALCU_TAX>
		<TOTAL_ALL_CALCU_TAX><%=RS("TOTAL_ALL_CALCU_TAX")%></TOTAL_ALL_CALCU_TAX>
		<RETIRE_PAYMENT><%=RS("RETIRE_PAYMENT")%></RETIRE_PAYMENT>
		<RP_TAXDELAY_DECI_AMT><%=RS("RP_TAXDELAY_DECI_AMT")%></RP_TAXDELAY_DECI_AMT>
		<RP_CALCU_TAX_AMT><%=RS("RP_CALCU_TAX_AMT")%></RP_CALCU_TAX_AMT>
	</DETAIL>

<%
		End If
		Rs.MoveNext
	Wend

	Set Rs = Nothing
%>
</ROOT>
<%
	Dbcon.Close
	Set Dbcon = Nothing	
%>
