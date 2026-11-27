<?php

    include('connect.php');

    $id=$_POST["id"];
    $sql = "delete from students where id='$id'";
    mysqli_query($con,$sql);//query run
    

?>