
package com.skillbridge;

import com.google.genai.Client;
import com.google.genai.types.GenerateContentResponse;

public class GeminiService {

    public static String getResponse(String question) {

        try {
            String apiKey = System.getenv("GEMINI_API_KEY");

            if (apiKey == null || apiKey.isEmpty()) {
                return "Gemini API key not found.";
            }

            Client client = Client.builder()
                    .apiKey(apiKey)
                    .build();

            GenerateContentResponse response =
                    client.models.generateContent(
"gemini-3.5-flash-lite",                            "You are SkillBridge AI Career Assistant. "
                            + "Give helpful and beginner-friendly career guidance "
                            + "to students. Answer this question: "
                            + question,
                            null
                    );

            return response.text();

        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("GEMINI ERROR: " + e.getMessage());
            return "Sorry! AI Assistant is temporarily unavailable.";
        }
    }
}
