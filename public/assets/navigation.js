// Preserve native links for new tabs, downloads and modified clicks.
document.addEventListener("click", event => {
  const link = event.target.closest("a[data-spa]");
  if (!link || event.defaultPrevented || event.button || event.metaKey ||
      event.ctrlKey || event.shiftKey || event.altKey || link.target || link.hasAttribute("download")) return;
  if (link.origin !== location.origin) return;
  event.preventDefault();
  history.pushState(null, "", link.href);
  window.dispatchEvent(new PopStateEvent("popstate"));
  window.scrollTo(0, 0);
});

// Keep the current history entry in sync without losing focus or reloading data.
window.saveListFilters = values => {
  const url = new URL(location.href);
  ["q", "filter", "late", "from", "to"].forEach((key, index) => {
    if (values[index]) url.searchParams.set(key, values[index]);
    else url.searchParams.delete(key);
  });
  history.replaceState(history.state, "", url);
};
