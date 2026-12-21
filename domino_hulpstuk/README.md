# Domino-hulpstuk (Bambu Lab X2D)

Parametrische OpenSCAD-kam om domino-stenen recht en op gelijke afstand te plaatsen. Alle 17 tanden (inclusief de twee buitenste) zijn 8 mm breed, zodat je het hulpstuk tegen de laatste domino kunt aanzetten om de volgende rij op exact dezelfde afstand door te trekken.

## Afmetingen
- Totale lengte: 264,0 mm (16 uitsparingen + 17 tanden van 8 mm)
- Totale diepte: 28,0 mm (12 mm rug + 16 mm tanden)
- Hoogte: 20,0 mm
- Uitsparing per domino: 8,0 × 16,0 mm (hart-op-hart 16,0 mm)
- Afschuining: 1,0 mm op tandpunten, 0,6 mm op boven- en onderrand
- Optionele speling: pas `slot_clearance` aan in `domino_hulpstuk.scad` (standaard `0.0`)

## Bambu Studio settings (Bambu Lab X2D)
- Process: `0.20mm Standard` (PLA, `0.4 mm` main nozzle)
- Orientation: Flat on the build plate, **Rotate** `45°` on Z (~206.5 × 206.5 mm on 256 × 256 mm plate)
- Strength → Wall loops: `3`
- Strength → Top shell layers: `4`
- Strength → Bottom shell layers: `4`
- Strength → Sparse infill density: `15%`
- Strength → Sparse infill pattern: `Gyroid` (or `Grid`)
- Support → Enable support: `Off`
- Others → Bed adhesion → Brim type: `No-brim`
