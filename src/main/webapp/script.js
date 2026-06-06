// =============================================
//   REPLACE THIS WITH YOUR TMDB API KEY
// =============================================
const API_KEY = "f368ccc36be402594a0df22b1548dea2";
const BASE_URL = "https://api.themoviedb.org/3";
const IMG_URL  = "https://image.tmdb.org/t/p/w500";
const BG_URL   = "https://image.tmdb.org/t/p/original";

// =============================================
//   GLOBAL STATE
// =============================================
let currentMovie  = null;
let myList        = JSON.parse(localStorage.getItem("myList")) || [];
let heroMovies    = [];
let heroIndex     = 0;
let heroTimer     = null;

// =============================================
//   CORE FETCH HELPER — defined first
// =============================================
async function fetchData(endpoint) {
  try {
    const separator = endpoint.includes("?") ? "&" : "?";
    const url = `${BASE_URL}/${endpoint}${separator}api_key=${API_KEY}&language=en-US`;
    const res = await fetch(url);
    if (!res.ok) throw new Error("API error: " + res.status);
    return await res.json();
  } catch (err) {
    console.error("Fetch error:", err);
    return null;
  }
}

// =============================================
//   ON PAGE LOAD
// =============================================
window.addEventListener("load", () => {
  fetchHero();
  fetchRow("trending/movie/week",           "trendingRow");
  fetchRow("movie/top_rated",               "topRatedRow");
  fetchRow("discover/movie?with_genres=28", "actionRow");
  fetchRow("discover/movie?with_genres=35", "comedyRow");
  setupNavbarScroll();
});

// =============================================
//   NAVBAR SCROLL
// =============================================
function setupNavbarScroll() {
  window.addEventListener("scroll", () => {
    const nav = document.querySelector(".navbar");
    if (window.scrollY > 80) nav.classList.add("scrolled");
    else nav.classList.remove("scrolled");
  });
}

// =============================================
//   HERO BANNER
// =============================================
async function fetchHero() {
  const data = await fetchData("trending/movie/week");
  if (!data || !data.results) return;
  heroMovies = data.results.filter(m => m.backdrop_path);
  heroIndex  = 0;
  setHero(heroMovies[0]);
  heroTimer = setInterval(() => {
    heroIndex = (heroIndex + 1) % heroMovies.length;
    setHero(heroMovies[heroIndex]);
  }, 6000);
}

function setHero(movie) {
  if (!movie) return;
  const hero = document.getElementById("heroSection");
  hero.style.backgroundImage = `url(${BG_URL}${movie.backdrop_path})`;
  document.getElementById("heroTitle").textContent  = movie.title || movie.name;
  document.getElementById("heroDesc").textContent   = movie.overview || "No description available.";
  document.getElementById("heroRating").textContent = "⭐ " + (movie.vote_average ? movie.vote_average.toFixed(1) : "N/A");
  document.getElementById("heroYear").textContent   = movie.release_date ? movie.release_date.split("-")[0] : "";
  document.getElementById("heroPlayBtn").onclick    = () => openModal(movie.id);
  document.getElementById("heroInfoBtn").onclick    = () => openModal(movie.id);
}

// =============================================
//   FETCH MOVIE ROW
// =============================================
async function fetchRow(endpoint, rowId) {
  const container = document.getElementById(rowId);
  if (!container) return;
  container.innerHTML = Array(8).fill('<div class="skeleton"></div>').join("");
  const data = await fetchData(endpoint);
  if (!data || !data.results) {
    container.innerHTML = "<p style='color:#aaa'>Failed to load.</p>";
    return;
  }
  container.innerHTML = "";
  data.results.forEach(movie => {
    if (movie.poster_path) container.appendChild(createCard(movie));
  });
}

// =============================================
//   CREATE MOVIE CARD
// =============================================
function createCard(movie) {
  const card = document.createElement("div");
  card.className = "movie-card";
  card.onclick = () => openModal(movie.id);
  const year   = movie.release_date ? movie.release_date.split("-")[0] : "";
  const rating = movie.vote_average ? movie.vote_average.toFixed(1) : "N/A";
  card.innerHTML = `
    <img src="${IMG_URL}${movie.poster_path}" alt="${movie.title}" loading="lazy" />
    <div class="card-info">
      <div class="card-title">${movie.title || movie.name}</div>
      <div class="card-rating">⭐ ${rating}</div>
      <div class="card-year">${year}</div>
    </div>
  `;
  return card;
}

// =============================================
//   OPEN MODAL
// =============================================
async function openModal(movieId) {
  const overlay = document.getElementById("modalOverlay");
  overlay.classList.add("active");
  document.body.style.overflow = "hidden";
  document.getElementById("modalTitle").textContent = "Loading...";
  document.getElementById("modalDesc").textContent  = "";
  document.getElementById("modalGenres").innerHTML  = "";
  document.getElementById("modalBanner").style.backgroundImage = "";
  const movie = await fetchData(`movie/${movieId}`);
  if (!movie) return;
  currentMovie = movie;
  if (movie.backdrop_path) {
    document.getElementById("modalBanner").style.backgroundImage = `url(${BG_URL}${movie.backdrop_path})`;
  }
  document.getElementById("modalTitle").textContent   = movie.title;
  document.getElementById("modalDesc").textContent    = movie.overview || "No description available.";
  document.getElementById("modalRating").textContent  = "⭐ " + (movie.vote_average ? movie.vote_average.toFixed(1) : "N/A");
  document.getElementById("modalYear").textContent    = movie.release_date ? movie.release_date.split("-")[0] : "";
  document.getElementById("modalRuntime").textContent = movie.runtime ? `${movie.runtime} min` : "";
  const genresDiv = document.getElementById("modalGenres");
  genresDiv.innerHTML = "";
  if (movie.genres) {
    movie.genres.forEach(g => {
      const tag = document.createElement("span");
      tag.className   = "genre-tag";
      tag.textContent = g.name;
      genresDiv.appendChild(tag);
    });
  }
  updateMyListBtn();
}

// =============================================
//   CLOSE MODAL
// =============================================
function closeModal() {
  document.getElementById("modalOverlay").classList.remove("active");
  document.body.style.overflow = "";
  currentMovie = null;
}

// =============================================
//   MY LIST
// =============================================
function toggleMyList() {
  if (!currentMovie) return;
  const exists = myList.find(m => m.id === currentMovie.id);
  if (exists) {
    myList = myList.filter(m => m.id !== currentMovie.id);
  } else {
    myList.push({
      id: currentMovie.id, title: currentMovie.title,
      poster_path: currentMovie.poster_path,
      vote_average: currentMovie.vote_average,
      release_date: currentMovie.release_date,
      overview: currentMovie.overview
    });
  }
  localStorage.setItem("myList", JSON.stringify(myList));
  updateMyListBtn();
}

function updateMyListBtn() {
  const btn = document.getElementById("addToListBtn");
  if (!btn || !currentMovie) return;
  const inList    = myList.find(m => m.id === currentMovie.id);
  btn.textContent = inList ? "✓ In My List" : "+ My List";
  btn.className   = inList ? "btn-addlist added" : "btn-addlist";
}

function showMyList() {
  const section = document.getElementById("myListSection");
  const row     = document.getElementById("myListRow");
  if (myList.length === 0) {
    alert("Your list is empty! Add movies by clicking '+ My List'.");
    return;
  }
  section.style.display = "block";
  row.innerHTML = "";
  myList.forEach(movie => row.appendChild(createCard(movie)));
  section.scrollIntoView({ behavior: "smooth" });
}

// =============================================
//   SEARCH
// =============================================
async function searchMovies() {
  const query = document.getElementById("searchInput").value.trim();
  if (!query) return;
  const section   = document.getElementById("searchResultsSection");
  const container = document.getElementById("searchResultsRow");
  section.style.display = "block";
  container.innerHTML   = Array(6).fill('<div class="skeleton"></div>').join("");
  section.scrollIntoView({ behavior: "smooth" });
  const data = await fetchData(`search/movie?query=${encodeURIComponent(query)}`);
  container.innerHTML = "";
  if (!data || !data.results || data.results.length === 0) {
    container.innerHTML = "<p style='color:#aaa; padding:20px;'>No results found.</p>";
    return;
  }
  data.results.forEach(movie => {
    if (movie.poster_path) container.appendChild(createCard(movie));
  });
}

document.addEventListener("DOMContentLoaded", () => {
  const input = document.getElementById("searchInput");
  if (input) {
    input.addEventListener("keydown", e => {
      if (e.key === "Enter") searchMovies();
    });
  }
});

// =============================================
//   GENRE FILTER
// =============================================
async function filterByGenre(genreId, btn) {
  document.querySelectorAll(".genre-btn").forEach(b => b.classList.remove("active"));
  btn.classList.add("active");
  const section   = document.getElementById("searchResultsSection");
  const container = document.getElementById("searchResultsRow");
  if (!genreId) { section.style.display = "none"; return; }
  section.style.display = "block";
  container.innerHTML   = Array(8).fill('<div class="skeleton"></div>').join("");
  section.scrollIntoView({ behavior: "smooth" });
  const data = await fetchData(`discover/movie?with_genres=${genreId}&sort_by=popularity.desc`);
  container.innerHTML = "";
  if (!data || !data.results) return;
  data.results.forEach(movie => {
    if (movie.poster_path) container.appendChild(createCard(movie));
  });
}

// =============================================
//   MOOD BASED RECOMMENDATION
// =============================================
const moodMap = {
  happy:    { genres: "35,16",    label: "😊 Happy Vibes — Comedy & Animation" },
  sad:      { genres: "18,10749", label: "😢 Feeling Low — Drama & Romance" },
  scared:   { genres: "27,53",    label: "😱 Scared Mode — Horror & Thriller" },
  romantic: { genres: "10749,18", label: "🥰 Romantic Night — Love Stories" },
  stressed: { genres: "28,12",    label: "😤 Stress Buster — Action & Adventure" },
  bored:    { genres: "878,14",   label: "🤔 Bored No More — Sci-Fi & Fantasy" }
};

async function fetchMoodMovies(mood, btn) {
  document.querySelectorAll(".mood-btn").forEach(b => b.classList.remove("active"));
  btn.classList.add("active");

  const { genres, label } = moodMap[mood];

  const section   = document.getElementById("moodResultSection");
  const container = document.getElementById("moodResultRow");
  const title     = document.getElementById("moodResultTitle");

  section.style.display = "block";
  title.textContent     = label;
  container.innerHTML   = Array(8).fill('<div class="skeleton"></div>').join("");
  section.scrollIntoView({ behavior: "smooth" });

  const data = await fetchData(
    `discover/movie?with_genres=${genres}&sort_by=popularity.desc`
  );

  container.innerHTML = "";
  if (!data || !data.results) return;
  data.results.forEach(movie => {
    if (movie.poster_path) container.appendChild(createCard(movie));
  });
}