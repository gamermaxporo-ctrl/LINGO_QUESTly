"use strict";

/*
 * LINGO QUESTly
 * Online API Client
 * Version: 5.0.0.0.0
 */

(function (global) {
  const config = global.LINGO_CONFIG;

  if (!config) {
    throw new Error("LINGO_CONFIG must be loaded before api.js");
  }

  class LingoAPIError extends Error {
    constructor(message, status = 0, data = null) {
      super(message);
      this.name = "LingoAPIError";
      this.status = status;
      this.data = data;
    }
  }

  class LingoAPI {
    constructor() {
      this.baseURL = config.NETWORK.API_BASE_URL;
      this.timeout = config.NETWORK.REQUEST_TIMEOUT;
      this.token = null;
    }

    setToken(token) {
      this.token = token || null;
    }

    clearToken() {
      this.token = null;
    }

    async request(path, options = {}) {
      if (!this.baseURL) {
        throw new LingoAPIError(
          "آدرس سرور هنوز تنظیم نشده است."
        );
      }

      const controller = new AbortController();
      const timeoutId = setTimeout(
        () => controller.abort(),
        this.timeout
      );

      const headers = {
        "Accept": "application/json",
        ...(options.headers || {})
      };

      if (options.body !== undefined) {
        headers["Content-Type"] = "application/json";
      }

      if (this.token) {
        headers["Authorization"] = `Bearer ${this.token}`;
      }

      try {
        const response = await fetch(
          `${this.baseURL.replace(/\/+$/, "")}/${path.replace(/^\/+/, "")}`,
          {
            method: options.method || "GET",
            headers,
            body: options.body === undefined
              ? undefined
              : JSON.stringify(options.body),
            credentials: "omit",
            cache: "no-store",
            signal: controller.signal
          }
        );

        const contentType =
          response.headers.get("content-type") || "";

        const data = contentType.includes("application/json")
          ? await response.json()
          : await response.text();

        if (!response.ok) {
          throw new LingoAPIError(
            data?.message || "درخواست ناموفق بود.",
            response.status,
            data
          );
        }

        return data;

      } catch (error) {
        if (error.name === "AbortError") {
          throw new LingoAPIError("زمان درخواست به پایان رسید.");
        }

        if (error instanceof LingoAPIError) {
          throw error;
        }

        throw new LingoAPIError(
          "ارتباط با سرور برقرار نشد."
        );

      } finally {
        clearTimeout(timeoutId);
      }
    }

    get(path) {
      return this.request(path);
    }

    post(path, data) {
      return this.request(path, {
        method: "POST",
        body: data
      });
    }

    put(path, data) {
      return this.request(path, {
        method: "PUT",
        body: data
      });
    }

    delete(path) {
      return this.request(path, {
        method: "DELETE"
      });
    }

    health() {
      return this.get("/health");
    }
  }

  global.LingoAPIError = LingoAPIError;
  global.LINGO_API = new LingoAPI();

})(window);
