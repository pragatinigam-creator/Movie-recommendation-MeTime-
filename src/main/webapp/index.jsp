<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>MeTime - Movie Recommendations</title>
  <link rel="stylesheet" href="style.css" />
</head>
<body>

  <!-- ========== NAVBAR ========== -->
  <nav class="navbar">
    <div class="nav-left">
      <div class="logo">🎬 MeTime</div>
      <ul class="nav-links">
        <li><a href="index.jsp" class="active">Home</a></li>
        <li><a href="#">Movies</a></li>
        <li><a href="#">TV Shows</a></li>
        <li><a href="#" onclick="showMyList()">My List</a></li>
      </ul>
    </div>
    <div class="nav-right">
      <div class="search-box">
        <input type="text" id="searchInput" placeholder="Search movies..." />
        <button onclick="searchMovies()">🔍</button>
      </div>
      <div class="profile-icon" onclick="window.location='login.jsp'" style="cursor:pointer;">👤</div>
    </div>
  </nav>

  <!-- ========== HERO SECTION ========== -->
  <section class="hero" id="heroSection">
    <div class="hero-overlay"></div>
    <div class="hero-content">
      <h1 id="heroTitle">Loading...</h1>
      <p id="heroDesc">Fetching movie details...</p>
      <div class="hero-buttons">
        <button class="btn-play" id="heroPlayBtn">▶ Play</button>
        <button class="btn-info" id="heroInfoBtn">ℹ More Info</button>
      </div>
      <div class="hero-meta">
        <span id="heroRating">⭐ 0.0</span>
        <span id="heroYear">2024</span>
      </div>
    </div>
  </section>

  <!-- ========== GENRE FILTER BUTTONS ========== -->
  <section class="genre-filter">
    <button class="genre-btn active" onclick="filterByGenre(null, this)">All</button>
    <button class="genre-btn" onclick="filterByGenre(28, this)">Action</button>
    <button class="genre-btn" onclick="filterByGenre(35, this)">Comedy</button>
    <button class="genre-btn" onclick="filterByGenre(27, this)">Horror</button>
    <button class="genre-btn" onclick="filterByGenre(10749, this)">Romance</button>
    <button class="genre-btn" onclick="filterByGenre(878, this)">Sci-Fi</button>
    <button class="genre-btn" onclick="filterByGenre(16, this)">Animation</button>
    <button class="genre-btn" onclick="filterByGenre(53, this)">Thriller</button>
  </section>
  <!-- ========== MOOD SECTION ========== -->
<section class="mood-section">
  <h2>🎭 What's Your Mood Today?</h2>
  <p class="mood-subtitle">Tell us how you feel — we'll find the perfect movie!</p>
  <div class="mood-buttons">
    <button class="mood-btn" onclick="fetchMoodMovies('happy', this)">
      😊<span>Happy</span>
    </button>
    <button class="mood-btn" onclick="fetchMoodMovies('sad', this)">
      😢<span>Sad</span>
    </button>
    <button class="mood-btn" onclick="fetchMoodMovies('scared', this)">
      😱<span>Scared</span>
    </button>
    <button class="mood-btn" onclick="fetchMoodMovies('romantic', this)">
      🥰<span>Romantic</span>
    </button>
    <button class="mood-btn" onclick="fetchMoodMovies('stressed', this)">
      😤<span>Stressed</span>
    </button>
    <button class="mood-btn" onclick="fetchMoodMovies('bored', this)">
      🤔<span>Bored</span>
    </button>
  </div>

  <!-- Mood Results -->
  <div id="moodResultSection" style="display:none;">
    <h3 id="moodResultTitle"></h3>
    <div class="movies-container" id="moodResultRow"></div>
  </div>
</section>

  <!-- ========== MAIN CONTENT ========== -->
  <main class="main-content">

    <section class="movie-row">
      <h2>🔥 Trending Now</h2>
      <div class="movies-container" id="trendingRow"></div>
    </section>

    <section class="movie-row">
      <h2>⭐ Top Rated</h2>
      <div class="movies-container" id="topRatedRow"></div>
    </section>

    <section class="movie-row">
      <h2>💥 Action Movies</h2>
      <div class="movies-container" id="actionRow"></div>
    </section>

    <section class="movie-row">
      <h2>😂 Comedy</h2>
      <div class="movies-container" id="comedyRow"></div>
    </section>

    <!-- My List (hidden by default) -->
    <section class="movie-row" id="myListSection" style="display:none;">
      <h2>📋 My List</h2>
      <div class="movies-container" id="myListRow"></div>
    </section>

    <!-- Search Results (hidden by default) -->
    <section class="movie-row" id="searchResultsSection" style="display:none;">
      <h2>🔎 Search Results</h2>
      <div class="movies-container" id="searchResultsRow"></div>
    </section>

  </main>

  <!-- ========== MOVIE DETAIL MODAL ========== -->
  <div class="modal-overlay" id="modalOverlay" onclick="closeModal()">
    <div class="modal" onclick="event.stopPropagation()">
      <button class="modal-close" onclick="closeModal()">✕</button>
      <div class="modal-banner" id="modalBanner"></div>
      <div class="modal-body">
        <h2 id="modalTitle"></h2>
        <div class="modal-meta">
          <span id="modalRating">⭐</span>
          <span id="modalYear"></span>
          <span id="modalRuntime"></span>
        </div>
        <p id="modalDesc"></p>
        <div class="modal-genres" id="modalGenres"></div>
        <div class="modal-actions">
          <button class="btn-play">▶ Play</button>
          <button class="btn-addlist" id="addToListBtn" onclick="toggleMyList()">+ My List</button>
        </div>
      </div>
    </div>
  </div>

  <!-- ========== FOOTER ========== -->
  <footer class="footer">
    <p>🎬 CineVerse &copy; 2024 | Powered by TMDB API</p>
    <p style="font-size:12px; color:#555;">This product uses the TMDB API but is not endorsed or certified by TMDB.</p>
  </footer>

  <script src="script.js"></script>
</body>
</html>
