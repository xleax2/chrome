chrome.action.onClicked.addListener(async (tab) => {
  const { prefix = "" } = await chrome.storage.sync.get("prefix");

  if (!prefix) {
    chrome.runtime.openOptionsPage();
    return;
  }

  const match = tab.url?.match(/^(https?:\/\/)(.*)$/i);
  if (!match) {
    return;
  }

  const [, protocol, rest] = match;
  if (rest.startsWith(prefix)) {
    return;
  }

  chrome.tabs.update(tab.id, { url: protocol + prefix + rest });
});
