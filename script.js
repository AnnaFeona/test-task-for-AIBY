const SUPPORTED_LANGUAGES = ["de", "en", "es", "fr", "ja", "pt"];
const DEFAULT_LANG = "en";

const PRICE = {
  weekly: "$6.99",
  yearly: "$0.48",
  perYear: "$39.99",
};

const CONTINUE_LINK = {
  year: "https://apple.com/",
  week: "https://google.com/",
};

document.addEventListener("DOMContentLoaded", () => {
  switchLocale();
  togglePnan();
});

function getLanguage() {
  const params = new URLSearchParams(window.location.search);
  const langParam = params.get("lang");
  const clientLang = navigator.language.slice(0, 2);

  if (langParam && SUPPORTED_LANGUAGES.includes(langParam)) {
    return langParam;
  }

  return SUPPORTED_LANGUAGES.includes(clientLang) ? clientLang : DEFAULT_LANG;
}

async function loadLocale(lang) {
  try {
    const response = await fetch(`assets/locale/${lang}.json`);
    if (!response.ok) {
      throw new Error("ERROR: failed to load language");
    }
    return await response.json();
  } catch (error) {
    console.error(error);
    return null;
  }
}

async function switchLocale() {
  const lang = getLanguage();
  const translations = await loadLocale(lang);

  if (!translations) return;

  document.querySelectorAll("[data-i18n]").forEach((element) => {
    const key = element.getAttribute("data-i18n");

    if (translations[key]) {
      let text = translations[key];

      if (text.includes("{{price}}")) {
        text = text.replaceAll("{{price}}", PRICE[element.id]);
      }

      element.innerHTML = text;
      element.classList.add(lang);
    }
  });
}

function togglePnan() {
  const plans = document.querySelectorAll(".select__item");

  function toggleItem() {
    if (this.classList.contains("active")) {
      return;
    }

    plans.forEach((el) => {
      el.classList.remove("active");
    });

    this.classList.add("active");
  }

  plans.forEach((item) => {
    item.addEventListener("click", toggleItem, true);
  });
}

function handleContinue() {
  const selectedPlan = document.querySelector(".select__item.active");

  if (!selectedPlan || !selectedPlan.id) {
    return;
  }

  const key = selectedPlan.id;

  if (!CONTINUE_LINK[key]) {
    return;
  }

  window.location.href = CONTINUE_LINK[key];
}
