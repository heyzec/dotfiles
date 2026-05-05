function matchUrl(url: string | RegExp): boolean {
  let regex: RegExp;
  if (typeof url === "string") {
    // Convert wildcard pattern to regex
    const escaped = url.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
    const pattern = escaped.replace(/\\\*/g, ".*");
    regex = new RegExp(`^${pattern}$`);
  } else if (url instanceof RegExp) {
    regex = url;
  }
  return regex.test(window.location.href);
}

export function inject(match: string | RegExp, callback: Function): void {
  if (matchUrl(match)) {
    setTimeout(() => {
      // hacky way to wait for page load
      callback();
    }, 500);
  }
}

// This pattern breaks the convention when using import "X.css"
export function injectCss(match: string | RegExp, css: string): void {
  if (matchUrl(match)) {
    console.error("injectCss", match, css);
    const style = document.createElement("style");
    style.textContent = css;
    document.head.appendChild(style);
  }
}

export function injectWithTm(match: string | RegExp, callback: Function): void {
  if (matchUrl(match)) {
    window.postMessage({
      type: "FROM_SURFINGKEYS",
      code: callback.toString(),
    });
  }
}

// setTimeout(() => {
// }, 2000)
//
// injectWithTm("https://dbportal2.shopee.io/*", () => {
//
//   function rewrite(query: string): string {
//     // return query
//     return "SELECT 1 FROM promotion_chatgpt_tab LIMIT 1;"
//   }
//
//
//
//   const originalOpen = XMLHttpRequest.prototype.open;
//   const originalSend = XMLHttpRequest.prototype.send;
//
//   XMLHttpRequest.prototype.open = function(method, url, ...rest) {
//     this._method = method;
//     this._url = url;
//     return originalOpen.apply(this, [method, url, ...rest]);
//   };
//
//
//   XMLHttpRequest.prototype.send = function(body) {
//     let newBody = body;
//     if (this._url.endsWith("validate_multi_query")) {
//       const json = JSON.parse(body as string);
//       json.sql_text = rewrite(json.sql_text);
//       newBody = JSON.stringify(json);
//     } else if (this._url.endsWith("create_multi_query_task")) {
//       const json = JSON.parse(body as string);
//       json.sql_text = rewrite(json.sql_text);
//       newBody = JSON.stringify(json);
//     }
//
//     return originalSend.call(this, newBody);
//   };
//
// })
