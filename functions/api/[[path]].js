
"use strict";

const APP_NAME = "LINGO QUESTly";
const APP_VERSION = "5.0.0.0.0";

function json(data, status = 200, requestId = "") {
  return new Response(JSON.stringify(data), {
    status,
    headers: {
      "Content-Type": "application/json; charset=utf-8",
      "Cache-Control": "no-store",
      "X-Content-Type-Options": "nosniff",
      "X-Frame-Options": "DENY",
      "Referrer-Policy": "no-referrer",
      "X-Request-ID": requestId
    }
  });
}

function errorResponse(code, message, status, requestId) {
  return json({
    success: false,
    error: code,
    message,
    requestId
  }, status, requestId);
}

export async function onRequest(context) {
  const { request } = context;
  const url = new URL(request.url);
  const method = request.method.toUpperCase();
  const path = url.pathname.replace(/\/+$/, "") || "/";
  const requestId = crypto.randomUUID();

  try {
    if (method === "OPTIONS") {
      return new Response(null, {
        status: 204,
        headers: {
          "Allow": "GET, POST, PUT, PATCH, DELETE, OPTIONS",
          "Cache-Control": "no-store"
        }
      });
    }

    if (path === "/api/health") {
      if (method !== "GET") {
        return errorResponse(
          "METHOD_NOT_ALLOWED",
          "این متد پشتیبانی نمی‌شود.",
          405,
          requestId
        );
      }

      return json({
        success: true,
        app: APP_NAME,
        version: APP_VERSION,
        status: "online",
        timestamp: new Date().toISOString(),
        requestId
      }, 200, requestId);
    }

    if (path === "/api/version") {
      if (method !== "GET") {
        return errorResponse(
          "METHOD_NOT_ALLOWED",
          "این متد پشتیبانی نمی‌شود.",
          405,
          requestId
        );
      }

      return json({
        success: true,
        app: APP_NAME,
        version: APP_VERSION,
        apiVersion: "1.0.0"
      }, 200, requestId);
    }

    return errorResponse(
      "ENDPOINT_NOT_FOUND",
      "مسیر درخواست پیدا نشد.",
      404,
      requestId
    );

  } catch (error) {
    return errorResponse(
      "INTERNAL_SERVER_ERROR",
      "خطای داخلی سرور رخ داد.",
      500,
      requestId
    );
  }
}
