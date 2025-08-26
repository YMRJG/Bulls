<!--#include virtual="/Common_Files/sysAdoConn.html" -->
<!--#include virtual="/Function/sysPubFunction.html" -->
<!--#include virtual="/Common_Files/sysCommonLogic.html" -->
<%
'XML 객체 생성
Set Doc = Server.CreateObject("MSXML2.DomDocument")

'/**** 연말정산에서 넘어오는 사번 ****/
Target_All = Request("Target_All")
Emp_No1 = Request("Emp_No1")
Emp_No2 = Request("Emp_No2")
Base_Year = Request("Base_Year")
Target_All = Request("Target_All")
Base_Ymd = Request("Base_Ymd")
Fac_Code_To = Request("Fac_Code_To")
Fac_Code_From = Request("Fac_Code_From")

If Target_All = "On" Then
	Emp_No1 = "0000000000"
	Emp_No2 = "zzzzzzzzzz"
End If

sDef = ""
sDef = sDef & " Select"
sDef = sDef & "    		 Com_Name "
sDef = sDef & " From "
sDef = sDef & "    		ASP_Common.dbo.TB7001 "
sDef = sDef & " Where"
sDef = sDef & "     	Com_Code = '" & Com_Code & "'"


Set Rs = Dbcon.execute(sDef)

If Not(Rs.EOF or Rs.BOF) Then
	Com_Name = Rs("Com_Name")
Else
	Com_Name = ""
End If

Set Rs = Nothing


'*****************************************************************메인쿼리 시작***************************************************************

	sDef = ""
	sDef = sDef & "	 Select "
	sDef = sDef & "			 A.Emp_No "
	sDef = sDef & "			,B.K_Name "
	sDef = sDef & "			,C.Fac_Code "
	sDef = sDef & "			,C.Fac_Name "
	sDef = sDef & "			,D.Dept_Code "
	sDef = sDef & "			,D.Dept_Name "
	sDef = sDef & "			,Case When E.Wife > 0 Then '공제' Else '미공제' End as Wife "
	sDef = sDef & "			,IsNull(E.Family,0) as Family "
	sDef = sDef & "			,Convert(varchar(10),IsNull(E.Old_Y,0)) + '/' + Convert(varchar(10),IsNull(E.Old_L,0)) as Old_Y "
	sDef = sDef & "			,''  as Old_L " '--사용안함
	sDef = sDef & "			,Case When B.Handicap_Type = 'Y' Then 1 Else 0 End + IsNull(E.Handicap,0) as Handicap"
	sDef = sDef & "			,Case When G.Woman = 'Y' Then 1 Else 0 End  as Woman"
	sDef = sDef & "			,IsNull(E.Bringup,0) as Bringup "
	sDef = sDef & "			,IsNull(A.Etc_Insu_Amt,0) as Etc_Insu_Amt "
	sDef = sDef & "			,IsNull(A.Handi_Insu_Amt,0) as Handi_Insu_Amt "
	sDef = sDef & "			,IsNull(A.Medi_Cost1,0) as Medi_Cost1 "
	sDef = sDef & "			,IsNull(A.Medi_Cost2,0) as Medi_Cost2 "
	sDef = sDef & "			,IsNull(A.Medi_Cost3,0) as Medi_Cost3 "
	sDef = sDef & "			,IsNull(A.EduMe_Cost,0) as EduMe_Cost "
	sDef = sDef & "			,Case When (A.Edu1 = 'A001') Then IsNull(A.Edu1_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu2 = 'A001') Then IsNull(A.Edu2_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu3 = 'A001') Then IsNull(A.Edu3_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu4 = 'A001') Then IsNull(A.Edu4_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu5 = 'A001') Then IsNull(A.Edu5_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu6 = 'A001') Then IsNull(A.Edu6_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu7 = 'A001') Then IsNull(A.Edu7_Cost,0) else 0 End as A001_Cost  "
	sDef = sDef & "			,Case When (A.Edu1 = 'A002') Then IsNull(A.Edu1_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu2 = 'A002') Then IsNull(A.Edu2_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu3 = 'A002') Then IsNull(A.Edu3_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu4 = 'A002') Then IsNull(A.Edu4_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu5 = 'A002') Then IsNull(A.Edu5_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu6 = 'A002') Then IsNull(A.Edu6_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu7 = 'A002') Then IsNull(A.Edu7_Cost,0) else 0 End as A002_Cost  "
	sDef = sDef & "			,Case When (A.Edu1 = 'A005') Then IsNull(A.Edu1_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu2 = 'A005') Then IsNull(A.Edu2_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu3 = 'A005') Then IsNull(A.Edu3_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu4 = 'A005') Then IsNull(A.Edu4_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu5 = 'A005') Then IsNull(A.Edu5_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu6 = 'A005') Then IsNull(A.Edu6_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu7 = 'A005') Then IsNull(A.Edu7_Cost,0) else 0 End as A005_Cost  "
	sDef = sDef & "			,Case When (A.Edu1 = 'A006') Then IsNull(A.Edu1_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu2 = 'A006') Then IsNull(A.Edu2_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu3 = 'A006') Then IsNull(A.Edu3_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu4 = 'A006') Then IsNull(A.Edu4_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu5 = 'A006') Then IsNull(A.Edu5_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu6 = 'A006') Then IsNull(A.Edu6_Cost,0) else 0 End +  "
	sDef = sDef & "			 Case When (A.Edu7 = 'A006') Then IsNull(A.Edu7_Cost,0) else 0 End as A006_Cost  "
	sDef = sDef & "			,IsNull(A.House_Detail1,0) as House_Detail1"
	sDef = sDef & "			,IsNull(A.House_Detail2,0) as House_Detail2"
	sDef = sDef & "			,IsNull(A.House_Detail3,0) as House_Detail3"
	sDef = sDef & "			,IsNull(A.House_Detail4,0) as House_Detail4"
	sDef = sDef & "			,IsNull(A.House_Amt1,0)  as House_Amt1"
	sDef = sDef & "			,IsNull(A.House_Amt3,0) as House_Amt3"
	sDef = sDef & "			,IsNull(A.Donation1,0) as Donation1"
	sDef = sDef & "			,IsNull(A.Donation2,0) as Donation2 "
	sDef = sDef & "			,IsNull(A.Donation3,0) as Donation3 "
	sDef = sDef & "			,IsNull(A.Donation4,0) as Donation4 "
	sDef = sDef & "			,IsNull(A.Donation5,0) as Donation5 "
	sDef = sDef & "			,IsNull(A.Local_K_Annuity,0) as  Local_K_Annuity"
	sDef = sDef & "			,IsNull(A.P_Annuity,0) as P_Annuity "
	sDef = sDef & "			,IsNull(A.Annuity,0) as Annuity"
	sDef = sDef & "			,IsNull(A.Invest_Amt1,0) as Invest_Amt1"
	sDef = sDef & "			,IsNull(A.Credit_Card1,0) as Credit_Card1 "
	sDef = sDef & "			,IsNull(A.Credit_Card2,0) as Credit_Card2"
	sDef = sDef & "			,IsNull(A.Credit_Card5,0) as Credit_Card5"
	sDef = sDef & "			,IsNull(A.Credit_Card6,0) as Credit_Card6"
	sDef = sDef & "			,IsNull(A.Mycom_Stock,0) as Mycom_Stock "
	sDef = sDef & "			,IsNull(A.House_Interest,0) as House_Interest "
	sDef = sDef & "			,  Convert(varchar(10),Convert(int,IsNull(A.MarryCost/1000000,0))) + '/' "
	sDef = sDef & "			 + Convert(varchar(10),Convert(int,IsNull(A.MoveCost/1000000,0))) + '/'  "
	sDef = sDef & "			 + Convert(varchar(10),Convert(int,IsNull(A.FeneralCost/1000000,0))) as MarryCost "
	sDef = sDef & "			,'' as MoveCost " '--사용안함
	sDef = sDef & "			,'' as FeneralCost "'--사용안함
	sDef = sDef & "			,IsNull(A.Retirement_Annuity,0) as Retirement_Annuity "

	sDef = sDef & "	 From  "
	sDef = sDef & "			TB6001 A "
	
	sDef = sDef & "				Left Outer Join TB1001 B "
	sDef = sDef & "	         	On 	A.Com_Code = B.Com_Code  "
	sDef = sDef & "			and A.Emp_No = B.Emp_No  "

	sDef = sDef & "		 		Left Outer Join ASP_Common.dbo.TB7002 C "
	sDef = sDef & " 			On 	B.Com_Code = C.Com_Code "
	sDef = sDef & " 			and B.Fac_Code = C.Fac_Code "
	
	sDef = sDef & "		 		Left Outer Join ASP_Common.dbo.TB7003 D "
	sDef = sDef & " 			On 	B.Com_Code = D.Com_Code "
	sDef = sDef & " 			and B.Dept_Code = D.Dept_Code "

	sDef = sDef & "		 		Left Outer Join (	Select "
	sDef = sDef & "					 				Com_Code "
	sDef = sDef & "					 				,Base_Year "
	sDef = sDef & "					 				,Emp_No "
	sDef = sDef & "									,IsNull(Sum(Case When Relation = 'A001' and Basic = 'Y'  Then 1 Else 0 End),0) as Wife " 
	sDef = sDef & "									,IsNull(Sum(Case When Relation <> 'A000' and Relation <> 'A001' and Basic = 'Y' Then 1 Else 0 End),0) as Family "
	sDef = sDef & "									,IsNull(Sum(Case When Substring(Replace(Jumin_No,'-',''),7,1) in ('1','2','5','6') and ("& Base_Year &" - Convert(Int,'19' + Left(Jumin_No,2)) >= 65) and ("& Base_Year &" - Convert(Int,'19' + Left(Jumin_No,2)) < 70) and Basic = 'Y' Then 1 Else 0 End),0) as Old_Y "
	sDef = sDef & "									,IsNull(Sum(Case When Substring(Replace(Jumin_No,'-',''),7,1) in ('1','2','5','6') and ("& Base_Year &" - Convert(Int,'19' + Left(Jumin_No,2)) >= 70) and Basic = 'Y' Then 1 Else 0 End),0) as Old_L "
	sDef = sDef & "									,IsNull(Sum(Case When Handi = 'Y' and Basic = 'Y' Then 1 Else 0 End),0) as handicap "
	sDef = sDef & "									,IsNull(Sum(Case When Baby = 'Y' and (Substring(Replace(Jumin_No,'-',''),7,1) in ('3','4','7','8') or ( Substring(Replace(Jumin_No,'-',''),7,1) in ('1','2','5','6') and Convert(Int,'19' + Left(Jumin_No,2)) >= 1999)) Then 1 Else 0 End),0) as  Bringup " 
	sDef = sDef & "								From "
	sDef = sDef & "										TB6004 "
	sDef = sDef & "								Where "
	sDef = sDef & "										Com_Code = '"& Com_Code &"'"
	sDef = sDef & "									and	Base_Year = '"& Base_Year &"'"
	sDef = sDef & "								Group By"
	sDef = sDef & "										Com_Code,"
	sDef = sDef & "										Base_Year,"
	sDef = sDef & "										Emp_No	) E"
	sDef = sDef & " 			On 	A.Com_Code = E.Com_Code"
	sDef = sDef & " 			and A.Emp_No = E.Emp_No"
	sDef = sDef & " 			and A.Base_Year = E.Base_Year"
	
	sDef = sDef & "				Left Outer Join TB2001 G "
	sDef = sDef & "	         	On A.Com_Code = G.Com_Code "
	sDef = sDef & " 			and A.Emp_No = G.Emp_No "
	
	sDef = sDef & "	 Where "
	sDef = sDef & "			A.Com_Code = '"& Com_Code &"'"
	sDef = sDef & "		and A.Base_Year = '"& Base_Year &"'"
	
	If Fac_Code_To = "z" and Fac_Code_From = "0" Then
		sDef = sDef & "		and A.Emp_No Between '"& Emp_No1 &"' and '"& Emp_No2 &"'"
	Else
		sDef = sDef & "		and B.Fac_Code Between '"& Fac_Code_From &"' and '"& Fac_Code_To&"'"
	End If
	
Set Rs = Dbcon.Execute(sDef)

Rs.Save Doc, 1 'adPersistXML
'===================================================
' 응답 속성 설정
'===================================================
Response.ContentType = "text/xml"

'===================================================
' 출력
'===================================================
Response.Write "<?xml version=""1.0"" encoding=""EUC-KR"" ?>" & vbcrlf

'===================================================
' 응답을 위한 DOMDoc으로부터 XML 전송
'===================================================
'Response.Write Doc.xml
%>
<root>
	<Com_Name><%=Com_Name%></Com_Name>
<%
   If Not (Rs.EOF and Rs.BOF) Then 
	While Not Rs.EOF
%>
	<basic>
          <Emp_No>		   <%=Rs("Emp_No")%>		   	</Emp_No>		     
          <K_Name>		   <%=Rs("K_Name")%>		   	</K_Name>		     
          <Dept_Code>        <%=Rs("Dept_Code")%>        </Dept_Code>        
          <Dept_Name>        <%="<![CDATA[" & Rs("Dept_Name") & "]]>"%></Dept_Name>        
          <Wife>             <%=Rs("Wife")%>             </Wife>             
          <Family>           <%=Rs("Family")%>           </Family>           
          <Old_Y>            <%=Rs("Old_Y")%>            </Old_Y>            
          <Old_L>            <%=Rs("Old_L")%>            </Old_L>            
          <handicap>         <%=Rs("handicap")%>         </handicap>         
          <woman>            <%=Rs("woman")%>            </woman>            
          <Bringup>          <%=Rs("Bringup")%>          </Bringup>          
          <Etc_Insu_Amt>     <%=Rs("Etc_Insu_Amt")%>     </Etc_Insu_Amt>     
          <Handi_Insu_Amt>   <%=Rs("Handi_Insu_Amt")%>   </Handi_Insu_Amt>   
          <Medi_Cost1>       <%=Rs("Medi_Cost1")%>       </Medi_Cost1>       
          <Medi_Cost2>       <%=Rs("Medi_Cost2")%>       </Medi_Cost2>       
          <Medi_Cost2>       <%=Rs("Medi_Cost3")%>       </Medi_Cost2>       
          <EduMe_Cost>       <%=Rs("EduMe_Cost")%>       </EduMe_Cost>       
          <A001_Cost>        <%=Rs("A001_Cost")%>        </A001_Cost>        
          <A002_Cost>        <%=Rs("A002_Cost")%>        </A002_Cost>        
          <A005_Cost>        <%=Rs("A005_Cost")%>        </A005_Cost>        
          <A006_Cost>        <%=Rs("A006_Cost")%>        </A006_Cost>        
          <House_Detail1>    <%=Rs("House_Detail1")%>    </House_Detail1>    
          <House_Detail2>    <%=Rs("House_Detail2")%>    </House_Detail2>    
          <House_Detail3>    <%=Rs("House_Detail3")%>    </House_Detail3>    
          <House_Detail4>    <%=Rs("House_Detail4")%>    </House_Detail4>    
          <House_Amt1>       <%=Rs("House_Amt1")%>       </House_Amt1>       
          <House_Amt3>       <%=Rs("House_Amt3")%>       </House_Amt3>       
          <Donation1>        <%=Rs("Donation1")%>        </Donation1>        
          <Donation2>        <%=Rs("Donation2")%>        </Donation2>        
          <Donation3>        <%=Rs("Donation3")%>        </Donation3>        
          <Donation4>        <%=Rs("Donation4")%>        </Donation4>        
          <Donation5>        <%=Rs("Donation5")%>        </Donation5>        
          <Local_K_Annuity>  <%=Rs("Local_K_Annuity")%>  </Local_K_Annuity>  
          <P_Annuity>        <%=Rs("P_Annuity")%>        </P_Annuity>        
          <Annuity>          <%=Rs("Annuity")%>          </Annuity>          
          <Invest_Amt1>      <%=Rs("Invest_Amt1")%>      </Invest_Amt1>      
          <Credit_Card1>     <%=Rs("Credit_Card1")%>     </Credit_Card1>     
          <Credit_Card2>     <%=Rs("Credit_Card2")%>     </Credit_Card2>     
          <Credit_Card5>     <%=Rs("Credit_Card5")%>     </Credit_Card5>     
          <Credit_Card6>     <%=Rs("Credit_Card6")%>     </Credit_Card6>     
          <Mycom_Stock>      <%=Rs("Mycom_Stock")%>      </Mycom_Stock>      
          <House_Interest>   <%=Rs("House_Interest")%>   </House_Interest>   
          <MarryCost>        <%=Rs("MarryCost")%>        </MarryCost>        
          <MoveCost>         <%=Rs("MoveCost")%>         </MoveCost>         
          <FeneralCost>      <%=Rs("FeneralCost")%>      </FeneralCost>  
          <Retirement_Annuity>      <%=Rs("Retirement_Annuity")%>      </Retirement_Annuity>  
	</basic>
<%
	Rs.MoveNext
	wEnd
  Else
%>
	<basic>
          <Emp_No>		   </Emp_No>		     
          <K_Name>		   </K_Name>		     
          <Dept_Code>       </Dept_Code>        
          <Dept_Name>      </Dept_Name>        
          <Wife>            </Wife>             
          <Family>          </Family>           
          <Old_Y>           </Old_Y>            
          <Old_L>           </Old_L>            
          <handicap>        </handicap>         
          <woman>           </woman>            
          <Bringup>         </Bringup>          
          <Etc_Insu_Amt>    </Etc_Insu_Amt>     
          <Handi_Insu_Amt>  </Handi_Insu_Amt>   
          <Medi_Cost1>      </Medi_Cost1>       
          <Medi_Cost2>      </Medi_Cost2>       
          <Medi_Cost3>      </Medi_Cost3>       
          <EduMe_Cost>      </EduMe_Cost>       
          <A001_Cost>        </A001_Cost>        
          <A002_Cost>        </A002_Cost>        
          <A005_Cost>        </A005_Cost>        
          <A006_Cost>        </A006_Cost>        
          <House_Detail1>    </House_Detail1>    
          <House_Detail2>    </House_Detail2>    
          <House_Detail3>    </House_Detail3>    
          <House_Detail4>    </House_Detail4>    
          <House_Amt1>       </House_Amt1>       
          <House_Amt3>       </House_Amt3>       
          <Donation1>        </Donation1>        
          <Donation2>        </Donation2>        
          <Donation3>        </Donation3>        
          <Donation4>        </Donation4>        
          <Donation5>        </Donation5>        
          <Local_K_Annuity>  </Local_K_Annuity>  
          <P_Annuity>        </P_Annuity>        
          <Annuity>          </Annuity>          
          <Invest_Amt1>      </Invest_Amt1>      
          <Credit_Card1>     </Credit_Card1>     
          <Credit_Card2>     </Credit_Card2>     
          <Credit_Card5>     </Credit_Card5>     
          <Credit_Card6>     </Credit_Card6>     
          <Mycom_Stock>      </Mycom_Stock>      
          <House_Interest>   </House_Interest>   
          <MarryCost>        </MarryCost>        
          <MoveCost>         </MoveCost>         
          <FeneralCost>      </FeneralCost>   
          <Retirement_Annuity> </Retirement_Annuity>  
	</basic>
<%
 End If
 
 Set Rs = Nothing
%>	      
</root>
<%
Set Doc = Nothing
%><!--#include virtual="/Common_Files/sysAdoDiscon.html" -->
