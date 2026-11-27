const fs = require("fs");
const path = require("path");

const html = fs.readFileSync("Sepan Cuantos — First 250 Books.html", "utf8");
const re = /src="(data:image\/jpeg;base64,[^"]+)"/g;
const imgs = [];
let match;
while ((match = re.exec(html))) imgs.push(match[1]);

const dir = path.join("public", "covers");
fs.mkdirSync(dir, { recursive: true });
const names = ["no-8.jpg", "no-6.jpg", "no-116.jpg", "no-186.jpg"];
names.forEach((name, i) => {
  const b64 = imgs[i].split(",")[1];
  const file = path.join(dir, name);
  fs.writeFileSync(file, Buffer.from(b64, "base64"));
  console.log(name, fs.statSync(file).size);
});
console.log("found", imgs.length);
