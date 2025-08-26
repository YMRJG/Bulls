<?php

    $data = $_POST['photo'];

 //echo $data."<hr>";

    list($type, $data) = explode(';', $data);

 //echo $data."<hr>";

    list(, $data)      = explode(',', $data);

 //echo $data."<hr>";

    $data = base64_decode($data);

 //echo $data."<hr>";

    mkdir("./photos");

    file_put_contents("./photos/".time().".png", $data);

​

//그림파일 보여주기 

$dir = "./photos";

// 알고 있는 디렉토리를 열어서, 내용을 읽어들이는 작업입니다.

if (is_dir($dir)) {

    if ($dh = opendir($dir)) {

        while (($file = readdir($dh)) !== false) {

   if ($file=="." || $file=="..") continue;

            echo "<img src='".$dir."/".$file."'>$file\n";

  }

        closedir($dh);

    }

}

​

echo "<br><a href='sign.php'>싸인으로가기</a>";
