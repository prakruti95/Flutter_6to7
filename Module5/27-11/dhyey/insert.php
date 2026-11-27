<?php

    include('connect.php');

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
        $sql = "insert into students(name,surname,email,pass)values('$name','$surname','$email','$pass')";
        mysqli_query($con,$sql);
    }

?>