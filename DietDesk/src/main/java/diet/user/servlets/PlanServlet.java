package diet.user.servlets;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Servlet implementation class PlanServlet
 */
@WebServlet("/PlanServlet")
public class PlanServlet extends HttpServlet {
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	private static final String TOKEN = "Bearer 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";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        int age = Integer.parseInt(request.getParameter("age"));
        String gender = request.getParameter("gender");
        double weight = Double.parseDouble(request.getParameter("weight"));
        double height = Double.parseDouble(request.getParameter("height"));
        String goal = request.getParameter("goal");
        String activity = request.getParameter("activity_level");

        String prompt = "Create a detailed fitness and diet plan for a " + age + " year old "+gender +" person. " +
                "Weight: " + weight + "kg, Height: " + height + "cm, Goal: " + goal + ", Activity Level: " + activity;

        // Call OpenRouter
        URL url = new URL("https://openrouter.ai/api/v1/chat/completions");
        HttpURLConnection con = (HttpURLConnection) url.openConnection();
        con.setRequestMethod("POST");
        con.setRequestProperty("Authorization", TOKEN);
        con.setRequestProperty("Content-Type", "application/json");
        con.setDoOutput(true);

        JSONObject payload = new JSONObject();
        payload.put("model", "mistralai/mistral-7b-instruct:free");
        JSONArray messages = new JSONArray();
        messages.put(new JSONObject().put("role", "user").put("content", prompt));
        payload.put("messages", messages);

        try (OutputStream os = con.getOutputStream()) {
            os.write(payload.toString().getBytes("UTF-8"));
        }

        BufferedReader br = new BufferedReader(new InputStreamReader(con.getInputStream()));
        StringBuilder sb = new StringBuilder();
        String line;
        while ((line = br.readLine()) != null) {
            sb.append(line);
        }
        br.close();

        JSONObject resultJson = new JSONObject(sb.toString());
        String ai_plan = resultJson.getJSONArray("choices")
                          .getJSONObject(0)
                          .getJSONObject("message")
                          .getString("content");

        // Forward to result page
        request.setAttribute("name", name);
        request.setAttribute("age", age);
        request.setAttribute("gender", gender);
        request.setAttribute("weight", weight);
        request.setAttribute("height", height);
        request.setAttribute("goal", goal);
        request.setAttribute("activity", activity);
        request.setAttribute("ai_plan", ai_plan);
                
        request.getRequestDispatcher("/user/diet_result.jsp").forward(request, response);
    }
}
