// Fireslime Colorscheme Test - JavaScript
// Open this file in Vim with fireslime loaded to preview JS syntax highlighting.
//
// Highlight groups tested:
//   Comment, Keyword, Function, String, Number, Boolean, Constant,
//   jsBuiltins, jsFunction, jsGlobalObjects, jsAssignmentExps

// TODO: Does this TODO stand out? (should be inverse bold)
// FIXME: What about FIXME?

"use strict";

// ── jsBuiltins (builtin #910c08) ← Hard to read? ────────────
parseInt("42", 10);
parseFloat("3.14");
isNaN(undefined);
isFinite(100);
encodeURIComponent("hello world");
decodeURIComponent("%20");

// ── jsGlobalObjects (type #c93938) ──────────────────────────
const arr = new Array(10);
const obj = new Object();
const now = new Date();
const pattern = new RegExp("test", "gi");
const promise = new Promise((resolve, reject) => {});
const map = new Map();
const set = new Set([1, 2, 3]);
JSON.parse('{"key": "value"}');
Math.floor(Math.random() * 100);

// ── jsFunction keyword (keyword #ed6840 bold) ───────────────
function calculateContrast(fg, bg) {
  // ── jsAssignmentExps (var #fcdb00) ──
  const fgLum = relativeLuminance(fg);
  const bgLum = relativeLuminance(bg);

  // ── Conditional (keyword #ed6840) ──
  if (fgLum > bgLum) {
    return (fgLum + 0.05) / (bgLum + 0.05);
  } else {
    return (bgLum + 0.05) / (fgLum + 0.05);
  }
}

// ── Arrow functions & String literals (str #bc9210) ──────────
const greet = (name) => `Hello, ${name}!`;
const message = "Fireslime colorscheme test";
const singleQuoted = 'single quoted string';

// ── Numbers (const #c54600) ──────────────────────────────────
const maxRetries = 3;
const pi = 3.14159;
const hex = 0xff;
const binary = 0b1010;
const big = 1_000_000;
const scientific = 1.5e10;

// ── Boolean (const #c54600) ──────────────────────────────────
const isEnabled = true;
const isDisabled = false;
const nothing = null;
const missing = undefined;

// ── Class (keyword + type) ───────────────────────────────────
class ColorChecker {
  constructor(name) {
    this.name = name;
    this.results = [];
  }

  check(fg, bg) {
    const ratio = calculateContrast(fg, bg);
    this.results.push({ fg, bg, ratio });
    return ratio;
  }

  get summary() {
    return this.results.map(
      (r) => `${r.fg} on ${r.bg}: ${r.ratio.toFixed(2)}`
    );
  }

  static fromPalette(palette) {
    return new ColorChecker(palette.name);
  }
}

// ── Switch/Case ──────────────────────────────────────────────
function severity(ratio) {
  switch (true) {
    case ratio >= 7.0:
      return "AAA";
    case ratio >= 4.5:
      return "AA";
    case ratio >= 3.0:
      return "AA Large";
    default:
      return "FAIL";
  }
}

// ── Error handling ───────────────────────────────────────────
try {
  const result = calculateContrast("#910c08", "#350e01");
  console.log(`Contrast ratio: ${result}`);
} catch (error) {
  console.error(`Error: ${error.message}`);
} finally {
  console.log("Done.");
}

// ── Async/Await ──────────────────────────────────────────────
async function fetchColors(url) {
  const response = await fetch(url);
  if (!response.ok) {
    throw new Error(`HTTP ${response.status}`);
  }
  return response.json();
}

// ── Array methods with builtins ──────────────────────────────
const problematic = [
  { name: "builtin", fg: "#910c08", ratio: 1.2 },
  { name: "func", fg: "#c40000", ratio: 2.1 },
  { name: "comment", fg: "#595859", ratio: 3.4 },
].filter((g) => g.ratio < 4.5)
  .map((g) => g.name)
  .forEach((name) => console.log(`Low contrast: ${name}`));

export { ColorChecker, calculateContrast, severity };
