<%
	Dim YearAcc_Type,		TypeRs,		sDef1,		Img_Type,		Down_Type	,YearAcc_Base_Year,		Target_Use_Yn
	Dim ComYearAcc_Type,		ComTypeRs

	YearAcc_Base_Year = "2017"

	Target_Use_Yn = "Y"

	'/* 회사 연말정산 진행 타입 */
	SDEF = ""
	SDEF = SDEF & " SELECT"
	SDEF = SDEF & " 			 ISNULL(A.YearAcc_Type,'A030')	AS	ComYearAcc_Type"
	SDEF = SDEF & " FROM		ASP_COMMON.dbo.TB7001 A"
	SDEF = SDEF & " WHERE		1=1"
	SDEF = SDEF & " AND 		A.COM_CODE = '"& COM_CODE &"' "

	Set ComTypeRs = Dbcon.Execute(sDef)

	If Not ComTypeRs.BOF or Not ComTypeRs.EOF Then
		ComYearAcc_Type = ComTypeRs("ComYearAcc_Type")
	Else
		ComYearAcc_Type = "" 
	End if 
		
	ComTypeRs.Close
	Set ComTypeRs = Nothing

	SDEF = ""
	SDEF = SDEF & " SELECT"
	SDEF = SDEF & " 			 ISNULL(A.YEAR_CALCU_TYPE,'A030')				AS	YearAcc_Type"
	SDEF = SDEF & " FROM		ASP1.dbo.TB2001 A"
	SDEF = SDEF & " WHERE		1=1"
	SDEF = SDEF & " AND 		A.COM_CODE = '"& COM_CODE &"' "
	SDEF = SDEF & " AND			A.EMP_NO = '"& EMP_NO &"'	 "

	Set TypeRs = Dbcon.Execute(sDef)

	If Not TypeRs.BOF or Not TypeRs.EOF Then
		YearAcc_Type = TypeRs("YearAcc_Type")
	Else
		YearAcc_Type = "" 
	End if 
		
	TypeRs.Close
	Set TypeRs = Nothing

	If YearAcc_Type = "A010"  Then
		YearAcc_Type = "A_Type"
	ElseIf YearAcc_Type = "A030"  Then 
		YearAcc_Type = "C_Type"
	Else 
		YearAcc_Type = "B_Type"
	End If 

	'response.write YearAcc_Type

	If YearAcc_Type = "A_Type" or YearAcc_Type = "C_Type" Then
		Img_Type = "Sub_1"
	Else
		Img_Type = "Sub_2"
	End If

Private Function Convert_FormatNumber_New(Get_Num)
	If Get_Num = "0" Then
		Convert_FormatNumber_New  = ""
	Else
		Convert_FormatNumber_New = FormatNumber(Get_Num,0)
	End If
End Function
%>
