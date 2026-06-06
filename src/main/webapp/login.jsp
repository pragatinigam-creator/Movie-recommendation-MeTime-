<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Me Time - Login</title>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }

    body {
      font-family: Arial, sans-serif;
      background: #141414;
      color: #fff;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }

    .navbar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 20px 50px;
      background: rgba(0,0,0,0.6);
      position: absolute;
      width: 100%;
      z-index: 10;
    }
    .logo {
      font-size: 28px;
      font-weight: bold;
      color: #e50914;
      letter-spacing: 2px;
      cursor: pointer;
    }

    .bg-wrapper {
      position: fixed;
      inset: 0;
      background: url('https://image.tmdb.org/t/p/original/xOMo8BRK7PfcJv9JCnx7s5hj0PX.jpg') center/cover no-repeat;
      z-index: 0;
    }
    .bg-overlay {
      position: fixed;
      inset: 0;
      background: rgba(0,0,0,0.65);
      z-index: 1;
    }

    .form-container {
      position: relative;
      z-index: 2;
      display: flex;
      justify-content: center;
      align-items: center;
      flex: 1;
      padding: 100px 20px 60px;
    }

    .form-box {
      background: rgba(0,0,0,0.82);
      border-radius: 6px;
      padding: 50px 60px;
      width: 100%;
      max-width: 450px;
    }

    .form-box h1 {
      font-size: 28px;
      font-weight: bold;
      margin-bottom: 28px;
      color: #fff;
    }

    .tabs {
      display: flex;
      margin-bottom: 28px;
      border-bottom: 1px solid #444;
    }
    .tab-btn {
      background: transparent;
      border: none;
      color: #aaa;
      font-size: 16px;
      padding: 10px 20px 12px;
      cursor: pointer;
      transition: color 0.2s;
      position: relative;
    }
    .tab-btn.active {
      color: #fff;
      font-weight: bold;
    }
    .tab-btn.active::after {
      content: '';
      position: absolute;
      bottom: -1px;
      left: 0; right: 0;
      height: 3px;
      background: #e50914;
      border-radius: 2px 2px 0 0;
    }

    .input-group {
      margin-bottom: 18px;
      position: relative;
    }
    .input-group label {
      display: block;
      font-size: 13px;
      color: #aaa;
      margin-bottom: 6px;
    }
    .input-group input {
      width: 100%;
      background: #333;
      border: 1px solid #444;
      border-radius: 4px;
      color: #fff;
      font-size: 15px;
      padding: 14px 16px;
      outline: none;
      transition: border-color 0.2s;
    }
    .input-group input:focus { border-color: #fff; }
    .input-group input::placeholder { color: #777; }

    .eye-btn {
      position: absolute;
      right: 14px;
      bottom: 14px;
      background: none;
      border: none;
      color: #aaa;
      cursor: pointer;
      font-size: 18px;
    }

    .msg {
      font-size: 13px;
      padding: 10px 14px;
      border-radius: 4px;
      margin-bottom: 16px;
    }
    .msg.error   { background: #3d0000; color: #ff6b6b; border: 1px solid #ff4444; }
    .msg.success { background: #003d00; color: #6bff6b; border: 1px solid #44ff44; }

    .btn-submit {
      width: 100%;
      background: #e50914;
      color: #fff;
      border: none;
      border-radius: 4px;
      font-size: 16px;
      font-weight: bold;
      padding: 16px;
      cursor: pointer;
      margin-top: 10px;
      transition: background 0.2s, transform 0.1s;
    }
    .btn-submit:hover  { background: #c40812; }
    .btn-submit:active { transform: scale(0.98); }

    .btn-guest {
      width: 100%;
      background: #333;
      color: #fff;
      border: none;
      border-radius: 4px;
      font-size: 16px;
      font-weight: bold;
      padding: 16px;
      cursor: pointer;
      margin-top: 12px;
      transition: background 0.2s;
    }
    .btn-guest:hover { background: #444; }

    .divider {
      display: flex;
      align-items: center;
      gap: 12px;
      margin: 20px 0;
      color: #555;
      font-size: 13px;
    }
    .divider::before,
    .divider::after {
      content: '';
      flex: 1;
      height: 1px;
      background: #444;
    }

    .remember {
      display: flex;
      align-items: center;
      gap: 8px;
      font-size: 13px;
      color: #aaa;
    }
    .remember input[type="checkbox"] {
      accent-color: #e50914;
      width: 15px;
      height: 15px;
      cursor: pointer;
    }

    .forgot a {
      color: #aaa;
      font-size: 13px;
      text-decoration: none;
    }
    .forgot a:hover { color: #fff; }

    .form-footer {
      margin-top: 30px;
      font-size: 13px;
      color: #737373;
      text-align: center;
      line-height: 1.8;
    }

    footer {
      position: relative;
      z-index: 2;
      text-align: center;
      padding: 20px;
      color: #555;
      font-size: 12px;
    }
  </style>
</head>
<body>

  <div class="bg-wrapper"></div>
  <div class="bg-overlay"></div>

  <!-- Navbar -->
  <nav class="navbar">
    <div class="logo" onclick="window.location='index.jsp'">🎬 Me Time</div>
  </nav>

  <!-- Form -->
  <div class="form-container">
    <div class="form-box">
      <h1 id="formHeading">Sign In</h1>

      <!-- Tabs -->
      <div class="tabs">
        <button class="tab-btn active" id="loginTab"  onclick="switchTab('login')">Login</button>
        <button class="tab-btn"        id="signupTab" onclick="switchTab('signup')">Sign Up</button>
      </div>

      <!-- Error Message from Servlet -->
      <%
        String error = request.getParameter("error");
        if (error != null) {
          String errMsg = "";
          switch (error) {
            case "invalid":   errMsg = "Invalid email or password."; break;
            case "empty":     errMsg = "Please fill in all fields."; break;
            case "mismatch":  errMsg = "Passwords do not match."; break;
            case "shortpass": errMsg = "Password must be at least 6 characters."; break;
            case "exists":    errMsg = "Email already registered. Please login."; break;
            case "failed":    errMsg = "Registration failed. Please try again."; break;
            default:          errMsg = "Something went wrong. Try again.";
          }
      %>
        <div class="msg error"><%= errMsg %></div>
      <% } %>

      <!-- ===== LOGIN FORM ===== -->
      <div id="loginForm">
        <form action="LoginServlet" method="post">
          <div class="input-group">
            <label>Email</label>
            <input type="email" name="email" placeholder="Enter your email" required/>
          </div>
          <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" id="loginPassword" placeholder="Enter your password" required/>
            <button type="button" class="eye-btn" onclick="togglePass('loginPassword', this)">👁</button>
          </div>
          <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:18px;">
            <label class="remember">
              <input type="checkbox"/> Remember me
            </label>
            <div class="forgot"><a href="#">Forgot password?</a></div>
          </div>
          <button type="submit" class="btn-submit">Sign In</button>
        </form>
        <div class="divider">or</div>
        <button class="btn-guest" onclick="window.location='index.jsp'">Continue as Guest</button>
      </div>

      <!-- ===== SIGNUP FORM ===== -->
      <div id="signupForm" style="display:none;">
        <form action="RegisterServlet" method="post">
          <div class="input-group">
            <label>Full Name</label>
            <input type="text" name="fullName" placeholder="Enter your full name" required/>
          </div>
          <div class="input-group">
            <label>Email</label>
            <input type="email" name="email" placeholder="Enter your email" required/>
          </div>
          <div class="input-group">
            <label>Password</label>
            <input type="password" name="password" id="signupPassword" placeholder="Min 6 characters" required/>
            <button type="button" class="eye-btn" onclick="togglePass('signupPassword', this)">👁</button>
          </div>
          <div class="input-group">
            <label>Confirm Password</label>
            <input type="password" name="confirm" placeholder="Re-enter your password" required/>
          </div>
          <button type="submit" class="btn-submit">Create Account</button>
        </form>
      </div>

      <div class="form-footer">
        This page is protected to ensure you're not a bot.
      </div>
    </div>
  </div>

  <footer>🎬 Me Time &copy; 2024</footer>

  <script>
    function switchTab(tab) {
      const isLogin = tab === 'login';
      document.getElementById('loginTab').classList.toggle('active', isLogin);
      document.getElementById('signupTab').classList.toggle('active', !isLogin);
      document.getElementById('loginForm').style.display  = isLogin ? 'block' : 'none';
      document.getElementById('signupForm').style.display = isLogin ? 'none'  : 'block';
      document.getElementById('formHeading').textContent  = isLogin ? 'Sign In' : 'Sign Up';
    }

    function togglePass(inputId, btn) {
      const input = document.getElementById(inputId);
      if (input.type === 'password') { input.type = 'text';     btn.textContent = '🙈'; }
      else                           { input.type = 'password'; btn.textContent = '👁'; }
    }

    // Auto switch to signup tab if error came from signup
    <% if ("exists".equals(error) || "mismatch".equals(error) || "shortpass".equals(error) || "failed".equals(error)) { %>
      window.onload = () => switchTab('signup');
    <% } %>
  </script>
</body>
</html>
