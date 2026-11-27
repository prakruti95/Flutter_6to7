<?php

    include('connect.php');
    $sql = "select * from students";
    $req=mysqli_query($con,$sql);
    $resp = array();

    while($row = mysqli_fetch_array($req))
    {
        $value["id"]= $row["id"];
        $value["name"]= $row["name"];
        $value["surname"]= $row["surname"];
        $value["email"]= $row["email"];

        array_push($resp,$value);
    }

    echo json_encode($resp);
    mysqli_close($con);

?>