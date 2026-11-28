<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

    <title>Calculation Result</title>

    <style>

        body{
            font-family: Arial, sans-serif;
            background-color: #ffe6f0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .box{
            background-color: white;
            width: 400px;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.1);
            text-align: center;
        }

        h2{
            color: #ff4d94;
            margin-bottom: 25px;
        }

        p{
            font-size: 18px;
            color: #444;
            line-height: 1.8;
        }

        strong{
            color: #cc0066;
        }

        a{
            display: inline-block;
            margin-top: 20px;
            padding: 10px 18px;
            background-color: #ff66a3;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }

        a:hover{
            background-color: #ff3385;
        }

    </style>

</head>

<body>

    <div class="box">

        <h2>Calculation Result</h2>

        <jsp:useBean id="calc"
                     class="com.lab.bean.CalculatorBean" />

        <jsp:setProperty name="calc"
                         property="*" />

        <p>
            The sum of

            <strong>
                <jsp:getProperty name="calc"
                                 property="number1" />
            </strong>

            and

            <strong>
                <jsp:getProperty name="calc"
                                 property="number2" />
            </strong>

            is

            <strong>
                <jsp:getProperty name="calc"
                                 property="sum" />
            </strong>

        </p>

        <a href="calculator.html">
            Calculate Again
        </a>

    </div>

</body>

</html>