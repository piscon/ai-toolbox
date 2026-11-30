const search = document.querySelector("#pain-search");
if (search) {
  const categories = [...document.querySelectorAll("main h3")].flatMap(heading => {
    const table = heading.nextElementSibling;
    if (table?.tagName !== "TABLE") return [];
    heading.id = heading.textContent.split(" · ", 1)[0];
    return [{ heading, table, rows: [...table.querySelectorAll("tbody tr")] }];
  });
  const status = document.querySelector("#search-status");
  search.addEventListener("input", () => {
    const query = search.value.trim().toLowerCase();
    const terms = query.split(/\s+/);
    let totalMatches = 0;

    for (const category of categories) {
      let count = 0;
      for (const row of category.rows) {
        const text = row.textContent.toLowerCase();
        const matches = row.querySelector("a") && terms.every(term => text.includes(term));
        row.hidden = Boolean(query && !matches);
        if (matches) count++;
      }
      category.heading.hidden = category.table.hidden = Boolean(query && !count);
      totalMatches += count;
    }

    status.textContent = !query ? "" : totalMatches ? `找到 ${totalMatches} 个工具` : "没有匹配的工具";
  });
}
