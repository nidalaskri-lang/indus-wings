# Indus Wings

Double-click index.html in Edge or Chrome. Keep all folders together. The 3D aircraft uses a local copy of Three.js r128 and requires WebGL. If WebGL is unavailable, choose a seat on the scrollable 2D map.

## Features

- Search seven Pakistani cities and compare three daily flights.
- Select a seat in the overhead aircraft view or switch to the 2D seat map. Drag the 3D map to move along the cabin. Use + and − to zoom.
- The camera dives toward the selected row, turns to the nearest window and holds the view before the boarding pass slides up. On upgrade it pulls back through the cabin and flies over the Business or First rows. Choose an available seat there to see its cabin and fare, or use All seats to return to the full map.
- Hover over an available seat to preview its recline. First Class suites have moving partitions. Choose View cabin to watch the clouds go by, then Show pass to return to booking.
- Choosing First Class starts a 3D suite tour. The numbered door opens, the camera enters and turns towards the bed, then the boarding pass slides up. The 2D map uses a sliding door over a cabin photograph. Reduced motion skips the tour.
- In the 3D suite, choose View cabin and drag to look around. Double-click to centre the view, or switch between day and night lighting.
- Business Class uses the window-seat photograph. Select View cabin to hide the boarding pass. The map and cabin fill the browser window. Use Seat map to return to the plane and Flights to change your flight.
- Enter sample passenger information to confirm a demo booking. My tickets stores passes locally in this browser. Click Cancel ticket twice to remove one.
- The search, passenger and contact forms check input in JavaScript. Contact shows a demo confirmation. No messages or payments are sent.
- The layout supports mobile screens, system dark mode and reduced motion.

## Pages and files

- index.html — Home and route search
- booking.html — Flight selection, seats, upgrades and passenger details
- tickets.html — Saved boarding passes and cancellation
- about.html — Project and cabin descriptions
- contact.html — Demo contact form
- css/style.css — Shared layout, colours and animations
- js/app.js — Flight data, forms, bookings and local storage
- js/scene3d.js — Aircraft, seat selection and camera movement
- js/suite.js — First Class room, sliding door, lighting, bed and camera path
- js/window.js — Moving clouds, wing and sunlight inside the window frames
- js/three.min.js — Three.js r128 from cdnjs (MIT license)
- js/textures.js — Embedded cloud and window images for offline WebGL
- images/ — Generated JPEGs for the aircraft, clouds, cabin views and class transitions

## Sample demonstration

Search Multan to Karachi for today, choose IW 101, select an available Economy seat and upgrade twice. First costs Rs 27,000 on this flight. Confirm using fictional details such as Test User, 12345-1234567-1, 03001234567 and test@example.com. Open My tickets to check or cancel the pass.
