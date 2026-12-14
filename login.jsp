<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Login | GymManager</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />

  <!-- Bootstrap & Font Awesome & Animate.css & AOS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/aos@2.3.4/dist/aos.css" />

  <style>
    * { box-sizing: border-box; }
    body, html {
      margin: 0; padding: 0;
      font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
      height: 100%;
      width: 100%;
      background: url('https://images.unsplash.com/photo-1517838277536-f5f99be501cd?auto=format&fit=crop&w=1500&q=80') no-repeat center center/cover;
      color: #222;
    }
    /* Login page container */
    .login-page {
      position: relative;
      display: flex;
      justify-content: center;
      align-items: center;
      min-height: 100vh;
      padding: 100px 20px 60px; /* space for navbar if needed */
      box-sizing: border-box;
    }

    .overlay {
      position: absolute;
      inset: 0;
      background: rgba(255, 255, 255, 0.12);
      z-index: 1;
      pointer-events: none;
      backdrop-filter: blur(6px);
      -webkit-backdrop-filter: blur(6px);
    }

    /* Login card */
    .login-card {
      position: relative;
      z-index: 2;
      width: 100%;
      max-width: 420px;
      background: rgba(255, 255, 255, 0.48);
      backdrop-filter: blur(18px);
      -webkit-backdrop-filter: blur(18px);
      box-shadow: 0 12px 48px rgba(0,0,0,0.19);
      border-radius: 22px;
      padding: 50px 36px;
      color: #24324a;
      transition: box-shadow 0.3s ease, transform 0.25s ease;
      animation: fadeInUp 0.85s ease forwards;
    }
    .login-card:hover, .login-card:focus-within {
      box-shadow: 0 24px 60px rgba(0,0,0,0.28);
      transform: translateY(-4px);
    }

    .login-title {
      font-weight: 900;
      font-size: 2.4rem;
      margin-bottom: 42px;
      text-align: center;
      background: linear-gradient(90deg, #0d6efd, #6610f2);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      user-select: none;
      letter-spacing: 1.4px;
    }

    /* Form fields */
    .form-floating label {
      color: #34495e;
      font-weight: 600;
      user-select: none;
      transition: color 0.35s ease;
    }
    .form-floating input,
    .form-floating select {
      background-color: rgba(255,255,255,0.88);
      color: #222;
      border: 1.8px solid #ced4da;
      font-size: 1.1rem;
      letter-spacing: 0.02em;
      border-radius: 12px;
      padding: 1rem 1.25rem;
      transition: all 0.3s ease;
    }
    .form-floating input::placeholder,
    .form-floating select::placeholder {
      color: #7f8c9f;
    }
    .form-floating input:focus,
    .form-floating select:focus {
      border-color: #6610f2;
      box-shadow: 0 0 8px 2px rgba(102, 16, 242, 0.35);
      outline: none;
      background-color: white;
      color: #111;
    }

    /* Button */
    .login-btn {
      margin-top: 26px;
      padding: 16px 0;
      font-size: 1.2rem;
      font-weight: 700;
      border-radius: 15px;
      border: none;
      cursor: pointer;
      width: 100%;
      background: linear-gradient(135deg, #6610f2, #0d6efd);
      color: #fff;
      box-shadow: 0 8px 26px rgba(102, 16, 242, 0.55);
      transition: background 0.4s ease, transform 0.3s ease;
      user-select: none;
    }
    .login-btn:hover, .login-btn:focus {
      background: linear-gradient(135deg, #0d6efd, #6610f2);
      transform: scale(1.05);
      box-shadow: 0 14px 40px rgba(102, 16, 242, 0.7);
      outline: none;
      color: #fff;
    }

    /* Server-side error message */
    form > .mt-3.text-danger {
      font-weight: 600;
      font-size: 0.9rem;
      user-select: none;
    }

    /* Login footer */
    .login-footer {
      margin-top: 30px;
      font-size: 15px;
      color: #4a5568;
      text-align: center;
    }
    .login-footer a {
      color: #6610f2;
      font-weight: 600;
      text-decoration: none;
      transition: color 0.3s ease, transform 0.3s ease;
      cursor: pointer;
    }
    .login-footer a:hover, .login-footer a:focus {
      color: #0d6efd;
      text-decoration: underline;
      transform: scale(1.07);
      outline: none;
    }

    /* Footer - Standardized styling */
    footer.footer {
      padding: 40px 15px 22px;
      background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
      color: white;
      text-align: center;
      font-weight: 600;
      letter-spacing: 2px;
      user-select: none;
    }
    footer.footer h5 {
      font-size: 1.25rem;
      margin-bottom: 22px;
      text-transform: uppercase;
      font-weight: 700;
    }
    footer.footer p {
      margin: 0;
      opacity: 0.75;
      font-weight: 400;
      font-size: 0.9rem;
    }
    footer.footer .footer-social {
      margin-bottom: 20px;
      display: flex;
      justify-content: center;
      gap: 16px;
    }
    footer.footer .footer-social a {
      color: #888eb2;
      transition: color 0.3s ease, transform 0.3s ease;
      display: inline-block;
      font-size: 26px;
    }
    footer.footer .footer-social a:hover, footer.footer .footer-social a:focus {
      color: #6610f2;
      transform: scale(1.3);
      outline: none;
    }

    /* Animations */
    @keyframes fadeInUp {
      from { opacity: 0; transform: translateY(40px); }
      to { opacity:1; transform: translateY(0); }
    }

    /* Responsive */
    @media (max-width: 600px) {
      .login-card {
        padding: 36px 24px;
      }
      footer.footer {
        font-weight: 500;
      }
      footer.footer h5 {
        font-size: 1.1rem;
        margin-bottom: 18px;
      }
      footer.footer .footer-social {
        gap: 14px;
      }
      footer.footer .footer-social a {
        font-size: 22px;
      }
    }
  </style>
</head>
<body>

  <!-- Login Page -->
  <div class="login-page" tabindex="-1" aria-label="Login page">
    <div class="overlay"></div>

    <div class="login-card" data-aos="zoom-in" aria-label="Login form" tabindex="0">
      <h1 class="login-title" data-aos="fade-down">Login to GymManager</h1>

      <form id="loginForm" action="loginservlet" method="post" novalidate data-aos="fade-up" data-aos-delay="100" aria-describedby="loginFormDesc">
        <p id="loginFormDesc" class="visually-hidden">Enter your email and password to log in.</p>

        <div class="form-floating mb-3">
          <input
            type="email"
            class="form-control"
            id="loginEmail"
            placeholder="Email address"
            name="email"
            required
            autocomplete="email"
            aria-describedby="emailHelp"
            aria-invalid="false"
          />
          <label for="loginEmail"><i class="fas fa-envelope"></i> Email address</label>
          <div class="invalid-feedback">Please enter a valid email address.</div>
        </div>

        <div class="form-floating mb-4">
          <input
            type="password"
            class="form-control"
            id="loginPassword"
            placeholder="Password"
            name="password"
            autocomplete="current-password"
            required
            minlength="6"
            aria-describedby="passwordHelp"
            aria-invalid="false"
          />
          <label for="loginPassword"><i class="fas fa-lock"></i> Password</label>
          <div class="invalid-feedback">Password must be at least 6 characters.</div>
        </div>

        <button type="submit" class="btn login-btn" aria-label="Login">
          <i class="fas fa-sign-in-alt"></i> Login
        </button>

        <!-- Display server-side error parameter if present -->
        <div class="mt-3 text-danger" aria-live="polite">
          ${param.error}
        </div>
      </form>

      <div class="login-footer" data-aos="fade-up" data-aos-delay="200">
        Don't have an account? <a href="signin.jsp" tabindex="0">Sign Up Now</a>
      </div>
    </div>
  </div>

  <!-- Footer -->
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


  <!-- JS Libraries and Custom Scripts -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" ></script>
  <script src="https://cdn.jsdelivr.net/npm/aos@2.3.4/dist/aos.js"></script>
  <script>
    AOS.init({
      duration: 1000,
      once: true,
    });

    // Client-side validation for form fields
    (function() {
      const form = document.getElementById('loginForm');
      if (!form) return;

      const emailInput = form.querySelector('input[name="email"]');
      const pwdInput = form.querySelector('input[name="password"]');

      form.addEventListener('submit', function(event) {
        // Reset invalid states
        emailInput.setAttribute('aria-invalid', 'false');
        pwdInput.setAttribute('aria-invalid', 'false');

        let valid = true;

        if (!emailInput.checkValidity()) {
          valid = false;
          emailInput.classList.add('is-invalid');
          emailInput.setAttribute('aria-invalid', 'true');
        } else {
          emailInput.classList.remove('is-invalid');
        }

        if (!pwdInput.checkValidity() || pwdInput.value.length < 6) {
          valid = false;
          pwdInput.classList.add('is-invalid');
          pwdInput.setAttribute('aria-invalid', 'true');
        } else {
          pwdInput.classList.remove('is-invalid');
        }

        if (!valid) {
          event.preventDefault();
          event.stopPropagation();
        }
      });

      [emailInput, pwdInput].forEach(input => {
        input.addEventListener('input', () => {
          if (input.validity.valid) {
            input.classList.remove('is-invalid');
            input.setAttribumte('aria-invalid', 'false');
          }
        });
      });
    })();
  </script>
</body>
</html>