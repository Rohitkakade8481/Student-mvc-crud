<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<html>
<head>
    <title>Add / Update Student</title>
    <style>
        /* Body styling */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7f8;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        /* Form container */
        form {
            background-color: #ffffff;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            width: 350px;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }

        /* Input fields */
        input[type="text"] {
            width: 100%;
            padding: 10px 12px;
            margin: 8px 0 20px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            transition: 0.3s;
        }

        input[type="text"]:focus {
            border-color: #4CAF50;
            outline: none;
        }

        /* Save button */
        button {
            width: 100%;
            background-color: #4CAF50;
            color: white;
            padding: 12px 0;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s;
        }

        button:hover {
            background-color: #45a049;
        }

        /* Back link */
        a {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #555;
            text-decoration: none;
            font-size: 14px;
        }

        a:hover {
            color: #4CAF50;
        }
    </style>
</head>
<body>

<form action="/save" method="post">

    <!-- Hidden ID (Update ke time use hota hai) -->
    <input type="hidden" name="id" value="${student.id}" />

    <h2>Add / Update Student</h2>

    Name:
    <input type="text" name="name" value="${student.name}" />

    Email:
    <input type="text" name="email" value="${student.email}" />

    <button type="submit">Save</button>

    <a href="/">⬅ Back to List</a>

</form>

</body>
</html>
