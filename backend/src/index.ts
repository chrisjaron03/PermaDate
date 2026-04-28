export interface Env {
  DB: D1Database;
  BUCKET: R2Bucket;
  MATCH_ROOM: DurableObjectNamespace;
  FEED_CACHE: DurableObjectNamespace;
}

export default {
  async fetch(request: Request, env: Env, ctx: ExecutionContext): Promise<Response> {
    const url = new URL(request.url);

    // Basic routing
    if (request.method === "POST" && url.pathname === "/auth/verify") {
      return new Response(JSON.stringify({ success: true, uid: "mock-uid" }), {
        headers: { "Content-Type": "application/json" },
      });
    }

    if (request.method === "POST" && url.pathname === "/media/signed-upload") {
      // Return a mock signed URL for MVP/testing purposes
      return new Response(JSON.stringify({ upload_url: "https://mock-upload-url.com/r2-put" }), {
        headers: { "Content-Type": "application/json" },
      });
    }

    if (request.method === "GET" && url.pathname === "/feed") {
      // Return mock feed
      return new Response(JSON.stringify({ clips: [] }), {
        headers: { "Content-Type": "application/json" },
      });
    }

    if (request.method === "POST" && url.pathname === "/match/interest") {
      return new Response(JSON.stringify({ success: true }), {
        headers: { "Content-Type": "application/json" },
      });
    }

    if (request.method === "GET" && url.pathname.startsWith("/match/") && url.pathname.endsWith("/ws")) {
      const roomId = url.pathname.split("/")[2];
      const id = env.MATCH_ROOM.idFromName(roomId);
      const stub = env.MATCH_ROOM.get(id);
      return stub.fetch(request);
    }

    return new Response("Not Found", { status: 404 });
  },
};

export class MatchRoom {
  state: DurableObjectState;

  constructor(state: DurableObjectState, env: Env) {
    this.state = state;
  }

  async fetch(request: Request) {
    const upgradeHeader = request.headers.get("Upgrade");
    if (!upgradeHeader || upgradeHeader !== "websocket") {
      return new Response("Expected Upgrade: websocket", { status: 426 });
    }

    const [client, server] = Object.values(new WebSocketPair());

    this.state.acceptWebSocket(server);

    return new Response(null, {
      status: 101,
      webSocket: client,
    });
  }

  async webSocketMessage(ws: WebSocket, message: string | ArrayBuffer) {
    // Broadcast to other websockets
    const websockets = this.state.getWebSockets();
    for (const w of websockets) {
      if (w !== ws) {
        w.send(message);
      }
    }
  }

  async webSocketClose(ws: WebSocket, code: number, reason: string, wasClean: boolean) {
    // Handle disconnect
  }
}

export class FeedCache {
  state: DurableObjectState;

  constructor(state: DurableObjectState, env: Env) {
    this.state = state;
  }

  async fetch(request: Request) {
    return new Response("Feed Cache OK");
  }
}
