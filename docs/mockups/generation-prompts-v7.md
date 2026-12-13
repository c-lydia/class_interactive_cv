# Concept 07 generation prompts

Tool: built-in image generation. Reference inputs: each corresponding concept 06 board and the original portfolio portrait. Concept 06 boards were used as style references and superseded after review.

## android

Use case: ui-mockup. Revise the supplied four-page CV board into LONG SCROLLING PAGE DESIGNS, design only. The user likes this restrained gaming style but says every page is crammed into a single screen. Preserve the visual identity and create breathing room with real below-the-fold sections. Do NOT squeeze complete content into a single viewport. Do NOT draw exaggerated tall phone hardware. These are full-page design artboards, like long screenshots, not interactive prototypes.

STYLE INVARIANTS: deep navy #14151F, matte #1A1B29 panels, pale blue #C0CAF5 text, soft cyan #7DCFFF and lavender #BB9AF7; tiny cut panel corners, short cyan top-edge accents, simple game-menu selection markers, readable geometric headings and small mono labels. Existing Terminal Gremlin logo small in header. Use same actual portrait from image 2, preserving identity, face, hair, glasses, clothing and natural appearance. Keep name Chheng Lydiya and username c-lydia. No heavy glow, gamified levels, charts, robots, fake achievements, artificial statistics or giant decorations.

CRITICAL SCROLL DESIGN:
Each of the four page designs must have a substantial FIRST VIEWPORT followed by a visibly continuing SECOND CONTENT AREA. A thin dashed cyan horizontal guide labeled "FIRST SCREEN ENDS" is an EXTERNAL DESIGN ANNOTATION, not app UI. Put it roughly halfway down Home, Experience and Projects, marking the initial viewport boundary; content continues below. The first card of the next section should be visibly cut by that boundary, inviting scroll. Use a slim right scroll indicator with its thumb near the top. No "scroll" buttons, no nested scrolling cards. Content determines length; Contact can be shorter. Full-page captures do not stretch text or panels. Header/navigation remains fixed during real use; annotate this OUTSIDE the app, not as developer text inside product UI. Bottom navigation if present is shown once at the bottom of the full-page capture as a reference, with an external note that it stays pinned to the viewport in the actual design.

EXACT PAGE CONTENT:
HOME:
Top portrait/profile row Chheng Lydiya / Engineering student / Cambodia. Main heading "Small ideas." then "Working systems." in lavender. Intro "Building across software, hardware and robotics." Buttons View projects and Contact.
A short "About me" section: "I'm Lydiya, an engineering student in Cambodia. I build across software, hardware, and the spaces where they meet."
FIRST VIEWPORT ends near the start of Education, leaving most useful content below.
Education panel: "Institute of Technology of Cambodia"; "Telecommunication & Network Engineering".
Then "Technical toolkit" with THREE category rows or panels: "Programming" with C / C++, Python, Dart; "Robotics & embedded" with ROS 2, micro-ROS, Embedded systems; "Tools" with Linux, Docker, Flutter.
Then "From the lab" section with two compact link panels "SAAT R&D Center" / "Edge engineering and AI pipelines", "DCLab / Robocon" / "Robot control and member training". Small "Explore experience →" link. Final restrained CTA "See what I've built" / View projects.
Home is roughly two screenfuls, not a tiny summary card.

EXPERIENCE:
Page label 02 / EXPERIENCE, title "Learning by building.", short intro "Engineering practice across edge systems and robotics."
First large role card "SAAT R&D Center" / INTERNSHIP / "Edge engineering". Description "Jetson infrastructure, AI pipelines and middleware." Three clearly separated contribution rows: "Infrastructure & firmware" / "Jetson setup and GPU processing pipelines"; "Pipeline testing" / "Testing camera and AI integration"; "Middleware" / "Connecting hardware and web software". Technology chips Jetson, Linux, AI.
FIRST SCREEN ends around the transition to the second role card, so the lower role is clearly below the fold.
Second role "DCLab / Robocon" / ROBOTICS / "Control systems". Description "Building robot control systems and helping new members learn." Three concise rows: "Omni robot" / "Semi-autonomous control"; "Swerve robot" / "Robot control platform"; "Training & mentoring" / "Python, ROS 2 and microcontrollers". Technology chips ROS 2, C++, Python.
Finally "Related projects" compact links ESP-ROS2 and ByteLab with arrows. No invented dates or metrics.

PROJECTS:
Label 03 / PROJECTS, title "Ideas made tangible.", short intro "A selection of apps, embedded systems and robotics work."
Filter tabs All / Apps / Embedded / Robotics.
Use THREE ROOMY VERTICALLY STACKED project panels rather than squeezing three little tiles into one viewport. Each has category icon, title, short description, stack and a GitHub link. Wide desktop panels can divide into icon/title column and details column.
01 ByteLab / APP: "Flutter desktop app for firmware development." Stack Flutter / Dart. Link "View on GitHub ↗".
02 SmartDB / EMBEDDED: "Electrical fault monitoring and automatic cutoff." Details "Signal analysis, fault detection and a mobile interface." Stack Embedded / AI. Link "View on GitHub ↗".
03 ESP-ROS2 / ROBOTICS: "A micro-ROS robot with sensor integration." Details "IMU and ultrasonic sensing with UDP communication." Stack micro-ROS / C / UDP. Link "View on GitHub ↗".
FIRST SCREEN ends between ByteLab and SmartDB or partway into SmartDB. ESP-ROS2 is below fold.
Bottom small "More experiments" / "Explore GitHub / c-lydia ↗". No fake project screenshots. Use clean simple category icons.

CONTACT:
Label 04 / CONTACT, title "Let's build something.", short intro "Have a project or an opportunity? Let's connect."
Portrait/profile panel Chheng Lydiya / Engineering student / Cambodia, comfortable size.
Primary action Email / Send a message with envelope icon, no invented email address.
Then a separate "Find me online" section with roomy links GitHub / c-lydia, Portfolio / Visit my website, Docker Hub / clydia.
Initial viewport guide near the first online link, with remaining links below fold. Natural page about one and a half screenfuls, SHORTER than the other pages. Do not pad it with pointless cards, forms or repeated sections.
Footer CODE · HARDWARE · CURIOSITY, subtle Back to top link.

All four pages need proper individual active destination states, exactly Home, Experience, Projects, Contact. Keep real content within panels and legible. The board must clearly communicate scrolling and longer content. Product UI contains no implementation instructions. Add a short external board legend "Dashed line = first viewport • Content continues below". No code.
ANDROID BOARD: create a large near-square or portrait high-resolution board containing FOUR LONG MOBILE PAGE ARTBOARDS SIDE BY SIDE, labeled Home, Experience, Projects, Contact above. They are flat full-page captures about 390 logical pixels wide and 1500–1900 logical pixels tall; they are NOT four normal phones with everything fit inside. No physical phone frames, use fine rectangular artboard outlines. Each includes a small Android status/header at top and its correct bottom nav at the bottom of the long capture. State once outside below board "Bottom navigation remains fixed while content scrolls." Each initial viewport guide about 740 logical pixels below top. Let Contact end sooner than the others with the background outside its artboard below. Generous padding and readable typography; ideally output at least 2300px high. The visual continuation below the first viewport must be unmistakable. Footer "ANDROID / LONG PAGE CONCEPTS / 07".

## laptop

Use case: ui-mockup. Revise the supplied four-page CV board into LONG SCROLLING PAGE DESIGNS, design only. The user likes this restrained gaming style but says every page is crammed into a single screen. Preserve the visual identity and create breathing room with real below-the-fold sections. Do NOT squeeze complete content into a single viewport. Do NOT draw exaggerated tall phone hardware. These are full-page design artboards, like long screenshots, not interactive prototypes.

STYLE INVARIANTS: deep navy #14151F, matte #1A1B29 panels, pale blue #C0CAF5 text, soft cyan #7DCFFF and lavender #BB9AF7; tiny cut panel corners, short cyan top-edge accents, simple game-menu selection markers, readable geometric headings and small mono labels. Existing Terminal Gremlin logo small in header. Use same actual portrait from image 2, preserving identity, face, hair, glasses, clothing and natural appearance. Keep name Chheng Lydiya and username c-lydia. No heavy glow, gamified levels, charts, robots, fake achievements, artificial statistics or giant decorations.

CRITICAL SCROLL DESIGN:
Each of the four page designs must have a substantial FIRST VIEWPORT followed by a visibly continuing SECOND CONTENT AREA. A thin dashed cyan horizontal guide labeled "FIRST SCREEN ENDS" is an EXTERNAL DESIGN ANNOTATION, not app UI. Put it roughly halfway down Home, Experience and Projects, marking the initial viewport boundary; content continues below. The first card of the next section should be visibly cut by that boundary, inviting scroll. Use a slim right scroll indicator with its thumb near the top. No "scroll" buttons, no nested scrolling cards. Content determines length; Contact can be shorter. Full-page captures do not stretch text or panels. Header/navigation remains fixed during real use; annotate this OUTSIDE the app, not as developer text inside product UI. Bottom navigation if present is shown once at the bottom of the full-page capture as a reference, with an external note that it stays pinned to the viewport in the actual design.

EXACT PAGE CONTENT:
HOME:
Top portrait/profile row Chheng Lydiya / Engineering student / Cambodia. Main heading "Small ideas." then "Working systems." in lavender. Intro "Building across software, hardware and robotics." Buttons View projects and Contact.
A short "About me" section: "I'm Lydiya, an engineering student in Cambodia. I build across software, hardware, and the spaces where they meet."
FIRST VIEWPORT ends near the start of Education, leaving most useful content below.
Education panel: "Institute of Technology of Cambodia"; "Telecommunication & Network Engineering".
Then "Technical toolkit" with THREE category rows or panels: "Programming" with C / C++, Python, Dart; "Robotics & embedded" with ROS 2, micro-ROS, Embedded systems; "Tools" with Linux, Docker, Flutter.
Then "From the lab" section with two compact link panels "SAAT R&D Center" / "Edge engineering and AI pipelines", "DCLab / Robocon" / "Robot control and member training". Small "Explore experience →" link. Final restrained CTA "See what I've built" / View projects.
Home is roughly two screenfuls, not a tiny summary card.

EXPERIENCE:
Page label 02 / EXPERIENCE, title "Learning by building.", short intro "Engineering practice across edge systems and robotics."
First large role card "SAAT R&D Center" / INTERNSHIP / "Edge engineering". Description "Jetson infrastructure, AI pipelines and middleware." Three clearly separated contribution rows: "Infrastructure & firmware" / "Jetson setup and GPU processing pipelines"; "Pipeline testing" / "Testing camera and AI integration"; "Middleware" / "Connecting hardware and web software". Technology chips Jetson, Linux, AI.
FIRST SCREEN ends around the transition to the second role card, so the lower role is clearly below the fold.
Second role "DCLab / Robocon" / ROBOTICS / "Control systems". Description "Building robot control systems and helping new members learn." Three concise rows: "Omni robot" / "Semi-autonomous control"; "Swerve robot" / "Robot control platform"; "Training & mentoring" / "Python, ROS 2 and microcontrollers". Technology chips ROS 2, C++, Python.
Finally "Related projects" compact links ESP-ROS2 and ByteLab with arrows. No invented dates or metrics.

PROJECTS:
Label 03 / PROJECTS, title "Ideas made tangible.", short intro "A selection of apps, embedded systems and robotics work."
Filter tabs All / Apps / Embedded / Robotics.
Use THREE ROOMY VERTICALLY STACKED project panels rather than squeezing three little tiles into one viewport. Each has category icon, title, short description, stack and a GitHub link. Wide desktop panels can divide into icon/title column and details column.
01 ByteLab / APP: "Flutter desktop app for firmware development." Stack Flutter / Dart. Link "View on GitHub ↗".
02 SmartDB / EMBEDDED: "Electrical fault monitoring and automatic cutoff." Details "Signal analysis, fault detection and a mobile interface." Stack Embedded / AI. Link "View on GitHub ↗".
03 ESP-ROS2 / ROBOTICS: "A micro-ROS robot with sensor integration." Details "IMU and ultrasonic sensing with UDP communication." Stack micro-ROS / C / UDP. Link "View on GitHub ↗".
FIRST SCREEN ends between ByteLab and SmartDB or partway into SmartDB. ESP-ROS2 is below fold.
Bottom small "More experiments" / "Explore GitHub / c-lydia ↗". No fake project screenshots. Use clean simple category icons.

CONTACT:
Label 04 / CONTACT, title "Let's build something.", short intro "Have a project or an opportunity? Let's connect."
Portrait/profile panel Chheng Lydiya / Engineering student / Cambodia, comfortable size.
Primary action Email / Send a message with envelope icon, no invented email address.
Then a separate "Find me online" section with roomy links GitHub / c-lydia, Portfolio / Visit my website, Docker Hub / clydia.
Initial viewport guide near the first online link, with remaining links below fold. Natural page about one and a half screenfuls, SHORTER than the other pages. Do not pad it with pointless cards, forms or repeated sections.
Footer CODE · HARDWARE · CURIOSITY, subtle Back to top link.

All four pages need proper individual active destination states, exactly Home, Experience, Projects, Contact. Keep real content within panels and legible. The board must clearly communicate scrolling and longer content. Product UI contains no implementation instructions. Add a short external board legend "Dashed line = first viewport • Content continues below". No code.
LAPTOP BOARD: create a large high-resolution PORTRAIT design board with FOUR LONG FULL-PAGE APP ARTBOARDS in a 2x2 arrangement, Home top-left, Experience top-right, Projects bottom-left, Contact bottom-right. Each represents a landscape laptop viewport whose main content extends vertically into a long capture, NOT a normal fixed-height laptop screenshot. Each app capture about 1100 logical pixels wide and 1400–1700 tall. Slim native title bar, compact left sidebar with Home, Experience, Projects, Contact; correct active destination. Sidebar stays pinned in use; draw it once and annotate outside "Sidebar stays fixed; main content scrolls". A dashed first viewport boundary about 650 logical pixels from each top, with meaningful content visibly continuing BELOW it. Main content uses clear full-width sections and stacked role/project cards, not many tiny columns. Keep portrait small. Contact capture shorter naturally. No physical devices or bottom mobile nav. Ideally output at least 3000px high for legibility. Footer "LAPTOP / LONG PAGE CONCEPTS / 07".

## web

Use case: ui-mockup. Revise the supplied four-page CV board into LONG SCROLLING PAGE DESIGNS, design only. The user likes this restrained gaming style but says every page is crammed into a single screen. Preserve the visual identity and create breathing room with real below-the-fold sections. Do NOT squeeze complete content into a single viewport. Do NOT draw exaggerated tall phone hardware. These are full-page design artboards, like long screenshots, not interactive prototypes.

STYLE INVARIANTS: deep navy #14151F, matte #1A1B29 panels, pale blue #C0CAF5 text, soft cyan #7DCFFF and lavender #BB9AF7; tiny cut panel corners, short cyan top-edge accents, simple game-menu selection markers, readable geometric headings and small mono labels. Existing Terminal Gremlin logo small in header. Use same actual portrait from image 2, preserving identity, face, hair, glasses, clothing and natural appearance. Keep name Chheng Lydiya and username c-lydia. No heavy glow, gamified levels, charts, robots, fake achievements, artificial statistics or giant decorations.

CRITICAL SCROLL DESIGN:
Each of the four page designs must have a substantial FIRST VIEWPORT followed by a visibly continuing SECOND CONTENT AREA. A thin dashed cyan horizontal guide labeled "FIRST SCREEN ENDS" is an EXTERNAL DESIGN ANNOTATION, not app UI. Put it roughly halfway down Home, Experience and Projects, marking the initial viewport boundary; content continues below. The first card of the next section should be visibly cut by that boundary, inviting scroll. Use a slim right scroll indicator with its thumb near the top. No "scroll" buttons, no nested scrolling cards. Content determines length; Contact can be shorter. Full-page captures do not stretch text or panels. Header/navigation remains fixed during real use; annotate this OUTSIDE the app, not as developer text inside product UI. Bottom navigation if present is shown once at the bottom of the full-page capture as a reference, with an external note that it stays pinned to the viewport in the actual design.

EXACT PAGE CONTENT:
HOME:
Top portrait/profile row Chheng Lydiya / Engineering student / Cambodia. Main heading "Small ideas." then "Working systems." in lavender. Intro "Building across software, hardware and robotics." Buttons View projects and Contact.
A short "About me" section: "I'm Lydiya, an engineering student in Cambodia. I build across software, hardware, and the spaces where they meet."
FIRST VIEWPORT ends near the start of Education, leaving most useful content below.
Education panel: "Institute of Technology of Cambodia"; "Telecommunication & Network Engineering".
Then "Technical toolkit" with THREE category rows or panels: "Programming" with C / C++, Python, Dart; "Robotics & embedded" with ROS 2, micro-ROS, Embedded systems; "Tools" with Linux, Docker, Flutter.
Then "From the lab" section with two compact link panels "SAAT R&D Center" / "Edge engineering and AI pipelines", "DCLab / Robocon" / "Robot control and member training". Small "Explore experience →" link. Final restrained CTA "See what I've built" / View projects.
Home is roughly two screenfuls, not a tiny summary card.

EXPERIENCE:
Page label 02 / EXPERIENCE, title "Learning by building.", short intro "Engineering practice across edge systems and robotics."
First large role card "SAAT R&D Center" / INTERNSHIP / "Edge engineering". Description "Jetson infrastructure, AI pipelines and middleware." Three clearly separated contribution rows: "Infrastructure & firmware" / "Jetson setup and GPU processing pipelines"; "Pipeline testing" / "Testing camera and AI integration"; "Middleware" / "Connecting hardware and web software". Technology chips Jetson, Linux, AI.
FIRST SCREEN ends around the transition to the second role card, so the lower role is clearly below the fold.
Second role "DCLab / Robocon" / ROBOTICS / "Control systems". Description "Building robot control systems and helping new members learn." Three concise rows: "Omni robot" / "Semi-autonomous control"; "Swerve robot" / "Robot control platform"; "Training & mentoring" / "Python, ROS 2 and microcontrollers". Technology chips ROS 2, C++, Python.
Finally "Related projects" compact links ESP-ROS2 and ByteLab with arrows. No invented dates or metrics.

PROJECTS:
Label 03 / PROJECTS, title "Ideas made tangible.", short intro "A selection of apps, embedded systems and robotics work."
Filter tabs All / Apps / Embedded / Robotics.
Use THREE ROOMY VERTICALLY STACKED project panels rather than squeezing three little tiles into one viewport. Each has category icon, title, short description, stack and a GitHub link. Wide desktop panels can divide into icon/title column and details column.
01 ByteLab / APP: "Flutter desktop app for firmware development." Stack Flutter / Dart. Link "View on GitHub ↗".
02 SmartDB / EMBEDDED: "Electrical fault monitoring and automatic cutoff." Details "Signal analysis, fault detection and a mobile interface." Stack Embedded / AI. Link "View on GitHub ↗".
03 ESP-ROS2 / ROBOTICS: "A micro-ROS robot with sensor integration." Details "IMU and ultrasonic sensing with UDP communication." Stack micro-ROS / C / UDP. Link "View on GitHub ↗".
FIRST SCREEN ends between ByteLab and SmartDB or partway into SmartDB. ESP-ROS2 is below fold.
Bottom small "More experiments" / "Explore GitHub / c-lydia ↗". No fake project screenshots. Use clean simple category icons.

CONTACT:
Label 04 / CONTACT, title "Let's build something.", short intro "Have a project or an opportunity? Let's connect."
Portrait/profile panel Chheng Lydiya / Engineering student / Cambodia, comfortable size.
Primary action Email / Send a message with envelope icon, no invented email address.
Then a separate "Find me online" section with roomy links GitHub / c-lydia, Portfolio / Visit my website, Docker Hub / clydia.
Initial viewport guide near the first online link, with remaining links below fold. Natural page about one and a half screenfuls, SHORTER than the other pages. Do not pad it with pointless cards, forms or repeated sections.
Footer CODE · HARDWARE · CURIOSITY, subtle Back to top link.

All four pages need proper individual active destination states, exactly Home, Experience, Projects, Contact. Keep real content within panels and legible. The board must clearly communicate scrolling and longer content. Product UI contains no implementation instructions. Add a short external board legend "Dashed line = first viewport • Content continues below". No code.
WEB BOARD: create a large high-resolution PORTRAIT design board containing FOUR LONG FULL-PAGE WEBSITE ARTBOARDS in a 2x2 arrangement, Home top-left, Experience top-right, Projects bottom-left, Contact bottom-right. Each about 1100 logical pixels wide and 1400–1700 tall; these are full-page scrolling captures of desktop websites, not a fixed viewport. Minimal browser chrome at top with cv.example placeholder address. Horizontal top nav logo + Home, Experience, Projects, Contact, correct active destination, NO sidebar. Each initial viewport boundary dashed about 650 logical pixels down, with significant sections continuing below. Static browser capture shows navigation once at top; external note "Top navigation stays fixed while the page scrolls". Broad readable content area and stacked project and experience panels. Hero text left, small portrait right where relevant; all below-fold content full width. Contact shorter than other pages. Ideally output at least 3000px high. Footer "WEB / LONG PAGE CONCEPTS / 07".

