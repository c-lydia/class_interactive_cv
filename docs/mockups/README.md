# Flutter CV — long-page design concepts

Design only: these PNGs are static full-page mockups, not an interactive prototype. No application code was added or changed.

Each board includes **Home, Experience, Projects and Contact**, with content extending beyond the initial viewport.

- [Android — all four long pages](flutter-cv-android-scroll-pages-v7.png)
- [Laptop app — all four long pages](flutter-cv-laptop-scroll-pages-v7.png)
- [Web — all four long pages](flutter-cv-web-scroll-pages-v7.png)

## Reading the boards

The dashed **FIRST SCREEN ENDS** line is a design annotation. It shows the initial visible area; the content beneath it is reached by scrolling. The line and notes are not intended to appear in the application.

These are long captures, not unusually tall devices. Header/navigation placement is illustrated once per capture. In the intended interaction:

- Android: the page body scrolls while bottom navigation stays fixed.
- Laptop: the main content scrolls while the sidebar stays fixed.
- Web: the document scrolls while top navigation stays fixed.
- Each page scrolls vertically as one continuous layout. Cards do not have independent scroll areas.
- Page length follows content. Contact stays shorter; there is no forced minimum scroll distance.
- Preserve each page's scroll position when switching destinations. Returning to a page should not unexpectedly jump to the top.

## Page content

| Page | First screen | Below the fold |
| --- | --- | --- |
| Home | Profile, introduction, project/contact actions, About me | Education, grouped toolkit, lab experience links, projects link |
| Experience | Introduction and SAAT R&D Center contributions | DCLab role, mentoring, related projects |
| Projects | Introduction, filters, ByteLab | SmartDB, ESP-ROS2, GitHub link |
| Contact | Introduction, profile, email action | GitHub, portfolio and Docker Hub links |

The exact fold varies with viewport size and text scaling. Keep content alignment consistent when scrolling and reserve safe space for fixed navigation.

## Reference and scope

Visual identity follows the [existing portfolio](https://chheng-lydiya-portfolio.vercel.app): deep navy, soft cyan/lavender, the original portrait and Terminal Gremlin branding. Gaming influence stays subtle: panel corners, selection markers and small typographic labels.

The email destination remains unspecified. Generated typography, icons and portrait rendering are illustrative; eventual implementation should use original assets and verified copy.

Generated with the built-in image generation tool. [Exact generation prompts](generation-prompts-v7.md). Superseded compact boards were removed from this folder.

