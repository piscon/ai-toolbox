const search = document.querySelector("#pain-search");
if (search) {
  const rows = [...document.querySelectorAll("table tbody tr")];
  const status = document.querySelector("#search-status");
  search.addEventListener("input", () => {
    const terms = search.value.trim().toLowerCase().split(/\s+/);
    let visible = 0;
    for (const row of rows) {
      const text = row.textContent.toLowerCase();
      row.hidden = !terms.every(term => text.includes(term));
      if (!row.hidden) visible++;
    }
    status.textContent = visible ? `找到 ${visible} 个工具` : "没有匹配的工具";
  });
}

for (const block of document.querySelectorAll("pre")) {
  const code = block.querySelector("code");
  if (!code || !navigator.clipboard?.writeText) continue;
  const button = document.createElement("button");
  button.type = "button";
  button.className = "copy";
  button.textContent = "复制";
  button.addEventListener("click", async () => {
    try {
      await navigator.clipboard.writeText(code.textContent.trimEnd());
      button.textContent = "已复制";
    } catch {
      button.textContent = "请手动复制";
    }
    setTimeout(() => { button.textContent = "复制"; }, 1800);
  });
  const wrapper = document.createElement("div");
  wrapper.className = "code-block";
  block.before(wrapper);
  wrapper.append(block, button);
}

