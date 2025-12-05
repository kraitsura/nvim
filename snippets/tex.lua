-- ╭─────────────────────────────────────────────────────────╮
-- │ Comprehensive LaTeX Snippets for LuaSnip                │
-- │ Based on https://www.dmsussman.org/resources/luasnippets│
-- ╰─────────────────────────────────────────────────────────╯

local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local d = ls.dynamic_node
local c = ls.choice_node
local fmt = require("luasnip.extras.fmt").fmt
local fmta = require("luasnip.extras.fmt").fmta
local rep = require("luasnip.extras").rep
local line_begin = require("luasnip.extras.expand_conditions").line_begin

-- ━━━━━━━━━━━━━━━━━━━━ Helper Functions ━━━━━━━━━━━━━━━━━━━━

-- Check if cursor is in a math zone (requires vimtex)
local function math()
  return vim.fn["vimtex#syntax#in_mathzone"]() == 1
end

-- Check if cursor is in a text zone (not math)
local function text()
  return not math()
end

-- Check if cursor is in a specific environment
local function env(name)
  local is_inside = vim.fn["vimtex#env#is_inside"](name)
  return (is_inside[1] > 0 and is_inside[2] > 0)
end

-- ━━━━━━━━━━━━━━━━━━━━ Greek Letters (Autosnippets) ━━━━━━━━━━━━━━━━━━━━
-- Semicolon-prefixed for fast insertion

local greek_letters = {
  -- Lowercase
  { ";a", "\\alpha" },
  { ";b", "\\beta" },
  { ";g", "\\gamma" },
  { ";d", "\\delta" },
  { ";e", "\\epsilon" },
  { ";ve", "\\varepsilon" },
  { ";z", "\\zeta" },
  { ";h", "\\eta" },
  { ";q", "\\theta" },
  { ";vq", "\\vartheta" },
  { ";i", "\\iota" },
  { ";k", "\\kappa" },
  { ";l", "\\lambda" },
  { ";m", "\\mu" },
  { ";n", "\\nu" },
  { ";x", "\\xi" },
  { ";p", "\\pi" },
  { ";r", "\\rho" },
  { ";s", "\\sigma" },
  { ";t", "\\tau" },
  { ";u", "\\upsilon" },
  { ";f", "\\phi" },
  { ";vf", "\\varphi" },
  { ";c", "\\chi" },
  { ";y", "\\psi" },
  { ";w", "\\omega" },
  -- Uppercase
  { ";G", "\\Gamma" },
  { ";D", "\\Delta" },
  { ";Q", "\\Theta" },
  { ";L", "\\Lambda" },
  { ";X", "\\Xi" },
  { ";P", "\\Pi" },
  { ";S", "\\Sigma" },
  { ";U", "\\Upsilon" },
  { ";F", "\\Phi" },
  { ";Y", "\\Psi" },
  { ";W", "\\Omega" },
}

local greek_snippets = {}
for _, pair in ipairs(greek_letters) do
  table.insert(
    greek_snippets,
    s({
      trig = pair[1],
      snippetType = "autosnippet",
      wordTrig = false,
      desc = pair[2],
    }, { t(pair[2]) })
  )
end

-- ━━━━━━━━━━━━━━━━━━━━ Math Operators (Autosnippets in math mode) ━━━━━━━━━━━━━━━━━━━━

local math_snippets = {
  -- Fractions
  s({
    trig = "//",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Fraction",
    condition = math,
  }, fmta("\\frac{<>}{<>}", { i(1), i(2) })),

  -- Square root
  s({
    trig = "sq",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Square root",
    condition = math,
  }, fmta("\\sqrt{<>}", { i(1) })),

  -- Subscript
  s({
    trig = "__",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Subscript",
    condition = math,
  }, fmta("_{<>}", { i(1) })),

  -- Superscript
  s({
    trig = "^^",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Superscript",
    condition = math,
  }, fmta("^{<>}", { i(1) })),

  -- Dot product
  s({
    trig = "**",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Cdot",
    condition = math,
  }, { t("\\cdot ") }),

  -- Times
  s({
    trig = "xx",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Times",
    condition = math,
  }, { t("\\times ") }),

  -- Inequalities
  s({
    trig = ">=",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Greater than or equal",
    condition = math,
  }, { t("\\geq ") }),

  s({
    trig = "<=",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Less than or equal",
    condition = math,
  }, { t("\\leq ") }),

  s({
    trig = "!=",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Not equal",
    condition = math,
  }, { t("\\neq ") }),

  -- Arrows
  s({
    trig = "->",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Right arrow",
    condition = math,
  }, { t("\\to ") }),

  s({
    trig = "<-",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Left arrow",
    condition = math,
  }, { t("\\leftarrow ") }),

  s({
    trig = "=>",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Implies",
    condition = math,
  }, { t("\\implies ") }),

  s({
    trig = "iff",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "If and only if",
    condition = math,
  }, { t("\\iff ") }),

  -- Infinity
  s({
    trig = "ooo",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Infinity",
    condition = math,
  }, { t("\\infty") }),

  -- Sum
  s({
    trig = "sum",
    snippetType = "autosnippet",
    desc = "Sum",
    condition = math,
  }, fmta("\\sum_{<>=<>}^{<>}", { i(1, "i"), i(2, "1"), i(3, "n") })),

  -- Product
  s({
    trig = "prod",
    snippetType = "autosnippet",
    desc = "Product",
    condition = math,
  }, fmta("\\prod_{<>=<>}^{<>}", { i(1, "i"), i(2, "1"), i(3, "n") })),

  -- Integral
  s({
    trig = "dint",
    snippetType = "autosnippet",
    desc = "Definite integral",
    condition = math,
  }, fmta("\\int_{<>}^{<>} <> \\, d<>", { i(1, "a"), i(2, "b"), i(3), i(4, "x") })),

  s({
    trig = "int",
    snippetType = "autosnippet",
    desc = "Integral",
    condition = math,
  }, fmta("\\int <> \\, d<>", { i(1), i(2, "x") })),

  -- Limit
  s({
    trig = "lim",
    snippetType = "autosnippet",
    desc = "Limit",
    condition = math,
  }, fmta("\\lim_{<> \\to <>}", { i(1, "n"), i(2, "\\infty") })),

  -- Partial derivative
  s({
    trig = "par",
    snippetType = "autosnippet",
    desc = "Partial",
    condition = math,
  }, { t("\\partial ") }),

  -- Nabla/gradient
  s({
    trig = "nab",
    snippetType = "autosnippet",
    desc = "Nabla",
    condition = math,
  }, { t("\\nabla ") }),

  -- Common sets
  s({
    trig = "RR",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Real numbers",
    condition = math,
  }, { t("\\mathbb{R}") }),

  s({
    trig = "NN",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Natural numbers",
    condition = math,
  }, { t("\\mathbb{N}") }),

  s({
    trig = "ZZ",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Integers",
    condition = math,
  }, { t("\\mathbb{Z}") }),

  s({
    trig = "QQ",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Rationals",
    condition = math,
  }, { t("\\mathbb{Q}") }),

  s({
    trig = "CC",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Complex numbers",
    condition = math,
  }, { t("\\mathbb{C}") }),

  -- Set operations
  s({
    trig = "inn",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "In set",
    condition = math,
  }, { t("\\in ") }),

  s({
    trig = "notin",
    snippetType = "autosnippet",
    desc = "Not in set",
    condition = math,
  }, { t("\\notin ") }),

  s({
    trig = "cup",
    snippetType = "autosnippet",
    desc = "Union",
    condition = math,
  }, { t("\\cup ") }),

  s({
    trig = "cap",
    snippetType = "autosnippet",
    desc = "Intersection",
    condition = math,
  }, { t("\\cap ") }),

  s({
    trig = "sub",
    snippetType = "autosnippet",
    desc = "Subset",
    condition = math,
  }, { t("\\subset ") }),

  s({
    trig = "sube",
    snippetType = "autosnippet",
    desc = "Subset or equal",
    condition = math,
  }, { t("\\subseteq ") }),

  -- Text in math mode
  s({
    trig = "tt",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Text in math",
    condition = math,
  }, fmta("\\text{<>}", { i(1) })),

  -- Hat and bar
  s({
    trig = "hat",
    snippetType = "autosnippet",
    desc = "Hat",
    condition = math,
  }, fmta("\\hat{<>}", { i(1) })),

  s({
    trig = "bar",
    snippetType = "autosnippet",
    desc = "Bar",
    condition = math,
  }, fmta("\\bar{<>}", { i(1) })),

  s({
    trig = "vec",
    snippetType = "autosnippet",
    desc = "Vector",
    condition = math,
  }, fmta("\\vec{<>}", { i(1) })),

  s({
    trig = "tilde",
    snippetType = "autosnippet",
    desc = "Tilde",
    condition = math,
  }, fmta("\\tilde{<>}", { i(1) })),

  -- Dots
  s({
    trig = "...",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Ldots",
    condition = math,
  }, { t("\\ldots") }),

  s({
    trig = "c..",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Cdots",
    condition = math,
  }, { t("\\cdots") }),

  -- Overline
  s({
    trig = "ovl",
    snippetType = "autosnippet",
    desc = "Overline",
    condition = math,
  }, fmta("\\overline{<>}", { i(1) })),
}

-- ━━━━━━━━━━━━━━━━━━━━ Math Delimiters (Autosnippets) ━━━━━━━━━━━━━━━━━━━━

local delimiter_snippets = {
  -- Inline math
  s({
    trig = "mk",
    snippetType = "autosnippet",
    wordTrig = true,
    desc = "Inline math",
    condition = text,
  }, fmta("$<>$", { i(1) })),

  -- Display math
  s({
    trig = "dm",
    snippetType = "autosnippet",
    wordTrig = true,
    desc = "Display math",
    condition = text,
  }, fmta("\\[\n\t<>\n\\]", { i(1) })),

  -- Auto-sizing parentheses
  s({
    trig = "lr(",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Left-right parentheses",
    condition = math,
  }, fmta("\\left( <> \\right)", { i(1) })),

  s({
    trig = "lr[",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Left-right brackets",
    condition = math,
  }, fmta("\\left[ <> \\right]", { i(1) })),

  s({
    trig = "lr{",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Left-right braces",
    condition = math,
  }, fmta("\\left\\{ <> \\right\\}", { i(1) })),

  s({
    trig = "lr|",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Left-right absolute value",
    condition = math,
  }, fmta("\\left| <> \\right|", { i(1) })),

  s({
    trig = "lra",
    snippetType = "autosnippet",
    wordTrig = false,
    desc = "Left-right angle brackets",
    condition = math,
  }, fmta("\\left\\langle <> \\right\\rangle", { i(1) })),
}

-- ━━━━━━━━━━━━━━━━━━━━ Environment Snippets (Manual trigger) ━━━━━━━━━━━━━━━━━━━━

local environment_snippets = {
  -- Generic begin/end
  s({
    trig = "beg",
    desc = "Begin environment",
    condition = line_begin,
  }, fmta("\\begin{<>}\n\t<>\n\\end{<>}", { i(1), i(2), rep(1) })),

  -- Equation
  s({
    trig = "eq",
    desc = "Equation environment",
    condition = line_begin,
  }, fmta("\\begin{equation}\n\t<>\n\\end{equation}", { i(1) })),

  s({
    trig = "eq*",
    desc = "Equation* environment",
    condition = line_begin,
  }, fmta("\\begin{equation*}\n\t<>\n\\end{equation*}", { i(1) })),

  -- Align
  s({
    trig = "ali",
    desc = "Align environment",
    condition = line_begin,
  }, fmta("\\begin{align}\n\t<>\n\\end{align}", { i(1) })),

  s({
    trig = "ali*",
    desc = "Align* environment",
    condition = line_begin,
  }, fmta("\\begin{align*}\n\t<>\n\\end{align*}", { i(1) })),

  -- Figure
  s({
    trig = "fig",
    desc = "Figure environment",
    condition = line_begin,
  }, fmta(
    [[
\begin{figure}[<>]
	\centering
	\includegraphics[width=<>\textwidth]{<>}
	\caption{<>}
	\label{fig:<>}
\end{figure}
]],
    { i(1, "htbp"), i(2, "0.8"), i(3, "filename"), i(4, "caption"), i(5, "label") }
  )),

  -- Table
  s({
    trig = "tab",
    desc = "Table environment",
    condition = line_begin,
  }, fmta(
    [[
\begin{table}[<>]
	\centering
	\caption{<>}
	\label{tab:<>}
	\begin{tabular}{<>}
		\toprule
		<>
		\midrule
		<>
		\bottomrule
	\end{tabular}
\end{table}
]],
    { i(1, "htbp"), i(2, "caption"), i(3, "label"), i(4, "cc"), i(5, "Header"), i(6, "Content") }
  )),

  -- Enumerate
  s({
    trig = "enum",
    desc = "Enumerate environment",
    condition = line_begin,
  }, fmta("\\begin{enumerate}\n\t\\item <>\n\\end{enumerate}", { i(1) })),

  -- Itemize
  s({
    trig = "item",
    desc = "Itemize environment",
    condition = line_begin,
  }, fmta("\\begin{itemize}\n\t\\item <>\n\\end{itemize}", { i(1) })),

  -- Beamer frame
  s({
    trig = "frame",
    desc = "Beamer frame",
    condition = line_begin,
  }, fmta("\\begin{frame}{<>}\n\t<>\n\\end{frame}", { i(1, "Title"), i(2) })),

  -- Theorem-like environments
  s({
    trig = "thm",
    desc = "Theorem environment",
    condition = line_begin,
  }, fmta("\\begin{theorem}\n\t<>\n\\end{theorem}", { i(1) })),

  s({
    trig = "lem",
    desc = "Lemma environment",
    condition = line_begin,
  }, fmta("\\begin{lemma}\n\t<>\n\\end{lemma}", { i(1) })),

  s({
    trig = "prop",
    desc = "Proposition environment",
    condition = line_begin,
  }, fmta("\\begin{proposition}\n\t<>\n\\end{proposition}", { i(1) })),

  s({
    trig = "cor",
    desc = "Corollary environment",
    condition = line_begin,
  }, fmta("\\begin{corollary}\n\t<>\n\\end{corollary}", { i(1) })),

  s({
    trig = "def",
    desc = "Definition environment",
    condition = line_begin,
  }, fmta("\\begin{definition}\n\t<>\n\\end{definition}", { i(1) })),

  s({
    trig = "prf",
    desc = "Proof environment",
    condition = line_begin,
  }, fmta("\\begin{proof}\n\t<>\n\\end{proof}", { i(1) })),

  s({
    trig = "rem",
    desc = "Remark environment",
    condition = line_begin,
  }, fmta("\\begin{remark}\n\t<>\n\\end{remark}", { i(1) })),

  s({
    trig = "ex",
    desc = "Example environment",
    condition = line_begin,
  }, fmta("\\begin{example}\n\t<>\n\\end{example}", { i(1) })),

  -- Cases
  s({
    trig = "case",
    desc = "Cases environment",
    condition = math,
  }, fmta("\\begin{cases}\n\t<> & <> \\\\\n\t<> & <>\n\\end{cases}", { i(1), i(2), i(3), i(4) })),

  -- Minipage
  s({
    trig = "mini",
    desc = "Minipage",
    condition = line_begin,
  }, fmta("\\begin{minipage}{<>\\textwidth}\n\t<>\n\\end{minipage}", { i(1, "0.45"), i(2) })),
}

-- ━━━━━━━━━━━━━━━━━━━━ Text Formatting ━━━━━━━━━━━━━━━━━━━━

local formatting_snippets = {
  s({
    trig = "bf",
    desc = "Bold text",
  }, fmta("\\textbf{<>}", { i(1) })),

  s({
    trig = "it",
    desc = "Italic text",
  }, fmta("\\textit{<>}", { i(1) })),

  s({
    trig = "ttt",
    desc = "Typewriter text",
  }, fmta("\\texttt{<>}", { i(1) })),

  s({
    trig = "em",
    desc = "Emphasized text",
  }, fmta("\\emph{<>}", { i(1) })),

  s({
    trig = "sc",
    desc = "Small caps",
  }, fmta("\\textsc{<>}", { i(1) })),

  s({
    trig = "uline",
    desc = "Underline",
  }, fmta("\\underline{<>}", { i(1) })),
}

-- ━━━━━━━━━━━━━━━━━━━━ Document Structure ━━━━━━━━━━━━━━━━━━━━

local structure_snippets = {
  s({
    trig = "sec",
    desc = "Section",
    condition = line_begin,
  }, fmta("\\section{<>}", { i(1) })),

  s({
    trig = "ssec",
    desc = "Subsection",
    condition = line_begin,
  }, fmta("\\subsection{<>}", { i(1) })),

  s({
    trig = "sssec",
    desc = "Subsubsection",
    condition = line_begin,
  }, fmta("\\subsubsection{<>}", { i(1) })),

  s({
    trig = "chap",
    desc = "Chapter",
    condition = line_begin,
  }, fmta("\\chapter{<>}", { i(1) })),

  s({
    trig = "pac",
    desc = "Use package",
    condition = line_begin,
  }, fmta("\\usepackage{<>}", { i(1) })),

  s({
    trig = "paco",
    desc = "Use package with options",
    condition = line_begin,
  }, fmta("\\usepackage[<>]{<>}", { i(1), i(2) })),

  -- Document template
  s({
    trig = "template",
    desc = "Article template",
    condition = line_begin,
  }, fmta(
    [[
\documentclass[<>]{<>}

\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage{amsmath,amssymb,amsthm}
\usepackage{graphicx}
\usepackage{hyperref}

\title{<>}
\author{<>}
\date{<>}

\begin{document}

\maketitle

<>

\end{document}
]],
    { i(1, "11pt"), i(2, "article"), i(3, "Title"), i(4, "Author"), i(5, "\\today"), i(0) }
  )),
}

-- ━━━━━━━━━━━━━━━━━━━━ Common Commands ━━━━━━━━━━━━━━━━━━━━

local command_snippets = {
  s({
    trig = "ref",
    desc = "Reference",
  }, fmta("\\ref{<>}", { i(1) })),

  s({
    trig = "eqref",
    desc = "Equation reference",
  }, fmta("\\eqref{<>}", { i(1) })),

  s({
    trig = "cite",
    desc = "Citation",
  }, fmta("\\cite{<>}", { i(1) })),

  s({
    trig = "lab",
    desc = "Label",
  }, fmta("\\label{<>}", { i(1) })),

  s({
    trig = "href",
    desc = "Hyperlink",
  }, fmta("\\href{<>}{<>}", { i(1, "url"), i(2, "text") })),

  s({
    trig = "url",
    desc = "URL",
  }, fmta("\\url{<>}", { i(1) })),

  s({
    trig = "inc",
    desc = "Include graphics",
  }, fmta("\\includegraphics[width=<>\\textwidth]{<>}", { i(1, "0.8"), i(2, "filename") })),

  s({
    trig = "fn",
    desc = "Footnote",
  }, fmta("\\footnote{<>}", { i(1) })),

  -- Item (for lists)
  s({
    trig = "ii",
    snippetType = "autosnippet",
    desc = "List item",
    condition = line_begin,
  }, fmta("\\item <>", { i(1) })),
}

-- ━━━━━━━━━━━━━━━━━━━━ Matrix Snippets ━━━━━━━━━━━━━━━━━━━━

local matrix_snippets = {
  s({
    trig = "pmat",
    desc = "Parenthesis matrix",
    condition = math,
  }, fmta("\\begin{pmatrix}\n\t<>\n\\end{pmatrix}", { i(1) })),

  s({
    trig = "bmat",
    desc = "Bracket matrix",
    condition = math,
  }, fmta("\\begin{bmatrix}\n\t<>\n\\end{bmatrix}", { i(1) })),

  s({
    trig = "vmat",
    desc = "Vertical bar matrix (determinant)",
    condition = math,
  }, fmta("\\begin{vmatrix}\n\t<>\n\\end{vmatrix}", { i(1) })),

  s({
    trig = "Bmat",
    desc = "Brace matrix",
    condition = math,
  }, fmta("\\begin{Bmatrix}\n\t<>\n\\end{Bmatrix}", { i(1) })),

  s({
    trig = "mat",
    desc = "Matrix (no delimiter)",
    condition = math,
  }, fmta("\\begin{matrix}\n\t<>\n\\end{matrix}", { i(1) })),
}

-- ━━━━━━━━━━━━━━━━━━━━ Combine All Snippets ━━━━━━━━━━━━━━━━━━━━

local snippets = {}

-- Add all snippet tables
for _, snip_table in ipairs({
  greek_snippets,
  math_snippets,
  delimiter_snippets,
  environment_snippets,
  formatting_snippets,
  structure_snippets,
  command_snippets,
  matrix_snippets,
}) do
  for _, snip in ipairs(snip_table) do
    table.insert(snippets, snip)
  end
end

return snippets
