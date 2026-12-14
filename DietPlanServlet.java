package com.servlet;

import java.io.IOException; 
import java.util.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/dietplan")
public class DietPlanServlet extends HttpServlet {

    // Sample diet plans with food nutrient data
    private static final Map<String, List<FoodItem>> dietPlans = new HashMap<>();

    static {
        dietPlans.put("weight_loss", Arrays.asList(
            new FoodItem("Oatmeal with berries", 250, 8, 40, 5, "Breakfast"),
            new FoodItem("Boiled eggs", 78, 6, 1, 5, "Breakfast"),
            new FoodItem("Grilled chicken salad", 350, 40, 10, 7, "Lunch"),
            new FoodItem("Steamed veggies with tofu", 300, 25, 20, 11, "Dinner"),
            new FoodItem("Greek yogurt", 120, 15, 8, 0, "Snack")
        ));
        dietPlans.put("muscle_gain", Arrays.asList(
            new FoodItem("Omelet with spinach", 350, 30, 5, 20, "Breakfast"),
            new FoodItem("Steak and sweet potato", 600, 55, 45, 15, "Lunch"),
            new FoodItem("Salmon and quinoa", 550, 50, 35, 18, "Dinner"),
            new FoodItem("Protein shake", 200, 40, 6, 2, "Post Workout")
        ));
        dietPlans.put("maintenance", Arrays.asList(
            new FoodItem("Whole grain toast & avocado", 300, 10, 38, 14, "Breakfast"),
            new FoodItem("Turkey sandwich and salad", 450, 35, 40, 10, "Lunch"),
            new FoodItem("Baked chicken & veggies", 500, 45, 25, 14, "Dinner"),
            new FoodItem("Mixed nuts", 150, 5, 8, 12, "Snack")
        ));
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Get parameters from request
        String plan = req.getParameter("plan");
        String heightStr = req.getParameter("height");
        String weightStr = req.getParameter("weight");

        double height = 170;
        double weight = 70;
        try {
            if(heightStr != null) height = Double.parseDouble(heightStr);
            if(weightStr != null) weight = Double.parseDouble(weightStr);
        } catch(NumberFormatException e) { }

        // Calculate daily calorie need (simplified Mifflin-St Jeor)
        double dailyCalories = calcCalories(height, weight);
        // Calculate protein need (1.6g * weight)
        double dailyProtein = weight * 1.6;

        // Get diet plan food items
        List<FoodItem> foods = dietPlans.getOrDefault(plan, dietPlans.get("weight_loss"));

        // Set attributes to pass to JSP
        req.setAttribute("dietPlan", plan);
        req.setAttribute("height", height);
        req.setAttribute("weight", weight);
        req.setAttribute("dailyCalories", dailyCalories);
        req.setAttribute("dailyProtein", dailyProtein);
        req.setAttribute("foods", foods);

        req.getRequestDispatcher("/dietplan.jsp").forward(req, resp);
    }

    private double calcCalories(double heightCm, double weightKg) {
        int age = 30; // assume fixed age
        double bmr = 10*weightKg + 6.25*heightCm - 5*age + 5;
        return bmr * 1.55; // moderate activity factor
    }

    // Simple inner class to hold food data
    public static class FoodItem {
        private String name;
        private double calories;
        private double protein;
        private double carbs;
        private double fat;
        private String mealTime;

        public FoodItem(String name, double calories, double protein, double carbs, double fat, String mealTime) {
            this.name = name;
            this.calories = calories;
            this.protein = protein;
            this.carbs = carbs;
            this.fat = fat;
            this.mealTime = mealTime;
        }
        // getters
        public String getName() { return name; }
        public double getCalories() { return calories; }
        public double getProtein() { return protein; }
        public double getCarbs() { return carbs; }
        public double getFat() { return fat; }
        public String getMealTime() { return mealTime; }
    }

}
