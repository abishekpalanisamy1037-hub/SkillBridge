package com.skillbridge;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

public class SkillExtractor {

    private static final String[] SKILLS = {
        "Java", "Python", "C", "C++", "HTML",
        "CSS", "JavaScript", "React", "Node.js",
        "MySQL", "SQL", "MongoDB", "JDBC",
        "Spring Boot", "Servlets", "Git",
        "GitHub", "PHP", "Excel", "Machine Learning"
    };

    public static List<String> extractSkills(String resumeText) {

        List<String> foundSkills = new ArrayList<>();

        if (resumeText == null || resumeText.isBlank()) {
            return foundSkills;
        }

        String text = resumeText.toLowerCase(Locale.ROOT);

        for (String skill : SKILLS) {

            String searchSkill = skill.toLowerCase(Locale.ROOT);

            if (text.contains(searchSkill)) {
                foundSkills.add(skill);
            }
        }

        return foundSkills;
    }
}
