<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="java.util.*"%>
<%@page import="com.servlet.DietPlanServlet.FoodItem"%>

<!DOCTYPE html>
<html>
<head>
  <title>Dynamic Gym Diet Plan</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
  <style>
   body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(to right, #f0f8ff 50%, #fff8f0 50%);
      overflow-x: hidden;
      padding-left: 230px;
      transition: padding-left 0.3s ease;
      min-height: 100vh;
      position: relative;
      padding-bottom: 70px; /* space for footer */
    }
    @media (max-width: 991.98px) {
      body { padding-left: 0; }
    }

    /* Sidebar styles (from About Us) */
    .sidebar {
      position: fixed;
      top: 0;
      left: 0;
      height: 100vh;
      width: 230px;
      background: linear-gradient(135deg, #232526 60%, #414345 100%);
      color: #fff;
      z-index: 2000;
      box-shadow: 2px 0 20px rgba(0, 0, 0, 0.08);
      padding-top: 2.2rem;
      display: flex;
      flex-direction: column;
      align-items: center;
      transition: left 0.3s ease;
    }
    @media (max-width: 991.98px) {
      .sidebar {
        left: -250px;
      }
      .sidebar.active {
        left: 0;
      }
    }
    .sidebar .sidebar-profile {
      display: flex;
      align-items: center;
      justify-content: flex-start;
      background: linear-gradient(90deg, #0d6efd, #1a1a2e);
      padding: 12px 15px;
      border-radius: 12px;
      margin: 15px auto;
      width: 90%;
      box-shadow: 0 4px 12px rgba(0,0,0,0.3);
      transition: all 0.3s ease;
    }
    .sidebar .sidebar-profile:hover {
      transform: translateY(-2px);
      box-shadow: 0 6px 18px rgba(13,110,253,0.5);
    }
    .sidebar-profile-img {
      width: 48px;
      height: 48px;
      border-radius: 50%;
      border: 2px solid #fff;
      box-shadow: 0 2px 6px rgba(0,0,0,0.4);
    }
    .sidebar-profile-info {
      flex-grow: 1;
      margin-left: 12px;
      overflow: hidden;
    }
    .sidebar-profile-name {
      font-size: 1rem;
      font-weight: 700;
      color: #fff;
      margin: 0 0 4px 0;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }
    .sidebar-profile-role {
      font-size: 0.8rem;
      color: #d0d0d0;
    }
    .sidebar-profile-logout {
      color: #ff4d4d;
      font-size: 1.2rem;
      margin-left: 10px;
      text-decoration: none;
      transition: all 0.3s ease;
    }
    .sidebar-profile-logout:hover {
      color: #fff;
    }

    .sidebar-nav {
      width: 100%;
      margin-top: 1.5rem;
      display: flex;
      flex-direction: column;
      gap: 1.1rem;
      padding-left: 8px;
      padding-right: 8px;
      flex-grow: 1;
      overflow-y: auto;
    }
    .sidebar-nav a {
      display: flex;
      align-items: center;
      gap: 17px;
      padding: 12px 24px;
      font-size: 1.18rem;
      color: #fff;
      border-radius: 8px 40px 40px 8px;
      text-decoration: none;
      background: transparent;
      transition: all 0.22s;
      letter-spacing: 0.02em;
      position: relative;
      user-select: none;
    }
    .sidebar-nav a:before {
      content: "";
      position: absolute;
      left: 0;
      top: 0;
      width: 4px;
      height: 100%;
      background: linear-gradient(120deg, #0d6efd, #6d21f2 60%, #f0f8ff);
      border-radius: 4px;
      opacity: 0;
      transition: opacity 0.2s;
    }
    .sidebar-nav a.active,
    .sidebar-nav a:hover {
      background: linear-gradient(103deg, #323470 60%, #243466 88%, #8ec5fc);
      color: #0d6efd;
      font-weight: 600;
      box-shadow: 0 2px 10px #161d367a;
    }
    .sidebar-nav a.active:before,
    .sidebar-nav a:hover:before {
      opacity: 1;
    }
    .sidebar-nav i {
      font-size: 1.6rem;
      transition: transform 0.2s;
    }
    .sidebar-nav a:hover i {
      transform: scale(1.18) rotate(-8deg);
      color: #fff;
      filter: drop-shadow(0 2px 4px #0d6efd88);
    }

    /* Sidebar toggle button */
    .sidebar-toggle {
      display: none;
      position: fixed;
      top: 18px;
      left: 18px;
      z-index: 2100;
      font-size: 2rem;
      background: #0d6efd;
      color: #fff;
      border-radius: 6px;
      padding: 6px 10px;
      box-shadow: 0 2px 9px #0d6efd55;
      border: none;
      outline: none;
      cursor: pointer;
      user-select: none;
      transition: background-color 0.3s ease;
    }
    .sidebar-toggle:hover {
      background: #0747c2;
    }
    @media (max-width: 991.98px) {
      .sidebar-toggle {
        display: block;
      }
    }

    /* Main content styling */
    .content {
      margin-left: 230px;
      padding: 20px 30px;
      max-width: 600px;
      margin-top: 70px; /* space for navbar */
      margin-right: auto;
    }
    @media (max-width: 991.98px) {
      .content {
        margin-left: 0;
        padding: 20px 15px;
      }
    }

    /* Enhanced BMI Card Styling */
    .bmi-card {
      max-width: 480px;
      margin: auto;
      background: #fff;
      border-radius: 22px;
      box-shadow: 0 10px 28px rgba(0,0,0,0.15);
      padding: 40px 36px 48px;
      position: relative;
      overflow: hidden;
      transition: transform 0.3s ease;
    }
    .bmi-card:hover {
      transform: translateY(-6px);
      box-shadow: 0 20px 48px rgba(0,0,0,0.2);
    }
    .bmi-card h3 {
      text-align: center;
      font-weight: 700;
      font-size: 2.4rem;
      color: #0d6efd;
      margin-bottom: 28px;
      display: flex;
      justify-content: center;
      align-items: center;
      gap: 12px;
    }
    .bmi-card h3 i {
      color: #dc3545;
      font-size: 2.8rem;
      animation: heartbeat 1.6s infinite;
    }
    @keyframes heartbeat {
      0%, 100% { transform: scale(1); }
      50% { transform: scale(1.2); }
    }

    /* Input group with icon */
    .input-group-text {
      background: #e9f0ff;
      border: 1px solid #c5d2f8;
      color: #0d6efd;
      font-size: 1.3rem;
    }
    .form-control:focus {
      box-shadow: 0 0 6px #0d6efd9c;
      border-color: #0d6efd;
    }
    .form-label {
      font-weight: 600;
      color: #333;
      letter-spacing: 0.02em;
    }

    /* Calculate button */
    .btn-primary {
      background: linear-gradient(90deg, #0d6efd, #6610f2);
      border: none;
      font-weight: 700;
      font-size: 1.25rem;
      padding: 14px 0;
      border-radius: 50px;
      box-shadow: 0 6px 12px -4px #6610f2a3;
      transition: background 0.3s ease, box-shadow 0.3s ease;
    }
    .btn-primary:hover {
      background: linear-gradient(90deg, #6610f2, #0d6efd);
      box-shadow: 0 8px 24px -6px #0d6efdcc;
    }

    /* Result box */
    .result-box {
      margin-top: 28px;
      padding: 25px 20px;
      border-radius: 16px;
      background: #e9f0ff;
      text-align: center;
      font-size: 1.35rem;
      font-weight: 600;
      color: #15397b;
      box-shadow: inset 0 2px 8px #a6b5db88;
      user-select: none;
      min-height: 60px;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    /* Footer styles from About Us */
    footer.footer {
      background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
      text-align: center;
      color: #fff;
      padding: 15px 10px;
      position: fixed;
      bottom: 0;
      left: 230px;
      right: 0;
      z-index: 1000;
      transition: left 0.3s ease;
    }
    @media (max-width: 991.98px) {
      footer.footer {
        left: 0;
      }
    }

    /* Animate.css support */
    .animate_animated {
      animation-duration: 1s;
      animation-fill-mode: both;
    }

    /* Social icons in footer */
    .social-icon {
      transition: transform 0.3s ease, color 0.3s ease;
    }
    .social-icon:hover {
      transform: scale(1.2) rotate(5deg);
      color: #0d6efd;
    }
  
    body {
      min-height: 100vh;
      background: linear-gradient(135deg, #f6f8fc 70%, #e0ecff 130%);
      position: relative;
      transition: background 0.6s;
      margin-bottom: 0;
    }
    .container-diet {
      max-width: 950px; margin: 40px auto; background: #fff;
      padding: 2rem; border-radius: 16px;
      box-shadow: 0 8px 30px rgba(13,110,253,0.15);
      position: relative; z-index: 1;
    }
    h1 {
      color: #2074ef;
      font-weight: 700;
      text-align: center;
      margin-bottom: 2rem;
      letter-spacing: 2px;
      text-shadow: 0 6px 18px #2074ef33;
    }
    .meal-section { margin-bottom: 2.5rem;}
    .meal-title {
      font-weight: 700;
      font-size: 1.35rem; color: #2074ef;
      border-bottom: 2px solid #2074ef;
      margin-bottom: 1rem; padding-bottom: 4px;
      text-shadow: 0 2px 8px #2074ef22;
    }
    .food-card {
      background: linear-gradient(110deg, #f8faff 80%, #e7fcff 120%);
      border-radius: 10px; padding: 1rem; margin-bottom: 1rem;
      box-shadow: 0 2px 12px rgb(0 136 255 / 0.08);
      display: flex; flex-direction: column; gap: 0.5rem;
      transition: box-shadow 0.2s;
    }
    .food-card:hover {
      box-shadow: 0 6px 26px #2074ef66;
      background: linear-gradient(90deg, #e7fcff 55%, #cfe7ff 145%);
    }
    .food-name { font-weight: 600; color: #212f3c; font-size: 1.07rem;}
    .nutrition-info {
      font-size: 0.98rem; font-weight: 500;
      display: flex; gap: 1.4rem; flex-wrap: wrap; color: #34495e;
    }
    .nutrition-info span { white-space: nowrap;}
    .protein { color: #2074ef; font-weight: 700; }
    .carbs   { color: #fa9e1b; font-weight: 700; }
    .fat     { color: #e15f41; font-weight: 700; }
    .meal-summary {
      margin-top: 0.75rem;
      font-weight: 700; font-size: 1rem; color: #2074ef;
      border-top: 1px solid #8ec5fc; background: #f0f4ff;
      padding: 0.8rem 1rem; border-radius: 6px;
      margin-bottom: 0.5rem; display: flex; gap: 1.6rem; flex-wrap: wrap;
      box-shadow: 0 0 8px #8ec5fc22;
    }
    
    /* Footer styles - matching contact.jsp */
    .footer {
      background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
      text-align: center;
      color: #fff;
      padding: 40px 15px 22px;
      margin-top: 50px;
    }
    .footer h5 {
      font-size: 1.3rem;
      font-weight: 600;
      text-transform: uppercase;
      margin-bottom: 15px;
    }
    .footer .social-icon {
      transition: transform 0.3s ease, color 0.3s ease;
      color: #fff;
      text-decoration: none;
    }
    .footer .social-icon:hover {
      transform: scale(1.2) rotate(5deg);
      color: #0d6efd;
    }
    
    @media (max-width:600px) {
      .container-diet { padding: 0.7rem; }
      .user-inputs   { flex-direction: column; gap: 1.2rem;}
      .meal-summary  { flex-direction: column; gap: 0.3rem;}
      .nutrition-info { flex-direction: column; gap: 0.7rem; }
    }
    /* form styling */
    form.mb-4.text-center {
      background: rgba(32,116,239,0.04);
      padding: 1.1rem 1rem 0.3rem;
      border-radius: 8px;
      box-shadow: 0 2px 6px #2074ef16;
    }
    form select, input[type=number] {
      border-radius: 5px;
      border: 1px solid #2074ef22;
      box-shadow: 0 0 4px #2074ef15;
      margin: 0 0.2em;
    }
  </style>
</head>
<body>
 <!-- Sidebar Toggle Button -->
  <button class="sidebar-toggle" id="sidebarToggle" aria-label="Toggle sidebar navigation">
    <i class="fas fa-bars"></i>
  </button>

  <!-- Sidebar -->
  <aside class="sidebar" id="sidebar" aria-label="Sidebar navigation">
    <!-- Sidebar Profile -->
    <div class="sidebar-profile">
      <img src="images/profile__picture.jpg" alt="Profile" class="sidebar-profile-img" />
      <div class="sidebar-profile-info">
        <h5 class="sidebar-profile-name">
          <%
            String uname = (String) session.getAttribute("username");
            if (uname != null) {
              out.print(uname);
            } else {
              out.print("Guest");
            }
          %>
        </h5>
        <span class="sidebar-profile-role">Gym Member</span>
      </div>
      <a href="logout.jsp" class="sidebar-profile-logout" title="Logout"><i class="fas fa-sign-out-alt"></i></a>
    </div>

    <!-- Sidebar Navigation -->
    <nav class="sidebar-nav mt-4 flex-grow-1">
      <a href="user_home.jsp" class="active"><i class="fas fa-home"></i> Dashboard</a>
      <a href="my_diet_plan.jsp"><i class="fas fa-apple-alt"></i> Diet Plan</a>
      <a href="my_workout.jsp"><i class="fas fa-dumbbell"></i> My Workouts</a>
      <a href="my_attendance.jsp"><i class="fas fa-calendar-check"></i> Attendance</a>
      <a href="payment.jsp"><i class="fas fa-credit-card"></i> Payment</a>
      <a href="contact.jsp"><i class="fas fa-envelope"></i> Contact</a>
    </nav>
  </aside>

  <!-- Navbar (included from file) -->
  <%-- MAKE SURE TO REMOVE contentType directive from navbar.jsp --%>
  <%@ include file="navbar.jsp" %>

<div class="container-diet">
  <h1>Your Personalized Gym Diet Plan</h1>

  <form method="get" action="dietplan" class="mb-4 text-center">
    <label for="height" class="me-2">Height (cm):</label>
    <input type="number" id="height" name="height" min="50" max="250" value="<%=request.getParameter("height") != null ? request.getParameter("height") : "170" %>" required />
    &nbsp;&nbsp;
    <label for="weight" class="me-2">Weight (kg):</label>
    <input type="number" id="weight" name="weight" min="20" max="250" value="<%=request.getParameter("weight") != null ? request.getParameter("weight") : "70" %>" required />
    &nbsp;&nbsp;
    <label for="plan" class="me-2">Diet Plan:</label>
    <select id="plan" name="plan">
      <option value="weight_loss" <%= "weight_loss".equals(request.getParameter("plan")) || request.getParameter("plan")==null ? "selected" : "" %>>Weight Loss</option>
      <option value="muscle_gain" <%= "muscle_gain".equals(request.getParameter("plan")) ? "selected" : "" %>>Muscle Gain</option>
      <option value="maintenance" <%= "maintenance".equals(request.getParameter("plan")) ? "selected" : "" %>>Maintenance</option>
    </select>
    &nbsp;&nbsp;
    <button type="submit" class="btn btn-primary">Get Plan</button>
  </form>

  <%
    String selectedPlan = (String)request.getAttribute("dietPlan");
    if(selectedPlan == null) selectedPlan = request.getParameter("plan");
    if(selectedPlan == null) selectedPlan = "weight_loss"; // default

    double dailyCal = 2000;
    double dailyProt = 112;
    try {
      dailyCal = Double.parseDouble(request.getAttribute("dailyCalories") != null ? request.getAttribute("dailyCalories").toString() : "2000");
      dailyProt = Double.parseDouble(request.getAttribute("dailyProtein") != null ? request.getAttribute("dailyProtein").toString() : "112");
    } catch(Exception e) {}
    double heightVal = 170;
    try { heightVal = Double.parseDouble(request.getParameter("height") != null ? request.getParameter("height") : "170"); } catch(Exception e) {}
    double weightVal = 70;
    try { weightVal = Double.parseDouble(request.getParameter("weight") != null ? request.getParameter("weight") : "70"); } catch(Exception e) {}

    List<FoodItem> foods = (List<FoodItem>)request.getAttribute("foods");
    if(foods == null) { foods = new ArrayList<FoodItem>(); }

    // Group foods by meal time
    Map<String, List<FoodItem>> groupedFoods = new HashMap<String, List<FoodItem>>();
    if(foods != null){
      for(FoodItem f : foods){
        if(!groupedFoods.containsKey(f.getMealTime())){
          groupedFoods.put(f.getMealTime(), new ArrayList<FoodItem>());
        }
        groupedFoods.get(f.getMealTime()).add(f);
      }
    }

    double scaleFactor = 1.0;
    double fixedTotalCalories = 0;
    if (foods != null) {
      for(FoodItem f : foods) {
        fixedTotalCalories += f.getCalories();
      }
      if(fixedTotalCalories > 0){
        scaleFactor = dailyCal / fixedTotalCalories;
      }
    }
  %>

  <div>
    <h3 class="mt-2">User Info 🧑</h3>
    <p>Height: <b><%=heightVal%></b> cm, Weight: <b><%=weightVal%></b> kg</p>
    <p>Daily Calorie Need (Est.): <b><%=Math.round(dailyCal)%></b> kcal</p>
    <p>Daily Protein Target (Est.): <b><%=Math.round(dailyProt)%></b> g</p>
  </div>

  <%
    for(Map.Entry<String, List<FoodItem>> entry : groupedFoods.entrySet()) {
      String meal = entry.getKey();
      List<FoodItem> mealFoods = entry.getValue();
      int fixedMealCalories = 0, fixedMealProtein = 0, fixedMealCarbs = 0, fixedMealFat = 0;
      for(FoodItem f : mealFoods) {
        fixedMealCalories += f.getCalories();
        fixedMealProtein += f.getProtein();
        fixedMealCarbs += f.getCarbs();
        fixedMealFat += f.getFat();
      }
  %>
  <section class="meal-section">
    <h2 class="meal-title"><%= meal %></h2>
    <%
      for(FoodItem f : mealFoods){
        int scaledCalories = (int)Math.round(f.getCalories() * scaleFactor);
        double scaledProtein = f.getProtein() * scaleFactor;
        double scaledCarbs = f.getCarbs() * scaleFactor;
        double scaledFat = f.getFat() * scaleFactor;
    %>
      <div class="food-card">
        <div class="food-name"><%= f.getName() %></div>
        <div class="nutrition-info">
          <span>Calories: <%= scaledCalories %> kcal</span>
          <span class="protein">Protein: <%= String.format("%.1f", scaledProtein) %> g</span>
          <span class="carbs">Carbs: <%= String.format("%.1f", scaledCarbs) %> g</span>
          <span class="fat">Fat: <%= String.format("%.1f", scaledFat) %> g</span>
        </div>
      </div>
    <% } %>
    <div class="meal-summary">
      Recommended Intake for <%= meal %>:
      Calories: <%= fixedMealCalories %> kcal,
      Protein: <%= fixedMealProtein %> g,
      Carbs: <%= fixedMealCarbs %> g,
      Fat: <%= fixedMealFat %> g
    </div>
  </section>
  <% } %>

</div>

<!-- Footer - matching contact.jsp style -->
<footer class="footer mt-5 bg-dark text-white py-4">
  <div class="container text-center">
    <h5 class="mb-3 animate_animated animate_fadeInUp">Connect with Us</h5>
    <div class="d-flex justify-content-center gap-4 mb-3">
      <!-- Facebook -->
      <a href="https://www.facebook.com" 
         target="_blank" 
         rel="noopener noreferrer" 
         class="text-white social-icon animate_animated animate_fadeInLeft">
        <i class="fab fa-facebook fa-2x"></i>
      </a>
      <!-- Twitter -->
      <a href="https://www.twitter.com" 
         target="_blank" 
         rel="noopener noreferrer" 
         class="text-white social-icon animate_animated animate_fadeInDown">
        <i class="fab fa-twitter fa-2x"></i>
      </a>
      <!-- Instagram -->
      <a href="https://www.instagram.com" 
         target="_blank" 
         rel="noopener noreferrer" 
         class="text-white social-icon animate_animated animate_fadeInUp">
        <i class="fab fa-instagram fa-2x"></i>
      </a>
      <!-- Google -->
      <a href="https://www.google.com" 
         target="_blank" 
         rel="noopener noreferrer" 
         class="text-white social-icon animate_animated animate_fadeInRight">
        <i class="fab fa-google fa-2x"></i>
      </a>
    </div>
    <p class="small mb-0">© 2025 GymManager. All Rights Reserved.</p>
  </div>
</footer>

<script>
  document.querySelector('form').addEventListener('submit', function () {
    document.body.style.transition = "background 1.2s";
    document.body.style.background = "linear-gradient(120deg, #e0ecff 60%, #f6f8fc 120%)";
  });
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
