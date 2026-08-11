/** Nav helpers — flat lists, search, prev/next */
export function flattenNav(nav) {
  return nav.flatMap((group) =>
    group.items.map((item) => ({ ...item, group: group.title }))
  );
}

export function getAdjacentPages(nav, slug) {
  const flat = flattenNav(nav);
  const idx = flat.findIndex((i) => i.slug === slug);
  if (idx === -1) return { prev: null, next: null };
  return { prev: flat[idx - 1] ?? null, next: flat[idx + 1] ?? null };
}

export function buildSearchIndex(nav, pages) {
  const items = [];
  for (const item of flattenNav(nav)) {
    items.push({
      type: "page",
      slug: item.slug,
      title: item.title,
      description: item.description,
      group: item.group,
      route: item.route,
    });
  }
  for (const [slug, page] of Object.entries(pages)) {
    for (const section of page.sections ?? []) {
      if (section.type === "h2" && section.id) {
        items.push({
          type: "heading",
          slug,
          title: section.text,
          anchor: section.id,
          group: page.title,
          description: page.description,
        });
      }
    }
  }
  return items;
}

export function countPages(nav) {
  return flattenNav(nav).length;
}
