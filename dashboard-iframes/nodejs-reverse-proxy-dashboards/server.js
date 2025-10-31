import express from "express";
import { createProxyMiddleware } from "http-proxy-middleware";

const app = express();

// Proxy route for Kibana dashboards
app.use(
  "/kibana-nucleus-dashboards",
  createProxyMiddleware({
    target: "http://kibana:5601", // internal docker service name
    changeOrigin: true,
    pathRewrite: {
      "^/kibana-nucleus-dashboards": "", // remove prefix when forwarding
    },
    on: {
      proxyReq: (proxyReq, req, res) => {
        // Inject Kibana API key
        proxyReq.setHeader(
          "Authorization",
          "ApiKey RVhrQVBKb0JQWlE5NjNWUFdVeDk6bnJ1YXVOMG5SSWF6UUNFYjNsOFMxdw=="
        );
      },
    },
    logLevel: "info", // "debug" for more logs
  })
);

// Health check route (optional)
app.get("/", (req, res) => {
  res.send("Kibana Proxy is running ✅");
});

const PORT = process.env.PORT || 8080;
app.listen(PORT, () =>
  console.log(`Proxy running on http://localhost:${PORT}`)
);
