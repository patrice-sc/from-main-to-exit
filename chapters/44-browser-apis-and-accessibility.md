# Browser APIs, Baseline, and Accessible Interfaces

JavaScript is a programming language. A web browser also provides **Web APIs**: interfaces that JavaScript can use to work with the page, the network, storage, and other browser capabilities. The [MDN Web APIs index](https://developer.mozilla.org/en-US/docs/Web/API) is a broad reference catalog; it is more useful to choose an API to solve a problem than to try to learn the entire catalog.

## Explore APIs with a Question

An API is a set of operations and data that a program can use. Browser APIs connect JavaScript to capabilities supplied by the browser. For example, the DOM represents page content, Fetch makes network requests, and IndexedDB stores structured data in the browser.

Two more specialized examples are:

- The [Navigation API](https://developer.mozilla.org/en-US/docs/Web/API/Navigation_API) can initiate, intercept, and manage page navigation and history entries. It is designed to help applications, especially single-page applications, keep browser navigation behavior consistent. MDN currently marks it **Baseline 2026 Newly available**.
- The [WebGPU API](https://developer.mozilla.org/en-US/docs/Web/API/WebGPU_API) gives web applications access to the system GPU for graphics and general-purpose computation. MDN currently marks it **Limited availability** and notes that it requires a secure context, such as a page served over HTTPS. Check browser and device support before depending on it.

These are examples to investigate, not requirements for every website. Begin with the problem you want to solve, then check what the API does, what permissions or security conditions it needs, and how the application should behave when the feature is unavailable.

## Use Baseline to Check Browser Support

[Web Platform Baseline](https://web.dev/baseline/) summarizes whether web features work across a core set of browsers. A feature becomes **Newly available** when it is supported across that set. After 30 months, it can become **Widely available**, indicating broader readiness for use. Baseline is a useful compatibility signal, not a guarantee for every older browser, device, or project support policy.

The [Baseline 2026 page](https://web.dev/baseline/2026) lists features that became Baseline during 2026; it is not the full catalog of browser features. For a particular API, check its current MDN compatibility information and compare that with the browsers and devices the application needs to support.

## Use ARIA Patterns for Accessible Interaction

The [WAI-ARIA Authoring Practices Guide (APG)](https://www.w3.org/WAI/ARIA/apg/patterns/) describes interaction patterns for widgets such as tabs, dialogs, menus, and comboboxes. Its guidance and examples cover accessible roles, states, and keyboard behavior.

Prefer a native HTML element when it provides the behavior you need: a real button already supports keyboard activation and has a meaning browsers and assistive technologies understand. ARIA adds accessibility semantics, but it does not implement a widget's behavior. If an application creates a custom control, it must also implement the required interaction, state changes, and keyboard support. Use APG examples to understand the full pattern rather than copying only its ARIA attributes.

Test an interface with a keyboard and assistive technologies as well as by sight. A control that looks correct can still be confusing or unusable if its name, state, focus, or keyboard behavior is missing.

## A Practical Check Before Using a Browser Feature

1. Read the API documentation to understand what it does and what security context or permissions it needs.
2. Check its Baseline status and the detailed browser compatibility information.
3. Decide what users should experience when the feature is not available.
4. For interactive controls, use native HTML where possible; otherwise follow the relevant APG pattern and test keyboard and assistive-technology behavior.

## Browser Testing with Playwright

[Playwright](https://playwright.dev/) is an open-source browser testing and automation framework. It can exercise the same web application in Chromium, Firefox, and WebKit, and its locators can find controls by accessible role or label. This makes it useful for repeating user-facing flows and catching regressions across browsers.

Automated browser tests complement, but do not replace, keyboard testing and checks with assistive technologies. A passing test cannot prove that every user's experience is accessible.

## Further Reading

- [MDN Web APIs](https://developer.mozilla.org/en-US/docs/Web/API)
- [Navigation API](https://developer.mozilla.org/en-US/docs/Web/API/Navigation_API)
- [WebGPU API](https://developer.mozilla.org/en-US/docs/Web/API/WebGPU_API)
- [Web Platform Baseline](https://web.dev/baseline/)
- [Baseline 2026](https://web.dev/baseline/2026)
- [WAI-ARIA Authoring Practices Guide Patterns](https://www.w3.org/WAI/ARIA/apg/patterns/)
- [WAI-ARIA APG: ARIA Basics](https://www.w3.org/WAI/ARIA/apg/about/aria-basics/)
- [Playwright testing documentation](https://playwright.dev/docs/intro)
