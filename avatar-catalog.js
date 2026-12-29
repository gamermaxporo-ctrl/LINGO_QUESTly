/* ==========================================
   LINGO QUESTly
   AVATAR CATALOG
   Version: 5.0.0.0.0
========================================== */

(function () {
  "use strict";

  const AVATAR_CATALOG = {

    version: "5.0.0.0.0",

    settings: {
      minimumPresets: 1500,
      readyMadeTier: "RANGO",
      currency: "GEMIX",
      minimumPrice: 1000,
      genderMustMatch: true,
      crossGenderDisplay: false
    },

    categories: [
      {
        id: "animation",
        title: "Animation",
        enabled: true
      },
      {
        id: "anime",
        title: "Anime",
        enabled: true
      },
      {
        id: "iranian_actors",
        title: "Iranian Actors",
        enabled: true
      },
      {
        id: "international_actors",
        title: "International Actors",
        enabled: true
      },
      {
        id: "wrestling",
        title: "Wrestling",
        enabled: true
      }
    ],

    genderGroups: {
      male: {
        id: "male",
        title: "آواتارهای پسرانه",
        enabled: true
      },

      female: {
        id: "female",
        title: "آواتارهای دخترانه",
        enabled: true
      }
    },

    rarity: {
      id: "RANGO",
      title: "RANGO",
      animatedBackground: true,
      rainbowEffect: true
    },

    avatars: [

  {
    id: "RANGO-M-0001",
    name: "Shadow Warrior",
    category: "anime",
    gender: "male",
    rarity: "RANGO",
    price: 1000,
    currency: "GEMIX",
    image: null,
    design: "original",
    status: "draft"
  },

  {
    id: "RANGO-M-0002",
    name: "Golden Guardian",
    category: "animation",
    gender: "male",
    rarity: "RANGO",
    price: 1200,
    currency: "GEMIX",
    image: null,
    design: "original",
    status: "draft"
  },

  {
    id: "RANGO-F-0001",
    name: "Crystal Princess",
    category: "animation",
    gender: "female",
    rarity: "RANGO",
    price: 1000,
    currency: "GEMIX",
    image: null,
    design: "original",
    status: "draft"
  },

  {
    id: "RANGO-F-0002",
    name: "Moonlight Queen",
    category: "anime",
    gender: "female",
    rarity: "RANGO",
    price: 1200,
    currency: "GEMIX",
    image: null,
    design: "original",
    status: "draft"
  },

  {
    id: "RANGO-M-0003",
    name: "Storm Knight",
    category: "wrestling",
    gender: "male",
    rarity: "RANGO",
    price: 1500,
    currency: "GEMIX",
    image: null,
    design: "original",
    status: "draft"
  }

],

    rules: {
      uniqueIds: true,
      requiredImage: true,
      requiredLicenseStatus: true,
      requiredGender: true,
      requiredCategory: true,
      serverValidatesPurchases: true,
      serverValidatesInventory: true,
      noAutomaticReset: true
    }

  };

  window.LINGO_AVATAR_CATALOG = AVATAR_CATALOG;

})();
