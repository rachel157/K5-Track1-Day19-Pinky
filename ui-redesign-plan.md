# Option C Dashboard UI Redesign — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox syntax.

**Goal:** Improve the Option C prototype into a clear follow-through coordination dashboard without changing its interaction model or fixture.

**Architecture:** Keep the existing single-file HTML/CSS/JavaScript prototype. Refactor semantic layout and styles in place, then refine state transitions and accessibility labels while preserving the existing no-backend simulation.

**Tech Stack:** HTML, CSS, vanilla JavaScript; no dependencies.

**Spec:** `ui-redesign-design.md`

## Global Constraints

- Preserve the Common Contract and synthetic transcript fixture.
- Never send real messages or create real reminders.
- Preserve Context → Review → Confirm and all current prototype interactions.
- Use no external libraries or services.
- Mark the page as a synthetic prototype.

## Review Focus

- Narrow viewport: cards and actions remain readable without horizontal scrolling.
- Unresolved owner/deadline: uncertainty and evidence remain visible, not silently inferred.
- Cancel/reject: no simulated send or committed status is implied.
- Approve then undo: state returns to waiting-for-review, with clear feedback.
- Reset from any screen/state: returns cleanly to initial Context with no stale message/result.

---

### Task 1: Establish dashboard hierarchy

**Files:**
- Modify: `prototype/option-c.html`

- [ ] Restructure the Review screen into header/meeting summary, “Needs your decision” area, and Action Queue while preserving the same fixture.
- [ ] Add CSS tokens and responsive layout using existing inline styles.
- [ ] Verify manually at desktop and narrow viewport widths; ensure no horizontal overflow and primary issue is visually dominant.

### Task 2: Clarify task, evidence, and resolution actions

**Files:**
- Modify: `prototype/option-c.html`

- [ ] Present each task’s owner, deadline, confidence, status, and evidence as separately labeled information.
- [ ] Make the unclear owner/deadline item the primary decision card; keep resolved items visually quieter.
- [ ] Preserve Ask group, Edit manually, Mark unresolved, Reject, and preview behavior.
- [ ] Verify each action leads to the intended state and no unclear field is silently filled.

### Task 3: Refine confirmation and recovery states

**Files:**
- Modify: `prototype/option-c.html`

- [ ] Redesign confirmation preview to clearly show recipients, message, evidence, and that approval is required.
- [ ] Preserve simulated approve, cancel, undo, and reset; make outcomes explicit and prevent any real network side effects.
- [ ] Verify approve → waiting for owner confirmation → undo; cancel leaves no sent state; reset clears every screen/state.

### Task 4: Accessibility and final verification

**Files:**
- Modify: `prototype/option-c.html`

- [ ] Ensure buttons have clear accessible names, focus-visible styles, and status updates use an appropriate live region.
- [ ] Verify the complete Context → Review → Confirm flow, keyboard access, responsive layout, and fixture invariance.
- [ ] Update `prototype-link.md` only if launch instructions or prototype path changes.
