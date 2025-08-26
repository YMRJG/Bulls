function Jumin_Check(Jumin_No){
	<%if date() <= "2024-01-14" then%>
	return true;
	<%end if%>
	var juminCheckYn = false;

	if (juminCheckYn != true){
		while(Jumin_No.indexOf("-")!=-1){
			Jumin_No= Jumin_No.replace("-","");
		}
	
//alert(Jumin_No);
		// 주민번호 앞부분이 년월일에 맞는 포맷인지 체크
//		var CheckYear = Jumin_No.substring(6,7);
	
//		if ( CheckYear == "1" || CheckYear == "2" || CheckYear == "5" || CheckYear == "6" ) {
//			var JuminNo1 = '19' + Jumin_No.substring(0,6);
//		} else if ( CheckYear == "9" || CheckYear == "0" ) {
//			var JuminNo1 = '18' + Jumin_No.substring(0,6);
//		} else {
//			var JuminNo1 = '20' + Jumin_No.substring(0,6);
//		}
	
//		var MyRegExp = IsDate(JuminNo1);
	
//		if (MyRegExp == false){
//			return false;
//		}
		
		// 외국인은 체크하지 않음.	
		
		if (Jumin_No.charAt(6) >= 5) {
			return true;
		}
		//예외처리
		if ("4909162026011" )
		{
			return true;
		}
		//주민번호 체크 알고리즘으로 체크하기 
		var val = 0; 
		var jno = Jumin_No;
		for ( var i = 0; i <=11 ; i++){ 
			val = val + ((i%8+2) * parseInt(jno.substring(i,i+1))) 
		} 
		val = 11 - (val % 11) 
		val = val % 10 
		
		if (val != jno.substring(12,13)) { 
			return false; 
//			alert("aa");
		} 
	}
	return true; 
}
