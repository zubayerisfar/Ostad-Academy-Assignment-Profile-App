# Profile App

A Flutter profile application displaying personal information, education, skills, and social media links with theme-aware design.

## Features

- Profile card with avatar, name, and bio section
- Info tiles displaying location, education, and skills with custom background colors
- Social media buttons with labels (Facebook, GitHub, Email)
- Dynamic subtitle text with text wrapping and ellipsis for long content
- Theme detection for dark and light mode support
- Responsive layout with scrollable content for landscape orientation
- Custom icon styling with centered positioning
- Color-coded info sections with icon backgrounds matching title colors

## Problems Faced and Solutions

### Icon Alignment Issue

**Problem:** Location pin icon and other icons in the info tiles were positioned off-center within their containers.

**Solution:** Wrapped the FaIcon widget with a Center widget inside the icon container. This ensures icons are centered both horizontally and vertically.

### Social Button Labels Not Visible

**Problem:** The semanticLabel property only provides accessibility descriptions to screen readers but doesn't display visible text on the UI.

**Solution:** Restructured the SocialButton widget to use a Column layout with the circular icon container on top and the label text below it outside the container.

### Subtitle Text Overflow

**Problem:** Long subtitle text in info tiles caused pixel overflow errors and went off-screen in both orientations.

**Solution:** Wrapped the subtitle Column in a Flexible widget to constrain the width. Added maxLines: 2 and TextOverflow.ellipsis to handle overflow gracefully by showing ellipsis when text exceeds available space.

### Responsive Design in Landscape

**Problem:** The app layout broke in landscape orientation with content being cut off or overlapping.

**Solution:** Added SingleChildScrollView to the main Column body to make content scrollable. Adjusted spacing and avatar size to be more compact. Avatar radius remains at 60 for portrait but can be reduced for landscape if needed using OrientationBuilder.

### Theme-Aware Colors

**Problem:** Subtitle text color was fixed and not adapting to dark or light theme, causing readability issues.

**Solution:** Used Theme.of(context).brightness to detect the current theme and dynamically set subtitle color to white70 in dark mode and black87 in light mode.

## Technical Details

- Uses FontAwesome icons via font_awesome_flutter package
- Custom InfoTile widget for reusable info sections
- Custom SocialButton widget with icon and label
- Theme integration for automatic dark/light mode support
- Flexible layout with responsive constraints
