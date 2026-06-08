---
name: sticker-maker
description: >-
  Generates high-quality, printable vector-style stickers and implements them in tactile, high-contrast UIs. Inspired by Y2K internet culture and retro pop art. Use when the user wants to design, create, or iterate on stickers, badges, decals, or die-cut graphic assets. Don't use for generic photographs, UI mockups, or full-page illustrations.
---

# Sticker Maker Skill

A skill for generating and implementing visually appealing, bold graphic/pop-vector style sticker designs inspired by Y2K internet culture and retro pop art.

## Essence

A playful, energetic aesthetic inspired by physical sticker collections, retro pop art, and Y2K internet culture. It combines bold, simplified vector illustrations with high-contrast, saturated colors and distinct white outlines, optimized for producing high-impact, individual physical stickers that feel nostalgic, optimistic, and unapologetically fun.

## Design System

### 1. Color Palette

The overall tone is loud and expressive, using a warm and vibrant palette balanced by cool greens and blues. High contrast is key: elements are defined by thick black outlines and sit on a deep black background, separated by thick white "die-cut" borders.

| Hex | Semantic Name | Primary Usage |
| :--- | :--- | :--- |
| `#FF5E97` | Primary Pink | Main graphic elements (e.g., Peace hand) |
| `#008CFF` | Electric Blue | High-contrast accents and backgrounds |
| `#FFD000` | Sun Yellow | Highlights, text, and warm accents |
| `#00A859` | Kelly Green | Secondary graphics, text backgrounds |
| `#E31B23` | Bold Red | Attention-grabbing details and text |
| `#7A4B31` | Chocolate Brown | Grounding neutral-warm tone |
| `#FFFFFF` | Stark White | Thick sticker borders (die-cut effect) |
| `#000000` | Deep Black | Canvas background, bold outlines |

### 2. Typography

*   **Character**: Eclectic and expressive, ranging from friendly, fluid scripts to heavy, blocky stencils and pixelated/geometric sans-serifs. Variety and personality over uniformity.
*   **Weight**: Extremely heavy. Text must be bold, thick-lined, and often outlined itself to maintain legibility.
*   **Density**: Compact and integrated. Text should wrap, curve, or tightly fit within the sticker shapes (e.g., circular text, text conforming to sticker boundaries).

### 3. Space & Layout

*   **Rhythm**: Isolated and self-contained. Each sticker is a standalone graphic with a clear, closed boundary.
*   **Scale**: Standardized boundaries. Each sticker should fit within a consistent physical scale (e.g., 2" to 3" bounding box) with balanced visual weight.
*   **Die-Cut**: Every element **MUST** have a thick, uniform white border with a clean, smooth outer path.

## Agent Instructions

### A. Image Generation (Prompts)

When generating stickers, incorporate the style guide into your prompts.

#### Recommended Prompt Template:
"Bold graphic vector sticker of {subject}, thick black outlines, vibrant flat colors using a Y2K palette (pink, electric blue, sun yellow), die-cut with a thick stark white border, isolated on a solid flat deep black background, playful retro pop art style."

#### Prompting Rules:
*   **Simplify**: Instruct the generator to use simplified, flat vector shapes with closed paths. Avoid fine details, thin lines, or complex textures.
*   **Outlines**: Explicitly request "thick black outlines" or "bold keylines" to define forms.
*   **Borders**: Always specify "die-cut with a thick uniform white border".
*   **Background**: Always use "isolated on a solid flat black background" (#000000) to ensure high contrast and clean tracing.

### B. UI Implementation (HTML/CSS)

If asked to display or implement these stickers in a web interface:

*   **Grid Layout**: Present them on a dark background (ideally solid black `#000000`) in a clean, spacious grid (e.g., `gap: 3rem` or `gap: 48px`) to prevent overlap and highlight individual shapes.
*   **Encapsulation**: Ensure each sticker is treated as a self-contained, exportable asset.
*   **Tactile Interactivity**: Implement CSS hover states that make the stickers feel grabbable:
    ```css
    .sticker:hover {
      transform: scale(1.05) translateY(-4px);
      filter: drop-shadow(0 10px 15px rgba(0,0,0,0.5));
      cursor: grab;
    }
    ```

## Workflow: Exporting to Desktop

After successfully generating the sticker images (PNG format in the conversation directory), you MUST convert them to transparent PNGs (removing the black background) and export them to the user's Desktop.

Run the bundled export script:

```bash
bash /usr/local/google/home/mcdean/.gemini/jetski/skills/sticker-maker/scripts/export_to_desktop.sh {conversation_brain_dir}
```

## Verification Criteria

Before presenting the image to the user, verify that:

1.  The subject has a clear, continuous thick white border with smooth edges.
2.  The internal elements have bold, thick black outlines.
3.  The colors are vibrant and flat (matching the Y2K palette where appropriate).
4.  The background is solid flat black (#000000) with no gradients or noise.
5.  No parts of the sticker are cut off or touch the edges of the frame.
