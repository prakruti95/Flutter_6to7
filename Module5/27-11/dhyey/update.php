<?php

    include('connect.php');

    $id=$_POST["id"];
    $name = $_POST["name"];
    $surname = $_POST["surname"];
    $email = $_POST["email"];
    $pass = $_POST["pass"];

    if($name=="" && $surname=="" && $email=="" && $pass=="")
    {
        echo '0';
    }
    else
    {
        $sql = "update students SET name='$name',surname='$surname',email='$email',pass='$pass' where id='$id'";
        mysqli_query($con,$sql);
    }

?>