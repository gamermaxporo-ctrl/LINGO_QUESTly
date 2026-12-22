"use strict";

/* =====================================
   LINGO QUEST
   Core Application - Version 1.5.0
===================================== */

const LINGO = {
  version: "1.5.0",
  appName: "LINGO QUEST",
  storageKey: "lingo_quest_data_v1"
};

/* ---------- Persistent Data ---------- */

function loadData() {
  try {
    const saved = localStorage.getItem(LINGO.storageKey);
    if (saved) return JSON.parse(saved);
  } catch (error) {
    console.error("Data loading error:", error);
  }

  return {
    profile: {
      username: "ماجراجوی جدید",
      level: 1,
      xp: 0,
      gemix: 0,
      learningDays: 0
    },
    progress: {
      grammar: 0,
      listening: 0,
      speaking: 0,
      freeLearning: 0,
      vocabulary: 0
    },
    unlockedChapters: ["grammar"],
    badges: [],
    inventory: [],
    equipped: {
      avatar: null,
      frame: null
    },
    lastLearningDate: null
  };
}

let gameData = loadData();

function saveData() {
  try {
    localStorage.setItem(
      LINGO.storageKey,
      JSON.stringify(gameData)
    );
  } catch (error) {
    console.error("Data saving error:", error);
  }
}

/* ---------- Chapter Definitions ---------- */

const chapters = [
  {
    id: "grammar",
    name: "Grammar",
    persian: "گرامر",
    description: "یادگیری اصولی دستور زبان انگلیسی",
    number: "01"
  },
  {
    id: "listening",
    name: "Listening",
    persian: "شنیداری",
    description: "تقویت مهارت شنیدن و درک انگلیسی",
    number: "02"
  },
  {
    id: "speaking",
    name: "Speaking",
    persian: "مکالمه",
    description: "تمرین مکالمه و تقویت بیان",
    number: "03"
  },
  {
    id: "freeLearning",
    name: "Free Learning",
    persian: "یادگیری آزاد",
    description: "تمرین آزاد و مسیر KSC",
    number: "04"
  },
  {
    id: "vocabulary",
    name: "Vocabulary",
    persian: "واژگان",
    description: "گسترش دایره لغات انگلیسی",
    number: "05"
  }
];

/* ---------- Navigation ---------- */

const navigation = [
  { id: "profile", label: "پروفایل" },
  { id: "chat", label: "چت آنلاین" },
  { id: "league", label: "لیگ‌بندی" },
  { id: "learning", label: "یادگیری" },
  { id: "shop", label: "فروشگاه" }
];

let currentPage = "learning";

const app = document.getElementById("app");

/* ---------- Helpers ---------- */

function escapeHTML(value) {
  return String(value).replace(/[&<>"']/g, char => ({
    "&": "&amp;",
    "<": "&lt;",
    ">": "&gt;",
    '"': "&quot;",
    "'": "&#39;"
  })[char]);
}

function isUnlocked(id) {
  return gameData.unlockedChapters.includes(id);
}

/* ---------- Header ---------- */

function renderHeader() {
  return `
    <header class="app-header">
      <div class="header-row">
        <div class="brand">
          LINGO <span>QUEST</span>
        </div>
        <button class="secondary-button"
          data-action="profile">
          حساب کاربری
        </button>
      </div>
    </header>
  `;
}

/* ---------- Bottom Navigation ---------- */

function renderNavigation() {
  return `
    <nav class="bottom-nav">
      ${navigation.map(item => `
        <button
          class="nav-item ${currentPage === item.id ? "active" : ""}"
          data-page="${item.id}">
          <span class="nav-icon">
            ${item.id === "profile" ? "P" :
              item.id === "chat" ? "C" :
              item.id === "league" ? "L" :
              item.id === "learning" ? "E" : "S"}
          </span>
          <span>${item.label}</span>
        </button>
      `).join("")}
    </nav>
  `;
}

/* ---------- Learning Page ---------- */

function renderLearning() {
  return `
    <main class="page">
      <h1 class="page-title">مسیر یادگیری</h1>

      <section class="card">
        <div class="card-title">
          به LINGO QUEST خوش آمدی
        </div>
        <p class="card-description">
          قدم‌به‌قدم مهارت زبان انگلیسی خودت را بساز.
        </p>
      </section>

      <h2 class="section-title">فصل‌های آموزشی</h2>

      ${chapters.map(chapter => {
        const unlocked = isUnlocked(chapter.id);

        return `
          <article class="chapter-card ${unlocked ? "" : "locked"}">
            <div class="chapter-art">
              ${chapter.number}
            </div>

            <div class="chapter-info">
              <div class="chapter-name">
                ${chapter.persian}
              </div>
              <div class="chapter-status">
                ${chapter.name} ·
                ${unlocked ? "آماده ورود" : "قفل"}
              </div>
              <p class="card-description">
                ${chapter.description}
              </p>
            </div>

            <button
              class="secondary-button"
              data-chapter="${chapter.id}">
              ${unlocked ? "ورود" : "قفل"}
            </button>
          </article>
        `;
      }).join("")}
    </main>
  `;
}

/* ---------- Profile Page ---------- */

function renderProfile() {
  const profile = gameData.profile;

  return `
    <main class="page">
      <h1 class="page-title">پروفایل من</h1>

      <section class="profile-card">
        <div class="profile-name">
          ${escapeHTML(profile.username)}
        </div>
        <div class="profile-level">
          سطح ${profile.level}
        </div>
      </section>

      <div class="stats-grid">
        <div class="stat-card">
          <div class="stat-value">${profile.xp}</div>
          <div class="stat-label">XP</div>
        </div>

        <div class="stat-card">
          <div class="stat-value">${profile.gemix}</div>
          <div class="stat-label">GEMIX</div>
        </div>

        <div class="stat-card">
          <div class="stat-value">${profile.learningDays}</div>
          <div class="stat-label">روزهای یادگیری</div>
        </div>

        <div class="stat-card">
          <div class="stat-value">${profile.level}</div>
          <div class="stat-label">سطح کلی</div>
        </div>
      </div>

      <h2 class="section-title">سطح فصل‌ها</h2>

      ${chapters.map(chapter => `
        <section class="card">
          <div class="card-title">${chapter.persian}</div>
          <div class="progress-track">
            <div class="progress-fill"
              style="width:${Math.min(
                100,
                gameData.progress[chapter.id] || 0
              )}%">
            </div>
          </div>
          <p class="card-description">
            ${gameData.progress[chapter.id] || 0} درصد پیشرفت
          </p>
        </section>
      `).join("")}

      <h2 class="section-title">نشان‌ها و افتخارات</h2>
      <section class="card">
        ${gameData.badges.length
          ? gameData.badges.map(badge =>
              `<div class="badge-card">${escapeHTML(badge)}</div>`
            ).join("")
          : `<p class="text-muted">هنوز نشانی دریافت نکرده‌ای.</p>`
        }
      </section>
    </main>
  `;
}

/* ---------- Other Pages ---------- */

function renderSimplePage(title, description) {
  return `
    <main class="page">
      <h1 class="page-title">${title}</h1>
      <section class="card">
        <div class="card-title">${title}</div>
        <p class="card-description">${description}</p>
      </section>
    </main>
  `;
}

function renderPage() {
  switch (currentPage) {
    case "learning":
      return renderLearning();

    case "profile":
      return renderProfile();

    case "chat":
      return renderSimplePage(
        "چت آنلاین",
        "بخش ارتباط زبان‌آموزان؛ اتصال آنلاین در فاز سرور پیاده‌سازی می‌شود."
      );

    case "league":
      return renderSimplePage(
        "لیگ‌بندی",
        "بخش رتبه‌بندی و رقابت آنلاین."
      );

    case "shop":
      return renderSimplePage(
        "فروشگاه",
        "بخش آیتم‌ها، قاب‌ها و GEMIX."
      );

    default:
      return renderLearning();
  }
}

/* ---------- Application Rendering ---------- */

function renderApp() {
  app.innerHTML =
    renderHeader() +
    renderPage() +
    renderNavigation();
}

/* ---------- Event Handling ---------- */

app.addEventListener("click", event => {
  const pageButton = event.target.closest("[data-page]");
  const profileButton = event.target.closest("[data-action]");
  const chapterButton = event.target.closest("[data-chapter]");

  if (pageButton) {
    currentPage = pageButton.dataset.page;
    renderApp();
    return;
  }

  if (profileButton) {
    currentPage = "profile";
    renderApp();
    return;
  }

  if (chapterButton) {
    const chapterId = chapterButton.dataset.chapter;

    if (!isUnlocked(chapterId)) {
      alert("هنوز به سطح لازم نرسیده‌ای.");
      return;
    }

    if (chapterId === "grammar") {
      alert("فصل گرامر انتخاب شد. مسیر آموزشی در مرحله بعد ساخته می‌شود.");
    }
  }
});

/* ---------- Start ---------- */

saveData();
renderApp();

console.log(
  `${LINGO.appName} ${LINGO.version} initialized.`
);
