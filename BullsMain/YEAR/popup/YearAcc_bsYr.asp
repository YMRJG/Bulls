<%

Dim YearAcc_Base_Year

YearAcc_Base_Year = "2019"
	

'사용자정의 함수 추가
'필드값이 0이면 공백, 0이아니면 FormatNumber를 적용한다.
Private Function Convert_FormatNumber_New(Get_Num)

	If Get_Num = "0" Then
		Convert_FormatNumber_New = ""
	Else
		Convert_FormatNumber_New = FormatNumber(Get_Num,0)
	End If

End Function

%>
