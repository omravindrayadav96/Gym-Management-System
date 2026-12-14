<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Error Occurred</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
  <div class="container mt-5">
    <div class="alert alert-danger" role="alert">
      <h4 class="alert-heading">Oops! Something went wrong.</h4>
      <p>
        <% String errorMsg = request.getParameter("error");
           if (errorMsg != null) {
             out.print(errorMsg);
           } else {
             out.print("An unexpected error occurred. Please try again later.");
           }
        %>
      </p>
      <hr>
      <a href="planform.jsp" class="btn btn-primary">Back to Plans</a>
      <a href="home.jsp" class="btn btn-secondary ms-2">Home</a>
    </div>
  </div>
</body>
</html>