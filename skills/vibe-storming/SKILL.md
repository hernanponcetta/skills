---
name: vibe-storming
description: EventStorming discovery prototypes co-evolved with EVENTS.md.
disable-model-invocation: true
---

# Vibe-storming

Co-evolve a **disposable** discovery prototype and a project-root `EVENTS.md` EventStorming model in **lockstep**.

## Turn loop

Every turn that changes workflow behavior or surfaces a discovery question:

1. **Prototype fast**: Keep code **disposable**, favoring speed and clarity on the core workflow loop over architecture or polish so stakeholders can test assumptions and break the happy path immediately.
2. **Default ambiguities**: When a prompt leaves an edge case open (failure states, permissions, thresholds), implement a simple default to keep momentum rather than stalling.
3. **Sync `EVENTS.md` in the same turn**: Read the existing project-root `EVENTS.md` (or create it on the first turn) and update it in **lockstep** using the [EVENTS.md format](#eventsmd-format)—reflecting workflow changes, adding a **Hotspot** for every open question or assumed default, and removing **Hotspots** answered this turn.
4. **Verify**: Before ending the turn, confirm every workflow change and open question from this turn is reflected in both the prototype and the `Timeline` in `EVENTS.md`, every Domain Event names a past-tense business fact, every assumed default has a **Hotspot**, and every answered **Hotspot** is removed.

## EVENTS.md format

- **Business facts only**: Record meaningful business state changes (e.g., `OrderPlaced`) rather than UI mechanics (`ButtonClicked`, `FormSubmitted`), component state, styling, or storage details.
- **Element notation**:
  - **Command**: present-tense imperative PascalCase (`SubmitOrder`)
  - **Domain Event**: past-tense PascalCase (`OrderSubmitted`)
  - **Policy**: `When <DomainEvent>, trigger <Command>`
  - **Hotspot**: `- **Hotspot:** <question or assumed default>` placed directly under the step where the ambiguity occurs
- **Distinct Bounded Contexts**: When a workflow spans separate business domains (e.g., Billing vs. Fulfillment), give each its own top-level section with its own chronological `### Timeline`.
- **Branching timelines**: Write each `### Timeline` as an unordered bullet list, indenting alternate or failure outcomes (`-> <DomainEvent>`) beneath the step that triggers them.

### Example skeleton

```markdown
# Events

## <Bounded Context>

### Timeline

- `SubmitOrder` -> `OrderSubmitted`
  - **Hotspot:** Can an order be submitted with an empty cart? (Assumed: no)
- When `OrderSubmitted`, trigger `ReserveInventory`
  - -> `InventoryReserved`
  - -> `InventoryUnavailable`
```
