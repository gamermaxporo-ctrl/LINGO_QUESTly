"use strict";

/*
 * LINGO QUESTly
 * Core Configuration
 * Version: 5.0.0.0.0
 */

window.LINGO_CONFIG = Object.freeze({

  APP: {
    NAME: "LINGO QUESTly",
    VERSION: "5.0.0.0.0",
    STUDIO: "K1",
    MODE: "ONLINE",
    LANGUAGE: "fa",
    DIRECTION: "rtl"
  },

  NETWORK: {
    REQUIRED: true,
    OFFLINE_MODE: false,
    API_BASE_URL: "/api",
    REQUEST_TIMEOUT: 15000,
    RETRY_LIMIT: 3,
    HEARTBEAT_INTERVAL: 30000
  },

  AUTH: {
    METHODS: [
      "EMAIL_OTP",
      "EMAIL_PASSWORD"
    ],
    USER_ID_LENGTH: 6,
    USER_ID_CHARACTERS: "abcdefghijklmnopqrstuvwxyz0123456789"
  },

  PLAYER: {
    INITIAL_LEVEL: 1,
    INITIAL_GEMIX: 0,
    INITIAL_ARSE: 0,
    MAX_USERNAME_LENGTH: 24
  },

  CURRENCY: {
    GEMIX: {
      NAME: "GEMIX",
      SYMBOL: "DIAMOND"
    },
    ARSE: {
      NAME: "ARSE",
      SYMBOL: "LIGHTNING"
    }
  },

  LEARNING: {
    GRAMMAR: {
      NAME: "BIG",
      MIN_BRANCHES: 100
    },
    SPEAKING: {
      NAME: "Speak Out",
      MIN_BRANCHES: 100
    },
    LISTENING: {
      NAME: "Wider World",
      MIN_BRANCHES: 100
    },
    FREE_LEARNING: {
      NAME: "KSC",
      MIN_BRANCHES: 100
    }
  },

  ONLINE: {
    CHAT: true,
    LEAGUES: true,
    MULTIPLAYER: true,
    FRIEND_INVITES: true,
    LINGO_HOME: true,
    MARKETPLACE: true,
    AI_TUTOR: true
  },

  SECURITY: {
    SERVER_AUTHORITY: true,
    SERVER_VALIDATES_CURRENCY: true,
    SERVER_VALIDATES_REWARDS: true,
    SERVER_VALIDATES_TRADES: true,
    CLIENT_TRUSTED_FOR_PAYMENTS: false
  },

  STORAGE: {
    SAVE_PROGRESS_ON_SERVER: true,
    SYNC_PROFILE: true,
    SYNC_INVENTORY: true
  }

});
