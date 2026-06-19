const API_BASE = window.location.port === "8080"
  ? window.location.origin
  : "http://localhost:8080";

const state = {
  category: "all",
  keyword: "",
  news: [],
  videos: [],
  favorites: [],
  currentView: "home"
};

const els = {
  apiBaseLabel: document.querySelector("#apiBaseLabel"),
  pageTitle: document.querySelector("#pageTitle"),
  backBtn: document.querySelector("#backBtn"),
  refreshBtn: document.querySelector("#refreshBtn"),
  searchInput: document.querySelector("#searchInput"),
  searchBtn: document.querySelector("#searchBtn"),
  categoryTabs: document.querySelector("#categoryTabs"),
  heroNews: document.querySelector("#heroNews"),
  newsList: document.querySelector("#newsList"),
  videoList: document.querySelector("#videoList"),
  favoriteList: document.querySelector("#favoriteList"),
  detailContent: document.querySelector("#detailContent"),
  todayCount: document.querySelector("#todayCount"),
  videoCount: document.querySelector("#videoCount"),
  favoriteCount: document.querySelector("#favoriteCount"),
  toast: document.querySelector("#toast")
};

els.apiBaseLabel.textContent = API_BASE;

function formatTime(value) {
  if (!value) return "Unknown time";
  const date = new Date(value);
  if (Number.isNaN(date.getTime())) return String(value).replace("T", " ");
  const pad = n => String(n).padStart(2, "0");
  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())} ${pad(date.getHours())}:${pad(date.getMinutes())}`;
}

function formatCount(value) {
  const num = Number(value || 0);
  if (num >= 10000) return `${(num / 10000).toFixed(1)}w`;
  return String(num);
}

function formatDuration(seconds) {
  const total = Number(seconds || 0);
  const minutes = Math.floor(total / 60);
  const rest = String(total % 60).padStart(2, "0");
  return `${minutes}:${rest}`;
}

async function request(path, options = {}) {
  const response = await fetch(`${API_BASE}${path}`, {
    headers: { "Content-Type": "application/json" },
    ...options
  });
  if (!response.ok) {
    const error = await response.json().catch(() => ({ message: "Request failed" }));
    throw new Error(error.message || "Request failed");
  }
  return response.json();
}

function showToast(message) {
  els.toast.textContent = message;
  els.toast.classList.add("show");
  window.clearTimeout(showToast.timer);
  showToast.timer = window.setTimeout(() => els.toast.classList.remove("show"), 1800);
}

function setView(name) {
  state.currentView = name;
  document.querySelectorAll(".view").forEach(view => view.classList.remove("active"));
  document.querySelectorAll(".bottom-nav button").forEach(btn => {
    btn.classList.toggle("active", btn.dataset.target === name);
  });

  if (name === "home") {
    document.querySelector("#homeView").classList.add("active");
    els.pageTitle.textContent = "Mobile News";
  } else if (name === "video") {
    document.querySelector("#videoView").classList.add("active");
    els.pageTitle.textContent = "Videos";
    loadVideos();
  } else if (name === "favorite") {
    document.querySelector("#favoriteView").classList.add("active");
    els.pageTitle.textContent = "Favorites";
    loadFavorites();
  } else if (name === "detail") {
    document.querySelector("#detailView").classList.add("active");
    els.pageTitle.textContent = "News Detail";
  } else {
    document.querySelector("#homeView").classList.add("active");
    els.pageTitle.textContent = "Profile";
    showToast("Profile page is reserved for course demo.");
  }
}

async function loadCategories() {
  const categories = await request("/api/categories");
  const all = { id: 0, name: "All", code: "all", sortOrder: 0 };
  const items = [all, ...categories];
  els.categoryTabs.innerHTML = items.map(item => `
    <button class="${item.code === state.category ? "active" : ""}" data-code="${item.code}">${item.name}</button>
  `).join("");
}

async function loadNews() {
  els.newsList.innerHTML = `<div class="loading-state">Loading news...</div>`;
  const params = new URLSearchParams({
    category: state.category,
    keyword: state.keyword,
    limit: "30"
  });
  state.news = await request(`/api/news?${params.toString()}`);
  renderHome();
}

function renderHome() {
  els.todayCount.textContent = state.news.length;
  const hero = state.news[0];
  if (!hero) {
    els.heroNews.innerHTML = `<div class="empty-state">No news data</div>`;
    els.newsList.innerHTML = `<div class="empty-state">No related news found</div>`;
    return;
  }

  els.heroNews.innerHTML = `
    <img src="${hero.thumbnailUrl}" alt="${hero.title}">
    <div class="hero-copy">
      <span>${hero.categoryName}</span>
      <h3>${hero.title}</h3>
      <p>${hero.sourceName || "News Source"} · Reads ${formatCount(hero.readCount)} · ${formatTime(hero.lastUpdateTime)}</p>
    </div>
  `;
  els.heroNews.onclick = () => openDetail(hero.id);

  els.newsList.innerHTML = state.news.map(item => `
    <article class="news-card" data-id="${item.id}">
      <img src="${item.thumbnailUrl}" alt="${item.title}">
      <div>
        <h3>${item.title}</h3>
        <p>${item.summary || ""}</p>
        <div class="meta-line">
          <span>${item.sourceName || "News Source"}</span>
          <span>Reads ${formatCount(item.readCount)}</span>
          <span>${formatTime(item.lastUpdateTime)}</span>
        </div>
      </div>
    </article>
  `).join("");
}

async function openDetail(id) {
  setView("detail");
  els.detailContent.innerHTML = `<div class="loading-state">Loading detail...</div>`;
  const detail = await request(`/api/news/${id}`);
  els.detailContent.innerHTML = `
    <h1>${detail.title}</h1>
    <p>${detail.author || "Unknown Author"} · ${detail.sourceName || "News Source"} · ${formatTime(detail.lastUpdateTime)}</p>
    <img class="cover" src="${detail.thumbnailUrl}" alt="${detail.title}">
    <div class="detail-actions">
      <button id="favoriteBtn">${detail.favorite ? "Remove Favorite" : "Add Favorite"}</button>
      <button class="secondary" id="backHomeBtn">Back</button>
    </div>
    <section class="detail-body">${detail.content || `<p>${detail.summary || ""}</p>`}</section>
  `;
  document.querySelector("#favoriteBtn").onclick = () => toggleFavorite(detail.id);
  document.querySelector("#backHomeBtn").onclick = () => setView("home");
}

async function loadVideos() {
  els.videoList.innerHTML = `<div class="loading-state">Loading videos...</div>`;
  state.videos = await request("/api/videos");
  els.videoCount.textContent = state.videos.length;
  if (state.videos.length === 0) {
    els.videoList.innerHTML = `<div class="empty-state">No videos</div>`;
    return;
  }
  els.videoList.innerHTML = state.videos.map(item => `
    <article class="video-card">
      <div class="video-thumb">
        <img src="${item.coverUrl}" alt="${item.title}">
        <button class="play-btn" data-url="${item.videoUrl}">▶</button>
      </div>
      <h3>${item.title}</h3>
      <p>${item.sourceName || "Video Source"} · ${formatDuration(item.durationSeconds)} · Plays ${formatCount(item.playCount)} · ${formatTime(item.publishTime)}</p>
    </article>
  `).join("");
}

async function loadFavorites() {
  els.favoriteList.innerHTML = `<div class="loading-state">Loading favorites...</div>`;
  state.favorites = await request("/api/favorites");
  els.favoriteCount.textContent = state.favorites.length;
  if (state.favorites.length === 0) {
    els.favoriteList.innerHTML = `<div class="empty-state">No favorite news yet</div>`;
    return;
  }
  els.favoriteList.innerHTML = state.favorites.map(item => `
    <article class="favorite-card" data-id="${item.articleId}">
      <img src="${item.thumbnailUrl}" alt="${item.title}">
      <div>
        <h3>${item.title}</h3>
        <p>Favorite time: ${formatTime(item.favoriteTime)}</p>
        <div class="meta-line">
          <span>Updated ${formatTime(item.lastUpdateTime)}</span>
        </div>
      </div>
    </article>
  `).join("");
}

async function toggleFavorite(articleId) {
  const result = await request(`/api/favorites/${articleId}/toggle`, { method: "POST" });
  showToast(result.message || "Done");
  await loadFavorites();
  await openDetail(articleId);
}

function bindEvents() {
  els.categoryTabs.addEventListener("click", async event => {
    const button = event.target.closest("button[data-code]");
    if (!button) return;
    state.category = button.dataset.code;
    state.keyword = "";
    els.searchInput.value = "";
    await loadCategories();
    await loadNews();
    setView("home");
  });

  els.newsList.addEventListener("click", event => {
    const card = event.target.closest(".news-card");
    if (card) openDetail(card.dataset.id);
  });

  els.favoriteList.addEventListener("click", event => {
    const card = event.target.closest(".favorite-card");
    if (card) openDetail(card.dataset.id);
  });

  els.videoList.addEventListener("click", event => {
    const play = event.target.closest(".play-btn");
    if (play) window.open(play.dataset.url, "_blank");
  });

  document.querySelector(".bottom-nav").addEventListener("click", event => {
    const button = event.target.closest("button[data-target]");
    if (!button) return;
    setView(button.dataset.target);
  });

  els.searchBtn.addEventListener("click", async () => {
    state.keyword = els.searchInput.value.trim();
    await loadNews();
    setView("home");
  });

  els.searchInput.addEventListener("keydown", event => {
    if (event.key === "Enter") els.searchBtn.click();
  });

  els.refreshBtn.addEventListener("click", bootstrap);
  els.backBtn.addEventListener("click", () => setView("home"));
}

async function bootstrap() {
  try {
    await loadCategories();
    await Promise.all([loadNews(), loadVideos(), loadFavorites()]);
    setView("home");
  } catch (error) {
    els.newsList.innerHTML = `<div class="empty-state">Cannot connect backend: ${error.message}<br>Please start the Java Spring Boot project first.</div>`;
    showToast("Please start backend service first");
  }
}

bindEvents();
bootstrap();
