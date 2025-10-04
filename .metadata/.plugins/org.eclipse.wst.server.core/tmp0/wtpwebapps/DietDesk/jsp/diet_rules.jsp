<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DietDesk</title>
<%@include file="/common/common_css.html" %>
<style>
        /* Internal CSS for basic styling */
        body {
            font-family: Arial, sans-serif;
            /* margin: 20px; */
            /* background-color: #f4f4f4; */
            background-image: linear-gradient(to bottom right, #a7c4fe, #d5b8ff);
            color: #333;
        }
        h1, h2 {
        	margin-top:20px;
            color: #0056b3;
            text-align: center;
        }
        .chart-container {
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap; /* Allows charts to wrap on smaller screens */
            gap: 20px; /* Space between charts */
            margin-top: 30px;
        }
        table {
            width: 45%; /* Approximately half width for two tables side-by-side */
            border-collapse: collapse;
            margin: 0 auto; /* Center individual tables */
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: center;
        }
        th {
            background-color: #e0f2f7;
            color: #0056b3;
            font-weight: bold;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        tr:hover {
            background-color: #e9e9e9;
        }
        .disclaimer {
            margin-top: 40px;
            padding: 15px;
            background-color: #fff3cd;
            border: 1px solid #ffeeba;
            color: #856404;
            text-align: center;
            border-radius: 5px;
        }
        /* Basic responsiveness */
        @media (max-width: 768px) {
            .chart-container {
                flex-direction: column; /* Stack charts vertically on smaller screens */
                align-items: center;
            }
            table {
                width: 90%; /* Make tables wider on smaller screens */
            }
        }
    </style>
</head>
<body>
	<%@include file="/common/header.html"%>
	<div class="main-div">
		<h1>Ideal Height & Weight Chart</h1>
    <h5 style="text-align: center; font-style: italic;">(Approximate values, consult a healthcare professional for personalized advice)</h5>

    <div class="chart-container" >
        <table>
            <thead>
                <tr>
                    <th colspan="2">Male</th>
                </tr>
                <tr>
                    <th>Height</th>
                    <th>Weight (kg)</th>
                </tr>
            </thead>
            <tbody>
                <tr><td>152 cm (5'0")</td><td>48 - 60</td></tr>
                <tr><td>157 cm (5'2")</td><td>52 - 64</td></tr>
                <tr><td>162 cm (5'4")</td><td>56 - 69</td></tr>
                <tr><td>167 cm (5'6")</td><td>60 - 73</td></tr>
                <tr><td>172 cm (5'8")</td><td>64 - 78</td></tr>
                <tr><td>177 cm (5'10")</td><td>68 - 83</td></tr>
                <tr><td>182 cm (6'0")</td><td>72 - 87</td></tr>
                <tr><td>187 cm (6'2")</td><td>76 - 92</td></tr>
                <tr><td>193 cm (6'4")</td><td>80 - 97</td></tr>
            </tbody>
        </table>

        <table>
            <thead>
                <tr>
                    <th colspan="2">Female</th>
                </tr>
                <tr>
                    <th>Height</th>
                    <th>Weight (kg)</th>
                </tr>
            </thead>
            <tbody>
                <tr><td>147 cm (4'10")</td><td>44 - 55</td></tr>
                <tr><td>152 cm (5'0")</td><td>46 - 58</td></tr>
                <tr><td>157 cm (5'2")</td><td>49 - 61</td></tr>
                <tr><td>162 cm (5'4")</td><td>52 - 64</td></tr>
                <tr><td>167 cm (5'6")</td><td>55 - 68</td></tr>
                <tr><td>172 cm (5'8")</td><td>58 - 72</td></tr>
                <tr><td>177 cm (5'10")</td><td>61 - 75</td></tr>
                <tr><td>182 cm (6'0")</td><td>64 - 79</td></tr>
                <tr><td>187 cm (6'2")</td><td>67 - 83</td></tr>
            </tbody>
        </table>
    </div>

    <div class="disclaimer" style="margin-bottom: 20px;">
        <strong>Disclaimer:</strong> This chart provides general guidelines for ideal weight ranges based on height.
        Individual ideal weights can vary significantly due to factors like body composition, age, genetics, and activity level.
        Always consult with a healthcare professional or a registered dietitian for personalized health and weight management advice.
    </div>
	</div>
	<%@include file="/common/footer.jsp" %>
</body>
</html>