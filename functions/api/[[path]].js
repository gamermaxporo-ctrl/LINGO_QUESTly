"use strict";

/*
 * LINGO QUESTly
 * Cloudflare Pages API Gateway
 * Version: 5.0.0.0.0
 */

const APP_NAME = "LINGO QUESTly";

function json(data, status = 200) {
  return new Response(JSON.stringify(data), {
    status,
    headers: {
      "Content-Type": "application/json; charset=utf-8",
      "Cache-Control": "no-store",
      "X-Content-Type-Options": "nosniff"
    }
  });
}

export async function onRequest(context) {
  const { request } = context;
  const url = new URL(request.url);
  const method = request.method;

  if (method === "OPTIONS") {
    return new Response(null, {
      status: 204,
      headers: {
        "Allow": "GET, POST, PUT, DELETE, OPTIONS"
      }
    });
  }

  if (method === "GET" && url.pathname === "/api/health") {
    return json({
      success: true,
      app: APP_NAME,
      status: "online",
      version: "5.0.0.0.0",
      timestamp: new Date().toISOString()
    });
  }

  return json({
    success: false,
    error: "ENDPOINT_NOT_FOUND",
    message: "مسیر درخواست پیدا نشد."
  }, 404);
}
