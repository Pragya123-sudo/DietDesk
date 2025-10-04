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
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            /* margin: 20px; */
            /* background-color: #f8f8f8; */
            background-image: linear-gradient(to bottom right, #a7c4fe, #d5b8ff);
            color: #333;
            line-height: 1.6;
        }
        h1 {
        	margin-top: 20px;
            color: #2c3e50;
            text-align: center;
            margin-bottom: 30px;
            font-size: 2.5em;
        }
        .container {
            max-width: 900px;
            margin: 0 auto;
            padding: 25px;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }
        .section {
            margin-bottom: 30px;
            padding: 20px;
            border-left: 5px solid #3498db;
            background-color: #ecf0f1;
            border-radius: 5px;
        }
        .section:nth-of-type(even) {
            border-left: 5px solid #2ecc71;
            background-color: #e8f8f5;
        }
        .section h2 {
            color: #1a5276;
            margin-top: 0;
            font-size: 1.8em;
            border-bottom: 2px solid rgba(0, 0, 0, 0.1);
            padding-bottom: 10px;
            margin-bottom: 15px;
        }
        .section ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .section ul li {
            background-color: #f4f4f4;
            margin-bottom: 8px;
            padding: 10px 15px;
            border-radius: 4px;
            display: flex;
            align-items: center;
        }
        .section ul li:last-child {
            margin-bottom: 0;
        }
        .section ul li strong {
            color: #555;
            margin-right: 8px;
            min-width: 90px; /* Aligns the "Examples:" text */
        }
        .section p {
            margin-bottom: 10px;
            color: #555;
        }
        .note {
            margin-top: 40px;
            padding: 20px;
            background-color: #fff3cd;
            border: 1px solid #ffeeba;
            color: #856404;
            text-align: center;
            border-radius: 8px;
            font-style: italic;
        }

        /* Icons/Emojis (as an alternative to images without external resources) */
        .icon {
            margin-right: 10px;
            font-size: 1.2em;
        }
        .carb-icon { color: #e67e22; } /* Orange */
        .protein-icon { color: #9b59b6; } /* Purple */
        .fat-icon { color: #f1c40f; } /* Yellow */
        .fiber-icon { color: #1abc9c; } /* Turquoise */
        .vitamin-icon { color: #e74c3c; } /* Red */
        .mineral-icon { color: #34495e; } /* Dark Blue */
        .water-icon { color: #3498db; } /* Blue */
    </style>
</head>
<body>
	<%@include file="/common/header.html"%>
	<div class="main-div">
		<h1>Understanding Food Components</h1>
    <h5 style="text-align: center; margin-bottom: 30px; color: #666;">
        Explore the essential nutrients and substances found in the food we eat.
    </h5>

    <div class="container" style="margin-bottom: 20px;">

        <div class="section">
            <h2><span class="icon carb-icon">&#127835;</span> Carbohydrates</h2>
            <p>Carbohydrates are the body's primary source of energy. They are broken down into glucose, which is used for immediate energy or stored as glycogen.</p>
            <ul>
                <li><strong>Examples:</strong> Grains (rice, bread, pasta), fruits, vegetables (potatoes, corn), legumes, dairy products.</li>
            </ul>
        </div>

        <div class="section">
            <h2><span class="icon protein-icon">&#129381;</span> Proteins</h2>
            <p>Proteins are crucial for building and repairing tissues, making enzymes and hormones, and supporting immune function. They are made up of amino acids.</p>
            <ul>
                <li><strong>Examples:</strong> Meat (chicken, beef), fish, eggs, dairy (milk, cheese), beans, lentils, nuts, seeds.</li>
            </ul>
        </div>

        <div class="section">
            <h2><span class="icon fat-icon">&#129364;</span> Fats (Lipids)</h2>
            <p>Fats provide concentrated energy, help absorb fat-soluble vitamins, and are essential for cell membrane structure and hormone production. Healthy fats are vital.</p>
            <ul>
                <li><strong>Examples:</strong> Avocados, nuts, seeds, olive oil, fatty fish (salmon), butter, cheese.</li>
            </ul>
        </div>

        <div class="section">
            <h2><span class="icon fiber-icon">&#127807;</span> Fiber</h2>
            <p>Dietary fiber, a type of carbohydrate, is not digested but is essential for digestive health, regulating blood sugar, and promoting satiety.</p>
            <ul>
                <li><strong>Examples:</strong> Whole grains, fruits (especially with skin), vegetables, legumes, nuts, seeds.</li>
            </ul>
        </div>

        <div class="section">
            <h2><span class="icon vitamin-icon">&#127815;</span> Vitamins</h2>
            <p>Vitamins are organic compounds required in small quantities for various metabolic functions, growth, and overall health. They are either fat-soluble or water-soluble.</p>
            <ul>
                <li><strong>Examples:</strong>
                    <ul>
                        <li><strong>Vitamin A:</strong> Carrots, sweet potatoes, spinach</li>
                        <li><strong>Vitamin C:</strong> Oranges, strawberries, bell peppers</li>
                        <li><strong>Vitamin D:</strong> Fatty fish, fortified milk, sunlight</li>
                        <li><strong>B Vitamins:</strong> Whole grains, meat, leafy greens</li>
                    </ul>
                </li>
            </ul>
        </div>

        <div class="section">
            <h2><span class="icon mineral-icon">&#129657;</span> Minerals</h2>
            <p>Minerals are inorganic elements that are essential for bone health, nerve function, fluid balance, and many other bodily processes. They are obtained from soil and water, then transferred to plants and animals.</p>
            <ul>
                <li><strong>Examples:</strong>
                    <ul>
                        <li><strong>Calcium:</strong> Dairy, leafy greens</li>
                        <li><strong>Iron:</strong> Red meat, spinach, lentils</li>
                        <li><strong>Potassium:</strong> Bananas, potatoes, avocados</li>
                        <li><strong>Sodium:</strong> Table salt, processed foods</li>
                    </ul>
                </li>
            </ul>
        </div>

        <div class="section">
            <h2><span class="icon water-icon">&#128167;</span> Water</h2>
            <p>Water is the most abundant compound in the body and is vital for almost all bodily functions, including nutrient transport, temperature regulation, lubrication, and waste removal.</p>
            <ul>
                <li><strong>Examples:</strong> Plain water, fruits, vegetables, beverages.</li>
            </ul>
        </div>

        <div class="note">
            <strong>Note:</strong> A balanced diet containing a variety of whole foods is the best way to ensure you get all these essential nutrients. Consult a healthcare professional or registered dietitian for personalized dietary advice.
        </div>

    </div>
	</div>
	<%@include file="/common/footer.jsp" %>
</body>
</html>