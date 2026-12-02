const releaseStatus = document.querySelector("#release-status");
const downloadLink = document.querySelector("#download-link");
const downloadLabel = document.querySelector("#download-label");
const repository = "marvel-254/aic-church";
const releaseListUrl = `https://github.com/${repository}/releases`;

async function showLatestRelease() {
  try {
    const response = await fetch(
      `https://api.github.com/repos/${repository}/releases/latest`,
      { headers: { Accept: "application/vnd.github+json" } },
    );

    if (response.status === 404) {
      releaseStatus.textContent = "The first Android release is on its way.";
      downloadLabel.textContent = "View release updates";
      downloadLink.href = releaseListUrl;
      return;
    }

    if (!response.ok) {
      throw new Error(`Release lookup failed: ${response.status}`);
    }

    const release = await response.json();
    const apk = release.assets.find((asset) =>
      asset.name.toLowerCase().endsWith(".apk"),
    );

    if (!apk) {
      releaseStatus.textContent = "The latest release does not include an APK yet.";
      downloadLabel.textContent = "View release notes";
      downloadLink.href = release.html_url;
      return;
    }

    const sizeMb = (apk.size / 1024 / 1024).toFixed(1);
    releaseStatus.textContent = `${release.tag_name} · ${sizeMb} MB`;
    downloadLabel.textContent = "Download Android APK";
    downloadLink.href = apk.browser_download_url;
  } catch {
    releaseStatus.textContent = "Release details are unavailable right now.";
    downloadLabel.textContent = "View all releases";
    downloadLink.href = releaseListUrl;
  }
}

showLatestRelease();
