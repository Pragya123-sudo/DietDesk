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
            color: #a04000; /* Darker brown/orange for a 'deficiency' feel */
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
            border-left: 5px solid #cb4335; /* Reddish for warning */
            background-color: #fbecec; /* Lighter red tint */
            border-radius: 5px;
        }
        .section:nth-of-type(even) {
            border-left: 5px solid #d35400; /* Orange for alternate visual */
            background-color: #fef5e7; /* Lighter orange tint */
        }
        .section h2 {
            color: #830000; /* Darker red for headings */
            margin-top: 0;
            font-size: 1.8em;
            border-bottom: 2px solid rgba(0, 0, 0, 0.1);
            padding-bottom: 10px;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }
        .section h2 .icon {
            margin-right: 10px;
            font-size: 1.5em; /* Larger icons for headings */
        }
        .section p {
            margin-bottom: 10px;
            color: #555;
        }
        .disease-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .disease-list li {
            background-color: #fdf5f5; /* Very light red */
            margin-bottom: 8px;
            padding: 10px 15px;
            border-radius: 4px;
            border: 1px solid #fce4e4; /* Light border */
        }
        .disease-list li:last-child {
            margin-bottom: 0;
        }
        .disease-list li strong {
            color: #b03a2e; /* Disease name color */
            margin-right: 5px;
        }
        .disease-list ul { /* For nested lists of symptoms/sub-diseases */
            list-style: disc;
            margin-top: 5px;
            margin-left: 25px;
            color: #666;
        }
        .note {
            margin-top: 40px;
            padding: 20px;
            background-color: #fee9b8; /* Light yellow warning */
            border: 1px solid #fdda8a;
            color: #926b0e; /* Darker yellow text */
            text-align: center;
            border-radius: 8px;
            font-style: italic;
        }

        /* Icons/Emojis */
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
		<h1>Common Nutrient Deficiency Diseases</h1>
    <h5 style="text-align: center; margin-bottom: 30px; color: #666;">
        Understanding the health consequences of inadequate nutrient intake.
    </h5>

    <div class="container" style="margin-bottom: 20px;">

        <div class="section">
            <h2><span class="icon carb-icon">&#127835;</span> Carbohydrates Deficiency</h2>
            <p>While severe carbohydrate deficiency is rare in a balanced diet, prolonged very low intake can lead to:</p>
            <ul class="disease-list">
                <li><strong>Ketosis/Ketoacidosis:</strong> When the body burns fat for fuel, producing ketones. Can be dangerous if levels get too high.</li>
                <li><strong>Fatigue & Weakness:</strong> Lack of primary energy source.</li>
                <li><strong>Headaches & Irritability:</strong> Brain needs glucose to function optimally.</li>
                <li><strong>Muscle Loss:</strong> Body may break down protein (muscle) for energy if carbs are insufficient.</li>
            </ul>
        </div>

        <div class="section">
            <h2><span class="icon protein-icon">&#129381;</span> Proteins Deficiency</h2>
            <p>Protein-energy malnutrition (PEM) is a serious condition, especially in children:</p>
            <ul class="disease-list">
                <li><strong>Kwashiorkor:</strong> Severe protein deficiency, often with adequate calorie intake.
                    <ul>
                        <li>Symptoms: Edema (swelling), distended belly, stunted growth, skin lesions, brittle hair, weakened immune system.</li>
                    </ul>
                </li>
                <li><strong>Marasmus:</strong> Severe deficiency of both protein and calories.
                    <ul>
                        <li>Symptoms: Extreme emaciation ("skin and bones" appearance), severe growth retardation, muscle wasting, weakness.</li>
                    </ul>
                </li>
                <li><strong>General Symptoms:</strong> Weakened immune system, delayed wound healing, muscle wasting, hair loss, brittle nails.</li>
            </ul>
        </div>

        <div class="section">
            <h2><span class="icon fat-icon">&#129364;</span> Fats Deficiency</h2>
            <p>Essential fatty acid deficiency can lead to:</p>
            <ul class="disease-list">
                <li><strong>Dry, Scaly Skin & Hair Loss:</strong> Fats are crucial for skin and hair health.</li>
                <li><strong>Impaired Growth:</strong> Especially in infants and children.</li>
                <li><strong>Reduced Absorption of Fat-Soluble Vitamins:</strong> Vitamins A, D, E, K need fats to be absorbed. This can indirectly lead to deficiencies of these vitamins.</li>
                <li><strong>Weakened Immune Function:</strong> Fats play a role in immune response.</li>
            </ul>
        </div>

        <div class="section">
            <h2><span class="icon fiber-icon">&#127807;</span> Fiber Deficiency</h2>
            <p>Lack of adequate dietary fiber is linked to several digestive and metabolic issues:</p>
            <ul class="disease-list">
                <li><strong>Constipation:</strong> Most common symptom, as fiber adds bulk and aids bowel regularity.</li>
                <li><strong>Diverticular Disease:</strong> Small pouches forming in the colon wall, potentially leading to inflammation (diverticulitis).</li>
                <li><strong>Increased Risk of Hemorrhoids:</strong> Due to straining during bowel movements.</li>
                <li><strong>Higher Blood Sugar Swings:</strong> Fiber helps regulate glucose absorption.</li>
                <li><strong>Increased Risk of Heart Disease & Type 2 Diabetes:</strong> Indirectly, as fiber helps manage cholesterol and blood sugar.</li>
            </ul>
        </div>

        <div class="section">
            <h2><span class="icon vitamin-icon">&#127815;</span> Vitamins Deficiency</h2>
            <p>Each vitamin has specific deficiency diseases:</p>
            <ul class="disease-list">
                <li><strong>Vitamin A:</strong> Night blindness, xerophthalmia (dry eyes), impaired immune function.</li>
                <li><strong>Vitamin B1 (Thiamine):</strong> Beriberi (nerve damage, heart problems).</li>
                <li><strong>Vitamin B3 (Niacin):</strong> Pellagra (Dermatitis, Diarrhea, Dementia - the "3 Ds").</li>
                <li><strong>Vitamin B9 (Folate):</strong> Megaloblastic anemia, neural tube defects in newborns.</li>
                <li><strong>Vitamin B12 (Cobalamin):</strong> Pernicious anemia, nerve damage.</li>
                <li><strong>Vitamin C (Ascorbic Acid):</strong> Scurvy (fatigue, gum inflammation, joint pain, poor wound healing).</li>
                <li><strong>Vitamin D:</strong> Rickets (bone softening in children), Osteomalacia (bone softening in adults), increased risk of osteoporosis.</li>
                <li><strong>Vitamin K:</strong> Impaired blood clotting, excessive bleeding.</li>
            </ul>
        </div>

        <div class="section">
            <h2><span class="icon mineral-icon">&#129657;</span> Minerals Deficiency</h2>
            <p>Minerals are vital; their deficiencies can cause:</p>
            <ul class="disease-list">
                <li><strong>Iron:</strong> Iron-deficiency anemia (fatigue, weakness, pallor, shortness of breath).</li>
                <li><strong>Calcium:</strong> Osteoporosis (brittle bones), Rickets (in children with Vitamin D deficiency), muscle cramps.</li>
                <li><strong>Iodine:</strong> Goiter (enlarged thyroid gland), intellectual disabilities (cretinism in infants).</li>
                <li><strong>Zinc:</strong> Impaired immune function, delayed wound healing, hair loss, stunted growth, skin lesions.</li>
                <li><strong>Potassium:</strong> Hypokalemia (muscle weakness, fatigue, heart rhythm abnormalities).</li>
                <li><strong>Magnesium:</strong> Muscle cramps, fatigue, irregular heartbeat.</li>
            </ul>
        </div>

        <div class="section">
            <h2><span class="icon water-icon">&#128167;</span> Water Deficiency (Dehydration)</h2>
            <p>Water is essential for life. Lack of sufficient water leads to dehydration:</p>
            <ul class="disease-list">
                <li><strong>Mild Dehydration:</strong> Thirst, dry mouth, fatigue, decreased urine output, headache.</li>
                <li><strong>Moderate Dehydration:</strong> Increased heart rate, dizziness, confusion, sunken eyes, lack of tears.</li>
                <li><strong>Severe Dehydration:</strong> Extreme thirst, low blood pressure, rapid breathing, shock, unconsciousness, kidney failure. Can be life-threatening.</li>
                <li><strong>Heatstroke:</strong> A severe heat-related illness often linked to dehydration.</li>
            </ul>
        </div>

        <div class="note">
            <strong>Important Note:</strong> This information is for general knowledge only and should not replace professional medical advice. If you suspect you have a nutrient deficiency or are experiencing concerning symptoms, please consult a healthcare professional. A balanced diet is key to preventing most deficiencies.
        </div>

    </div>
	</div>
	<%@include file="/common/footer.jsp" %>
</body>
</html>