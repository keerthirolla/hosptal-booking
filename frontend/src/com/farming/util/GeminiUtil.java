package com.farming.util;

import com.google.gson.*;
import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;

public class GeminiUtil {

    // 🔴 PASTE YOUR REAL KEY
    private static final String API_KEY = "AIzaSyD2MXCKIoVtlxo4U4oCUp-Y92mvJ5oBoMg";

    private static final String API_URL =
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=" + API_KEY;

    public static String askGemini(String question, String lang) {

        try {
            URL url = new URL(API_URL);
            HttpURLConnection con = (HttpURLConnection) url.openConnection();

            con.setRequestMethod("POST");
            con.setRequestProperty("Content-Type", "application/json");
            con.setDoOutput(true);

            // 🌐 Language instruction
            String langPrompt = "";
            if ("te".equals(lang)) langPrompt = "Answer in Telugu. ";
            else if ("hi".equals(lang)) langPrompt = "Answer in Hindi. ";
            else if ("ta".equals(lang)) langPrompt = "Answer in Tamil. ";
            else if ("kn".equals(lang)) langPrompt = "Answer in Kannada. ";

            // ✅ JSON BODY (CORRECT FORMAT)
            JsonObject text = new JsonObject();
            text.addProperty("text", langPrompt + question);

            JsonArray parts = new JsonArray();
            parts.add(text);

            JsonObject content = new JsonObject();
            content.add("parts", parts);

            JsonArray contents = new JsonArray();
            contents.add(content);

            JsonObject body = new JsonObject();
            body.add("contents", contents);

            OutputStreamWriter writer =
                new OutputStreamWriter(con.getOutputStream(), "UTF-8");
            writer.write(body.toString());
            writer.flush();
            writer.close();

            BufferedReader br;
            if (con.getResponseCode() == 200) {
                br = new BufferedReader(new InputStreamReader(con.getInputStream()));
            } else {
                br = new BufferedReader(new InputStreamReader(con.getErrorStream()));
            }

            StringBuilder response = new StringBuilder();
            String line;
            while ((line = br.readLine()) != null) {
                response.append(line);
            }
            br.close();

            // 🔍 DEBUG (IMPORTANT)
            System.out.println("Gemini Response: " + response);

            JsonObject json = JsonParser.parseString(response.toString()).getAsJsonObject();
            JsonArray candidates = json.getAsJsonArray("candidates");

            if (candidates != null && candidates.size() > 0) {
                JsonObject contentObj =
                    candidates.get(0).getAsJsonObject()
                              .getAsJsonObject("content");

                return contentObj
                        .getAsJsonArray("parts")
                        .get(0)
                        .getAsJsonObject()
                        .get("text")
                        .getAsString();
            }

            return "AI did not return any answer.";

        } catch (Exception e) {
            e.printStackTrace();
            return "AI server error. Please try again later.";
        }
    }
}
