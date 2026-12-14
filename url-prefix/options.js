const input = document.getElementById("prefix");
const status = document.getElementById("status");

chrome.storage.sync.get("prefix").then(({ prefix = "" }) => {
  input.value = prefix;
});

document.getElementById("save").addEventListener("click", async () => {
  await chrome.storage.sync.set({ prefix: input.value.trim() });
  status.textContent = "Gespeichert.";
  setTimeout(() => (status.textContent = ""), 1500);
});
