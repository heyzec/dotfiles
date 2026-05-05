// ###############################################################################
// ## Sidebar mappings
// ###############################################################################
const mappings = {
  "chatgpt.com": function () {
    let selector;
    let shouldOpen;
    const hasSlideover = document.querySelector("#stage-slideover-sidebar");
    if (hasSlideover) {
      const width = parseFloat(window.getComputedStyle(hasSlideover).width);
      shouldOpen = width < 100;
    } else {
      const hasPopover = !!document.querySelector("#stage-popover-sidebar");
      shouldOpen = !hasPopover;
    }
    if (shouldOpen) {
      selector = 'button[aria-label="Open sidebar"]';
    } else {
      selector = 'button[aria-label="Close sidebar"]';
    }
    document.querySelector(selector).click();
  },
  "mail.google.com": 'div[aria-label="Main menu"]',
};

export function mapSidebar(mappings) {
  Object.keys(mappings).forEach((key) => {
    let value = mappings[key];
    const domainRegex = new RegExp(key.replace(/[.]/g, "\\$&"));

    if (!Array.isArray(value)) {
      value = [value];
    }

    for (const [i, val] of value.entries()) {
      let callback;
      if (typeof val === "function") {
        callback = value;
      } else if (typeof val === "string") {
        callback = () => document.querySelector(val).click();
      }

      if (i === 0) {
        api.mapkey("\\", "Sidebar", callback, { domain: domainRegex });
      } else if (i === 1) {
        api.mapkey("|", "Sidebar 2", callback, { domain: domainRegex });
      }
    }
  });
}

mapSidebar(mappings);

// api.mapkey(
//   "|",
//   "Sidebar",
//   function () {
//     document
//       .querySelector('span:is([aria-label="left"], [aria-label="right"])')
//       .click();
//   },
//   { domain: /space\.shopee\.io/ },
// );

// api.mapkey(
//   "\\",
//   "Sidebar",
//   function () {
//     const event = new KeyboardEvent("keydown", {
//       key: "[",
//       code: "BracketLeft",
//       keyCode: 219,
//       which: 219,
//       bubbles: true,
//       cancelable: true,
//     });
//
//     document.dispatchEvent(event);
//     api.unmap("[");
//     api.Normal.feedkeys("[");
//     return;
//
//     const url = new URL(window.location.href);
//     if (url.searchParams.has("filter")) {
//       try {
//         const elem = document
//           // .querySelector("span:is(.toggle-filter-panel, .ui-undock)")
//           .querySelector(".toggle-filter-panel");
//         // .querySelector(".ui-undock")
//         // .click();
//         // api.Normal.feedkeys("[");
//       } catch (err) {
//         api.Front.showPopup(err.toString());
//       }
//     } else {
//       document.querySelector("button.aui-sidebar-toggle").click();
//     }
//   },
//   // { domain: jira },
// );
//
//
// api.imapkey("<Meta-s>", "Sidebar", function () {
//   api.Front.showPopup("Hi");
// });
