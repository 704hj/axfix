# axFix 🔧📚

[한국어](README.md) | **English**

> **One click — but the thinking stays with you.** A bug-fixing mentor skill for Claude Code.

axFix is a learning-oriented bug-fixing workflow built for junior developers.
We live in an era where AI can fix anything for you — but axFix refuses to end at "it just got fixed."
It gives you a chance to **reason about the root cause yourself first**, and lets you watch the AI's
diagnosis and solution so that next time, you can solve the same problem **on your own**.

## How it works

```
/axfix I get a 500 error on the My Page right after logging in
        │
        ▼
┌──────────────────────────────┐
│ 1️⃣ Read-only diagnosis        │  Traces the cause without touching any code
└──────────────────────────────┘
        │
        ▼
┌──────────────────────────────┐
│ 2️⃣ Review summary (no spoiler)│  Symptom · cause found? · difficulty only
│                              │  → The cause & location stay secret!
└──────────────────────────────┘
        │
        ▼
   [Fix it myself]   or   [Fix it for me]
        │                     │
        ▼                     ▼
┌────────────────┐  ┌────────────────────┐
│ Location, cause │  │ Choice = approval   │
│ concept + hints │  │ AI fixes + verifies │
│ (no full code ❌)│  │ + teaching notes    │
│ then diff review│  │                     │
└────────────────┘  └────────────────────┘
        │                     │
        └─────────┬───────────┘
                  ▼
┌──────────────────────────────┐
│ 3️⃣ Auto-generated commit msg  │  [Commit / Just give me the message]
└──────────────────────────────┘
                  ▼
┌──────────────────────────────┐
│ 4️⃣ 📚 What you learned         │  Key concept + a checklist for next time
└──────────────────────────────┘
```

### Core rules

- **The first pass is always read-only** — no code is touched until the diagnosis is done.
- **No spoilers before you choose** — the cause and location stay hidden to protect the learning value of "Fix it myself."
- **"Fix it myself" mode never hands you complete code** — only the location, cause, concepts, and hints.
- **"Fix it for me" = you approved the diagnosis** — you saw the review and pressed the button, so the AI fixes it right away.
- **Commits always require your confirmation** — the message is auto-generated; the commit is a button.

## Install

### Option 1 · Claude Code plugin (recommended, the most one-click)

Inside Claude Code:

```
/plugin marketplace add 704hj/axfix
/plugin install axfix@axfix-marketplace
```

### Option 2 · Manual global install (available in every project)

```powershell
# Windows (PowerShell)
git clone https://github.com/704hj/axfix
cd axfix; .\install.ps1
```

```bash
# macOS / Linux
git clone https://github.com/704hj/axfix
cd axfix && ./install.sh
```

Or simply copy the `skills/axfix` folder to `~/.claude/skills/axfix`.

### Option 3 · Per-project install

Copy the `skills/axfix` folder to `.claude/skills/axfix` inside your project.

## Usage

```
/axfix clicking the button sends the request twice
/axfix                          # called with no arguments, it asks you about the bug
```

## A real session, step by step

Here's the full flow using a shopping-cart bug as an example.

### 1️⃣ You describe the bug — diagnosis only, no code changes

```
/axfix when I change the quantity in the cart, the total is calculated from the previous quantity
```

Claude traces the relevant code, reproduces the bug, and shows you a summary
while keeping the cause **secret**:

> 🔍 **Review complete**
>
> • Symptom: right after changing quantity, the total lags one step behind (uses the old value)
> • Reproduced: confirmed (100% on quantity change)
> • Cause: found ✅ (scope: 1 file, 1 function)
> • Difficulty: **easy** — an extremely common pattern. Great one to fix yourself!
>
> ⬇ Your choice
> **[Fix it myself]** **[Fix it for me]** **[The diagnosis seems off]**

Hiding the file name and cause is intentional — without spoilers, "Fix it myself" becomes real practice.

### 2️⃣-A [Fix it myself] — location, cause, concept, and hints only (no full code ❌)

> 📍 **Location**: `src/cart/CartItem.tsx:42`
>
> **Cause**: right after calling `setQuantity(q + 1)`, the same function computes
> the total using `quantity`. React state updates are asynchronous, so at that
> point `quantity` still holds the **previous value**.
>
> **Concept**: `setState` isn't "change it now" — it's "change it on the next render."
> Reading the value right after scheduling the update always gives you the old one (stale state).
>
> **Hints**: there are two ways to make the total calculation happen "after" the state change:
> ① Put the new quantity in a local variable and use it for both `setQuantity` and the calculation
> ② Don't keep the total in state at all — derive it from `quantity` at render time
>
> When you're done, say "I fixed it" and I'll review your diff.

Fix it yourself, say `I fixed it`, and Claude reviews your diff — more specific hints if you're off, next step if you're right.

### 2️⃣-B [Fix it for me] — your choice counts as approving the diagnosis

> Claude explains the location and the concept the same way, applies a **minimal fix**,
> runs the tests / reproduction steps to show **verification results**,
> and ends with a before/after explanation of what changed and why.

### 3️⃣ The commit message writes itself — the commit is a button

> ```
> fix: cart total calculated from previous quantity on quantity change
>
> Replace the total calculation that read stale quantity right after
> setQuantity with a render-time derived value
> ```
>
> **[Commit]** **[Just give me the message]**

### 4️⃣ It ends with what you learned

> 📚 **What you learned today**
>
> • Key concept: React state updates are async — reading right after `set` gives the old value.
> • Next time you see this pattern:
>   1. "Lags one step behind" symptoms → suspect stale state first
>   2. Look for code reading a state variable right after calling its setter
>   3. Keep derived values (totals, etc.) out of state — compute them instead

## Why this exists

These days a single "fix it" gets anything fixed.
But if that's all you do, **your skills stay exactly where they are.**
axFix keeps the one-click convenience while letting you watch the diagnosis,
take a shot at reasoning about the cause, and hear the AI explain its solution —
so your thinking and your range grow.

> In the end: next time the same problem shows up, you solve it yourself. That's axFix.

## License

[MIT](LICENSE)
