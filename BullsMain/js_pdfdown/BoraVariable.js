
var ROOT_PATH = "http://192.168.0.83"

var DATE_SEPARATOR = "-";
var includeDateSeparator = "-";
var allowLowerCase = false;
var COMPANYID = "Bora";
var PROGRESS_BAR;

var STATUS_INSERT = "INS";
var STATUS_UPDATE = "UPD";
var STATUS_DELETE = "DEL";
var STATUS_NORMAL = "SEL";

var INQUIREMODE = false;

var SystemAlertDisplay = false;

var MASTER_FIELD_LIST = null;
var DETAIL_FIELD_LIST = null;

var ERROREXPRESSION = new RegExp(/(##.+##)/);
var ERRORCODEEXP = new RegExp(/\[ERRORCODE:(\w{4})\]/);
var EMPTYFIELDEXP = new RegExp(/\[PARAMETER:(.{1,})\]/);
var CURRENTICON = "";

var subCondition = "";

var sep = "_";
var k_sep="|";	
var q_sep="^";
var recSep="&";	
var d_row_sep = sep+sep;	


var currentRowNumForDD = -1;

var LR_IMAGE_SRC = "./images/report/lr.gif";
var TR_IMAGE_SRC = "./images/report/tr.gif";
var CT_IMAGE_SRC = "./images/report/ct.gif";
var SR_IMAGE_SRC = "./images/report/sr.gif";


function debugAlert(msg) {
	//var win = window.open("_about:blank");
	//win.document.write(msg);
	return;
}

function isKeyCode(type, value) {
	if(type == 1) {
		return value == 113;
	} else if(type == 2) {
		return value == 118;
	} else if(type == 3) {
		return value == 119;
	} else {
		return false;
	}
}
function isTabKey(value) {
	return value == 13;
}

function BoraEncode(src) {

	return encodeURI(src);
	
}
var allowEditMode = false;

function UserRole() {
	this.roles = new Array();
	this.addRole = function(role) {
		this.roles[this.roles.length] = role;
	}
	this.getRoles = function() {
		return this.roles;
	}
	this.hasRole = function(role) {
		for(var ii = 0 ; ii < this.roles.length ; ii++) {
			if(role.toUpperCase() == this.roles[ii].toUpperCase()) return true;
		}
		return false;
	}
}

var RoleManager = new UserRole();

var mouseOverColor = "#C0E0FF";
var fieldClickColor = "#FF80FF";