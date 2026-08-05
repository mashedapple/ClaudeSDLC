# UX spec — `<PROJECT>`

The interaction contract. Precise enough that the frontend agent implements without guessing.

## Pages

| Page | Route | Purpose | States (empty / loading / error) |
| --- | --- | --- | --- |
| `<Dashboard>` | `/<path>` | <purpose> | <what each state shows> |

## Modals / dialogs

| Modal | Trigger | Purpose |
| --- | --- | --- |
| `<New item>` | <button / shortcut> | <purpose> |

## Wireframe — `<Page>`

```
┌─────────────────────────────────────┐
│ <header / nav>                       │
├─────────────────────────────────────┤
│ <primary content>                    │
│                                      │
└─────────────────────────────────────┘
```

## Design tokens

| Token | Value | Notes |
| --- | --- | --- |
| color.primary | `<#…>` | |
| spacing.unit | `<n>px` | |
| radius | `<n>px` | |

- **Theming:** <light/dark strategy>.
- **Motion:** <durations, easing, when not to animate>.

## Accessibility baseline

- Keyboard navigable; visible focus on every interactive element.
- ARIA labels on icon-only controls.
- Color contrast ≥ <target>.
- Honors `prefers-reduced-motion`.

## Keyboard map

| Shortcut | Action |
| --- | --- |
| `<Ctrl/Cmd+K>` | <search> |
