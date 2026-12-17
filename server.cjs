// Local launcher for the static Indus Wings website. Uses Node.js built-ins only.
const http = require("node:http");
const fs = require("node:fs");
const path = require("node:path");
const { createHash } = require("node:crypto");
const { spawn } = require("node:child_process");

const project = createHash("sha256").update(__dirname).digest("hex");
const types = {
  ".html": "text/html; charset=utf-8",
  ".css": "text/css; charset=utf-8",
  ".js": "text/javascript; charset=utf-8",
  ".jpg": "image/jpeg"
};

// Serve the five pages and the site's own assets.
function serve(request, response) {
  const route = request.url.split("?")[0];
  const file = route === "/" ? "/index.html" : route;
  const page = /^\/(index|booking|tickets|about|contact)\.html$/.test(file);
  const asset = /^\/(css|js|images)\/[\w.-]+\.(css|js|jpg)$/.test(file);
  if (route === "/favicon.ico") return response.writeHead(204).end();
  if (!page && !asset) return response.writeHead(404).end();

  fs.readFile(path.join(__dirname, file), (error, data) => {
    if (error) return response.writeHead(404).end();
    response.writeHead(200, {
      "Content-Type": types[path.extname(file)],
      "Cache-Control": "no-cache",
      "X-Indus-Wings": project
    });
    response.end(data);
  });
}

// Ask Windows to open the site in the default browser.
function openSite(port) {
  const url = "http://localhost:" + port + "/";
  console.log("Indus Wings   " + url);
  const browser = spawn("explorer.exe", [url], { detached: true, stdio: "ignore" });
  browser.on("error", () => console.log("Open the address above in your browser."));
  browser.unref();
}

// Reuse a running copy only when it serves this project folder.
function alreadyRunning(port) {
  return new Promise(resolve => {
    const check = http.request({ host: "127.0.0.1", port, method: "HEAD", path: "/" }, response => {
      response.resume();
      resolve(response.headers["x-indus-wings"] === project);
    });
    check.setTimeout(1200, () => check.destroy());
    check.on("error", () => resolve(false));
    check.end();
  });
}

// Keep the server on loopback and try another port if a different app is using it.
function launch(port) {
  if (port > 8090) throw new Error("No free localhost port between 8080 and 8090.");
  const server = http.createServer(serve);
  server.once("error", async error => {
    if (error.code === "EADDRINUSE" && await alreadyRunning(port)) return openSite(port);
    if (error.code === "EADDRINUSE" || error.code === "EACCES") return launch(port + 1);
    console.error(error.message);
    process.exitCode = 1;
  });
  server.listen(port, "127.0.0.1", () => {
    console.log("Keep this window open while using the site. Close it to stop the server.");
    openSite(port);
  });
}

launch(8080);
