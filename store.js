
/* =====================================================
   LINGO QUESTly — STORE SYSTEM
   Version: 5.0.0.0.0
   ===================================================== */

window.LINGO_STORE = {

  version: "5.0.0.0.0",

  currency: {
    primary: "GEMIX",
    secondary: "ARSE",
    gemixIcon: "diamond",
    arseIcon: "lightning"
  },

  // Rarity rules for regular store items
  rarities: {
    COMMON: {
      title: "Common",
      color: "#9E9E9E",
      animated: false,
      priority: 1
    },

    RARE: {
      title: "Rare",
      color: "#20C878",
      animated: false,
      priority: 2
    },

    EPIC: {
      title: "Epic",
      color: "#963CDB",
      animated: false,
      priority: 3
    },

    LEGENDARY: {
      title: "Legendary",
      color: "#FFB52E",
      animated: true,
      priority: 4,
      effect: "gold-orange-glow"
    },

    MYTHIC: {
      title: "Mythic",
      color: "#F02B36",
      animated: true,
      priority: 5,
      effect: "red-energy"
    }
  },

  // Ready-made avatars have their own exclusive tier
  avatarTier: {
    id: "RANGO",
    title: "RANGO",
    color: "rainbow",
    animated: true,
    background: "animated-rainbow",
    priority: 6,
    exclusive: true
  },

  // Ready-made avatar categories
  avatarCategories: [
    {
      id: "animation",
      title: "Animation",
      enabled: true,
      genders: ["male", "female"],
      examples: {
        male: ["Shrek"],
        female: ["Fiona"]
      }
    },
    {
      id: "anime",
      title: "Anime",
      enabled: true,
      genders: ["male", "female"]
    },
    {
      id: "iranian_actors",
      title: "Iranian Actors",
      enabled: true,
      genders: ["male", "female"]
    },
    {
      id: "international_actors",
      title: "International Actors",
      enabled: true,
      genders: ["male", "female"]
    },
    {
      id: "wrestling",
      title: "Wrestling",
      enabled: true,
      genders: ["male", "female"]
    }
  ],

   avatarRules: {
  minimumPresets: 1500,
  readyMadeTier: "RANGO",
  maleCategory: "male",
  femaleCategory: "female",
  genderMustMatch: true,
  avatarGenderRequired: true,
  filterByPlayerGender: true,
  crossGenderDisplay: false,
  countSeparatelyFromCustomizationItems: true
},

  // Customization item categories
  customizationCategories: [
    "hair",
    "face",
    "eyes",
    "eyebrows",
    "clothing",
    "shoes",
    "accessories",
    "hats",
    "glasses",
    "wings",
    "effects",
    "animations",
    "frames",
    "backgrounds",
    "pets",
    "dances"
  ],

  // Telegram sticker collections
  stickers: {
     
telegram: {

  title: "Telegram Stickers",

  enabled: true,

  collectionMode: "complete-packs",

  packs: [

    {
      id: "classic_memes",
      title: "Classic Memes",
      enabled: true,
      completeness: "full-pack"
    },

    {
      id: "meme_pack",
      title: "Meme_pack",
      enabled: true,
      completeness: "full-pack"
    },

    {
      id: "real_memes",
      title: "Real Memes",
      enabled: true,
      completeness: "full-pack"
    },

    {
      id: "memeblog_gif",
      title: "Memeblog GIF",
      enabled: true,
      completeness: "full-pack",
      animated: true
    }

  ],

  categories: [
    "memes",
    "cats",
    "animals",
    "funny",
    "reactions",
    "animated",
    "popular"
  ],

  raritySystem: "standard"

},


    userReferenceCollection: {
      title: "Selected Meme Stickers",
      enabled: true,
      references: [
        "black-real-cat-laughing",
        "white-real-cat-laughing",
        "white-cat-reaction",
        "stickers-wiki-collection-1",
        "stickers-wiki-collection-2",
        "stickers-wiki-collection-3",
        "user-provided-cat-photo"
      ]
    }
  },

  // Instagram-style viral quick messages
  quickMessages: {
    title: "Viral Messages",
    enabled: true,
    sourceStyle: "internet-memes",
    rarity: "MYTHIC",
    color: "#F02B36",
    animated: true
  },

  // Store safety and economy rules
  rules: {
    xpCurrencyRemoved: true,
    gemixPurchasesEnabled: true,
    arsePurchasedWithGemixOnly: true,
    serverMustValidatePurchases: true,
    serverMustValidateInventory: true,
    preventDuplicateTransactions: true,
    neverResetPlayerInventoryAutomatically: true,
    avatarPresetMinimum: 1500
  },

  // Asset storage configuration
  assets: {
    provider: "cloudflare-r2",
    storeImagesSeparately: true,
    supportAnimatedWebP: true,
    supportGIF: true,
    support3DModels: true,
    lazyLoading: true
  }

};

console.info("LINGO QUESTly Store System loaded.");
