export async function api(path, options = {}) {
  const response = await fetch(path, {
    credentials: "same-origin",
    ...options,
    headers: {
      "content-type": "application/json",
      ...(options.headers || {}),
    },
  });
  let data = {};
  try {
    data = await response.json();
  } catch {
    // no JSON body
  }
  if (!response.ok) {
    throw new Error(data.error || "Request failed");
  }
  return data;
}

export function filePayload(input) {
  const file = input?.files?.[0];
  if (!file) return Promise.resolve(null);
  if (file.size > 10 * 1024 * 1024) {
    return Promise.reject(
      new Error("Each upload must be 10 MB or smaller. Please choose a smaller file."),
    );
  }
  return new Promise((resolve, reject) => {
    const reader = new FileReader();
    reader.onload = () =>
      resolve({
        name: file.name,
        mimeType: file.type || "application/octet-stream",
        data: String(reader.result).split(",")[1] || "",
      });
    reader.onerror = () => reject(new Error("Could not read the selected file."));
    reader.readAsDataURL(file);
  });
}
