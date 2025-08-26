// 레포트 보여주기 함수
function ViewerReport(rpx,xml) {
	var hostip = "int.insa.co.kr";
	var hostpath = window.location.pathname;
	hostpath = hostpath.substring(0,hostpath.lastIndexOf("/")+1);

	Viewer1.Initialize();
	Viewer1.Server = "http://" + hostip + "/Print" + hostpath ;
	Viewer1.ReportLayout = rpx;
	
	if (xml != "") {
		Req_Url = "http://" + hostip + "/Print" + hostpath + "Xml/" + xml;
		window.open(Req_Url);
		Viewer1.FileUrl= Req_Url;
	}
	
 	Viewer1.Export = 1;			// 내보내기 기능 사용유무
	Viewer1.ViewToolBar = 1;	// 도구바 보여주기 기능 유무
	Viewer1.debugging = 1;		// 에러 보이기
	Viewer1.SetZoom = -1;
	Viewer1.RunViewer();

}
// 레포트 보여주기 함수
function ViewerReport_New(rpx, xml) {

	var hostip = "192.168.0.83";
	var hostpath = window.location.pathname;
	
	//alert("hostpath " + hostpath);
	
	hostpath = hostpath.substring(0,hostpath.lastIndexOf("/")+1);
	
	Viewer1.Initialize();
	Viewer1.Server = "http://" + hostip + hostpath  + "Print/";
	
	//alert("http://" + hostip + hostpath  + "Print/");
	
	Viewer1.ReportLayout = rpx;
	
	if (xml != "") {
		//Req_Url = "http://" + hostip + hostpath  + "Print" + "/Xml/" + xml;
		
		Req_Url = "http://" + hostip + hostpath  + xml;
		
		//alert("Xml " + Req_Url);
		//window.open(Req_Url);
		Viewer1.FileUrl= Req_Url;
	}
	
 	Viewer1.Export = 1;			// 내보내기 기능 사용유무
	Viewer1.ViewToolBar = 1;	// 도구바 보여주기 기능 유무
	Viewer1.debugging = 1;		// 에러 보이기
	Viewer1.SetZoom = -1;
	Viewer1.RunViewer();

}


// ReportExpress Viewer 설치
function ViewerInstall() {
   	var ReValue = 1;
		// Viewer Check
//		ReValue=window.showModalDialog("http://192.168.0.83/cabsoft/instre/inst.htm","InstallWindow", "dialogWidth:400px;dialogHeight:120px; center:yes; help:no; status:no; scroll:no; resizable:no");
		ReValue=window.showModalDialog("http://www.paycentero.com/cabsoft/instre/inst.htm","InstallWindow", "dialogWidth:365px;dialogHeight:165px; center:yes; help:no; status:no; scroll:no; resizable:no");
	switch (ReValue){
   	case -1:
		ReValue=window.showModalDialog("http://192.168.0.83/cabsoft/instre/cancel.htm","InstallWindow", "dialogWidth:365px;dialogHeight:165px; center:yes; help:no; status:no; scroll:no; resizable:no");
                // (보안 경고 창에서 취소 버튼을 누른 상태에서) 다시 설치하기 위하여 확인 버튼을 누른 경우
  		if (ReValue == -1) 
  			history.go(0); // 내 자신 페이지 reload
   		else {	// 취소 버튼을 누른 경우
		        history.go(-1); // 이전 페이지로 이동
		//        document.href = "http://asp.hr1.co.kr";  // 이동하고자 하는 페이지 지정
        	} 
   	case -2:
   		alert ("Microsoft Internet Explorer 5.0이상에서 보실 수 있습니다!!!", 64, "ReportExpress Viewer")
	default: 
	}
}

function DetectViewerControl() {
	try
	{
	var xObj = new ActiveXObject("ReportExpress.Viewer");

	if(xObj)
		Installed = true;
	else
		Installed = false;
	}

	catch(ex)
	{
	Installed = false;
	}

	if(Installed == true) {
		var Viewer_Ver = xObj.version;
	}

	if((Installed == true) && (Viewer_Ver == "3.3.0.56")) {
		//alert("Report Express Viewer Control이 설치되어 있습니다.");
	} else {
		alert("Report Express Viewer Control이 설치되지 있지 않습니다\n설치를 시작합니다\n최초 1회만 설치되며 시스템의 사양에 따라 1분~2분정도 소요됩니다");
		ViewerInstall();
		//window.location.reload(); 
	}
}
