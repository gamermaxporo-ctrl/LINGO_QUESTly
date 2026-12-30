"use strict";

(function (global) {
  const config = global.LINGO_CONFIG;

  if (!config) {
    throw new Error("LINGO_CONFIG_NOT_FOUND");
  }

  const BASE_URL = (
    config.NETWORK.API_BASE_URL || "/api"
  ).replace(/\/+$/, "");

  const TIMEOUT = config.NETWORK.REQUEST_TIMEOUT || 15000;

  let authToken = null;

  async function request(path, options = {}) {
    const controller = new AbortController();
    const timeout = setTimeout(() => controller.abort(), TIMEOUT);

    const headers = new Headers(options.headers || {});
    headers.set("Accept", "application/json");

    if (options.body !== undefined) {
      headers.set("Content-Type", "application/json");
    }

    if (authToken) {
      headers.set("Authorization", "Bearer " + authToken);
    }

    try {
      const response = await fetch(
        BASE_URL + path,
        {
          method: options.method || "GET",
          headers,
          body: options.body === undefined
            ? undefined
            : JSON.stringify(options.body),
          credentials: "same-origin",
          cache: "no-store",
          signal: controller.signal
        }
      );

      const data = await response.json().catch(() => ({}));

      if (!response.ok) {
        const error = new Error(
          data.message || "خطا در ارتباط با سرور"
        );
        error.status = response.status;
        error.code = data.error || "API_ERROR";
        throw error;
      }

      return data;

    } finally {
      clearTimeout(timeout);
    }
  }

  const API = {
    get(path) {
      return request(path);
    },

    post(path, body) {
      return request(path, {
        method: "POST",
        body
      });
    },

    put(path, body) {
      return request(path, {
        method: "PUT",
        body
      });
    },

    delete(path) {
      return request(path, {
        method: "DELETE"
      });
    },

    health() {
      return request("/health");
    },

    version() {
      return request("/version");
    },

    setToken(token) {
      authToken = token || null;
    },

    clearToken() {
      authToken = null;
    }
  };

  global.LINGO_API = Object.freeze(API);

})(window);
