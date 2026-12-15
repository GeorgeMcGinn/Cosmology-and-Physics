# Can Archer See The Sun From Risa?

***By George McGinn***
***Copyright © 2025 George McGinn - All rights reserved***
<br>
In the Star Trek: Enterprise episode "Two Days and Two Nights" (Season 1, Episode 25), Captain Jonathan Archer visits the pleasure planet Risa for shore leave. During his stay, he meets an alien woman named Keyla, who is a Tandaran agent but is hiding her true identity from him. In a scene where they are talking on a balcony, Archer points out Earth's star (the Sun, Sol) in the night sky to her using a telescope, sharing a moment of connection over their respective homeworlds.

The question is: would Archer actually be able to see Sol from Risa, about 90 light years away?

---

## Analysis of the Sun's (Sol's) Visibility

Sol's apparent magnitude at a distance of about 90 light years is approximately 7.03. Apparent magnitude is the brightness scale astronomers use to measure how bright objects appear in the night sky—the lower the number, the brighter the object. For reference, the brightest star in our night sky, Sirius, has an apparent magnitude of -1.46, while the faintest stars visible to the naked eye under perfect conditions are around magnitude +6.0 to +6.5 without magnification.

A magnitude of 7.03 is slightly fainter than this limit, meaning Sol would be at the very edge or just beyond naked-eye visibility for most humans under typical conditions. Think of it like trying to see a distant candle that's just slightly too far away to spot without help.

Sol at 90 light-years would be invisible to the naked eye, necessitating telescopic aid. This contrasts with closer stars like Vulcan's 40 Eridani A (16 light-years from Earth, magnitude +4.4), which would be visible without optical assistance from Earth[[9]](#ref9).

Risa is depicted as a lush, tropical pleasure planet with advanced climate control. However, the episode shows two bright moons in its sky, which would increase background brightness and further reduce Sol’s visibility. Under these moonlit conditions, Sol at magnitude 7.03 would be completely invisible to the naked eye, regardless of eyesight quality or viewing technique. The moonlight makes Archer's use of a telescope not just helpful, but absolutely essential for viewing such a faint object.

As a starship captain, Archer would know the precise location of Sol in the sky from Risa's coordinates. Pointing it out to Keyla would be feasible if he had a reference for its position, perhaps aided by a portable device or his own navigational expertise. In the episode, he seems to confidently identify the star, suggesting he has this knowledge.

Given Risa's distance of approximately 90 light-years from Earth[[1]](#ref1), we can calculate Sol's apparent magnitude from that location. As demonstrated in my calculations below (and in the Python code), Sol would appear at magnitude 7.03. For context, Proxima Centauri—much closer at 4.2 light-years—has an apparent magnitude of +11.1, requiring telescopic aid to observe.

At interstellar distances, stars appear as unresolved points even with advanced optics. However, distinguishing Sol from nearby stars would require precise celestial coordinates and filtering to isolate its spectral signature[[5]](#ref5). This aligns with Archer guiding Keyla to "look just below (the blue star)" to locate Sol[[7]](#ref7), implying the telescope's optics included navigation aids or spectral filters.

---

## Let's Do The Math

To calculate Sol's apparent magnitude from 90 light years away, we start with its known properties: Sol's absolute magnitude (M_v) is approximately +4.83, and its apparent magnitude from Earth (m_v) is -26.74 at a distance of 1 AU (approximately 1.581 × 10⁻⁵ light years). We need the apparent magnitude at 90 light years.

To understand what we're calculating: absolute magnitude is how bright a star would appear if viewed from a standard distance of 10 parsecs (about 32.6 light years). This lets astronomers compare the intrinsic brightness of different stars. Sol has an absolute magnitude of +4.83, making it a fairly average star in terms of brightness.

The magnitude-distance formula is: $m_v = M_v + 5 \log_{10}(d) - 5$, where $d$ is the distance in parsecs. 

First, convert 90 light years to parsecs (1 light year ≈ 0.3066 parsecs): $90 \times 0.3066 \approx 27.594 \text{ parsecs}$

Now, apply the formula:

$m_v = 4.83 + 5 \log_{10}(27.594) - 5$

Calculate: $\log_{10}(27.594) \approx 1.4407$
Then:
$5 \times 1.4407 \approx 7.2035$
$m_v = 4.83 + 7.2035 - 5 \approx 7.0335$

Thus, Sol's apparent magnitude from 90 light years away is approximately 7.03.

This makes sense, as Sol would appear much fainter at such a distance, comparable to a dim star that would be at the threshold of naked-eye visibility under good conditions, making a telescope necessary for clear observation. To put this in perspective, each increase of 1 in magnitude represents a decrease in brightness by a factor of about 2.512. So a magnitude 7 star is about 2.5 times dimmer than a magnitude 6 star (the typical limit of human vision).

---

## The Actual Scene

In the series, the exchange between Archer and Keyla for this scene is[[10]](#ref10):

```text
(He gestures to her to look through the telescope.)
KEYLA: What am I looking for?
ARCHER: See the bright blue star at the top?
KEYLA: Is that your sun?
ARCHER: No, look just below it. See that dim yellow pinpoint?
KEYLA: That's your home?
ARCHER: Ninety light years away.
```

This dialogue is scientifically accurate in several ways:

1. Archer uses a telescope, which would be necessary to see a magnitude 7.03 object
2. He describes it as a "dim yellow pinpoint," consistent with Sol's spectral class (G-type, yellow) and apparent magnitude
3. He uses a brighter star as a reference point, which is good astronomical practice for locating faint objects
4. He correctly states the distance as 90 light years

---

## Scientific Accuracy and Production Context

### André Bormanis' Role as Science Consultant

As *Enterprise*'s science advisor[[2]](#ref2), [[3]](#ref3), André Bormanis ensured scientific plausibility in episodes. With a Master's degree in Science and a background in astronomy, Bormanis brought considerable expertise to the show. His book *Star Trek: Science Logs* (1998) emphasizes reconciling *Star Trek*'s fictional technology with real physics[[3]](#ref3), [[6]](#ref6). While the telescope scene isn't explicitly analyzed in available sources, Bormanis' involvement suggests the science was vetted by an expert.

### Telescope in the Episode

In the episode, Archer uses a telescope on his balcony to find and show Keyla Sol. At magnitude 7.03, Sol would be easily visible with even basic optical enhancement, making the scene scientifically plausible. Even a small amateur telescope with a 60mm aperture can typically show stars to magnitude 11 or 12, making Sol at magnitude 7.03 readily visible through Archer's instrument.

The telescope prop used in the episode resembles a terrestrial refractor, likely due to production budget limitations[[7]](#ref7). While *Star Trek* often depicts advanced sensors, the choice of a simple optical telescope emphasizes Archer's personal connection to Earth and the "human" aspect of exploration in *Enterprise*'s pre-Federation era[[1]](#ref1), [[4]](#ref4).

Symbolically, the telescope serves as a metaphor for humanity's early steps into space, contrasting with the handheld scanners and holographic displays of later series. Captain Archer, commanding Earth's first warp 5 starship, represents a bridge between our present-day space exploration and the advanced future of Star Trek. His use of a traditional telescope rather than some exotic sensor array reflects this transitional position in the Trek timeline.


### Canonical Distance

While Risa's distance from Earth is specified in the episode as about 90 light years (as Archer tells Keyla), this is supported by several canon and reference sources, including Memory Alpha, which lists Risa as approximately 93 light years from the Sol system[[4]](#ref4). Both figures are consistent with the mathematical analysis presented above.

In the Star Trek universe, Risa is located in the Beta Quadrant, which is consistent with a distance of about 90 light years from Earth. For context, the Alpha and Beta Quadrants contain most of the major powers in the Star Trek universe, including the United Federation of Planets, the Klingon Empire, and the Romulan Star Empire, while more distant locations like the Delta Quadrant (where Voyager was stranded) are tens of thousands of light years away.

### Narrative Purpose vs. Scientific Detail

The episode's script prioritizes emotional resonance (Archer's homesickness) over technical exposition. However, the use of a telescope aligns with *Star Trek*'s tradition of blending real science with storytelling, as seen in:

- **TNG's "The Inner Light"**: Uses stellar cartography to depict a dying star.
- **Voyager's "Year of Hell"**: Relies on redshift calculations to justify time distortions.

This balance of emotional storytelling with scientific accuracy is a hallmark of the Star Trek franchise. The moment when Archer shows Keyla his distant home serves both narrative purposes (revealing his vulnerability as a human far from home) and maintains scientific integrity (accurately depicting how one would view Sol from 90 light years away).

---

## Conclusion

In reality, Sol at an apparent magnitude of 7.03 from 90 light years away would be just beyond the threshold of naked-eye visibility for most humans under typical conditions. A telescope would be necessary to view it clearly, which is exactly what the episode depicts Archer using.

The science underpinning Archer's use of a telescope is consistent with real-world astronomy and *Star Trek*'s internal logic. The involvement of science advisor André Bormanis and the episode's adherence to stated distances (90–93 light-years) validate the scene's accuracy.

So, in the context of the episode, Archer pointing out Sol through a telescope is not only believable within the show's universe but also scientifically accurate based on our understanding of stellar apparent magnitudes and visibility at interstellar distances. Star Trek: Enterprise got the science right in this case—a pleasing discovery for both astronomers and Trek fans alike.

For those curious about exactly how bright our Sun (Sol) would appear from various distances, the program below allows you to calculate the apparent magnitude from any distance, helping you understand just how far you could travel and still see our home star.

---

## Program Code

Below is the Python script I wrote to do the star apparent magnitude calculations. It can accept args so if you want to, you can use it for other stars and other distances from our Sun. 

The program also will determine if a telescope is needed and calculate the size/type of telescope that would be needed.

This source, along with a version written in C and QB64 can be found on my GitHub (https://github.com/GeorgeMcGinn/Apparent-Magnitude) along with this and other articles.


Make sure the following libraries are installed:

```python
#!/usr/bin/env python3
"""
apparentMagnitude.py - Calculate the apparent magnitude of a star from a given distance

This program implements the magnitude-distance formula:
   m_v = M_v + 5 * log10(d) - 5

Where:
  - m_v is the apparent magnitude (what we're calculating)
  - M_v is the absolute magnitude of the star
  - d is the distance in parsecs

Usage:
  python apparentMagnitude.py [--distance DISTANCE] [--magnitude MAGNITUDE]

Examples:
  python apparentMagnitude.py                      - Uses default values (Sun at 90 light years)
  python apparentMagnitude.py --distance 100       - Calculates for 100 light years with default M_v
  python apparentMagnitude.py -d 50 -m 4.83        - Calculates for 50 light years with M_v = 4.83
"""

import argparse
import math

# Constants
LIGHT_YEAR_TO_PARSEC = 0.3066  # Conversion factor from light years to parsecs
HUMAN_EYE_LIMIT = 6.5          # Upper magnitude limit for human eye under ideal conditions
HUMAN_PUPIL_DIAMETER = 7       # Dark-adapted human pupil diameter in millimeters

def calculate_apparent_magnitude(distance_light_years, absolute_magnitude):
    """
    Calculate the apparent magnitude of a star using the distance-magnitude formula.
    
    Args:
        distance_light_years (float): Distance to the star in light years
        absolute_magnitude (float): Absolute magnitude of the star
        
    Returns:
        tuple: A tuple containing:
            - distance_parsecs (float): The distance converted to parsecs
            - log_term (float): The logarithm term from the formula
            - apparent_magnitude (float): The calculated apparent magnitude
    """
    # Convert distance from light years to parsecs
    distance_parsecs = distance_light_years * LIGHT_YEAR_TO_PARSEC
    
    # Calculate the logarithm term
    log_term = math.log10(distance_parsecs)
    
    # Calculate apparent magnitude using the formula: m_v = M_v + 5 * log10(d) - 5
    apparent_magnitude = absolute_magnitude + 5.0 * log_term - 5.0
    
    return distance_parsecs, log_term, apparent_magnitude

def calculate_minimum_telescope_diameter(apparent_magnitude):
    """
    Calculate the minimum telescope diameter needed to see a star of given magnitude.
    
    Uses the formula: D = 7 * 10^((m - 6.5)/5)
    Where D is diameter in mm, m is apparent magnitude
    
    Args:
        apparent_magnitude (float): The apparent magnitude of the star
        
    Returns:
        float: Minimum telescope diameter in millimeters
    """
    if apparent_magnitude <= HUMAN_EYE_LIMIT:
        return 0  # Visible to naked eye
    
    # Formula: m_limit = 6.5 + 5 * log10(D/7)
    # Rearranged: D = 7 * 10^((m - 6.5)/5)
    diameter_mm = HUMAN_PUPIL_DIAMETER * (10 ** ((apparent_magnitude - HUMAN_EYE_LIMIT) / 5))
    
    return diameter_mm

def get_telescope_recommendation(diameter_mm):
    """
    Provide practical telescope recommendations based on calculated minimum diameter.
    
    Args:
        diameter_mm (float): Minimum theoretical diameter in millimeters
        
    Returns:
        tuple: (practical_size, description)
    """
    if diameter_mm == 0:
        return 0, "No telescope needed - visible to naked eye"
    elif diameter_mm <= 25:
        return 50, "Small telescope or large binoculars (50-60mm) - theoretical minimum very small"
    elif diameter_mm <= 50:
        return 60, "Small telescope (60-80mm)"
    elif diameter_mm <= 100:
        return 114, "Medium telescope (100-114mm)"
    elif diameter_mm <= 200:
        return 200, "Large amateur telescope (150-200mm)"
    else:
        return int(diameter_mm + 50), f"Very large telescope ({int(diameter_mm)}mm+)"

def display_results(distance_light_years, absolute_magnitude):
    """
    Calculate and display the step-by-step results of the apparent magnitude calculation.
    
    Args:
        distance_light_years (float): Distance to the star in light years
        absolute_magnitude (float): Absolute magnitude of the star
    """
    # Perform calculation
    distance_parsecs, log_term, apparent_magnitude = calculate_apparent_magnitude(
        distance_light_years, absolute_magnitude
    )
    
    # Calculate telescope requirements
    min_diameter = calculate_minimum_telescope_diameter(apparent_magnitude)
    practical_size, telescope_desc = get_telescope_recommendation(min_diameter)
    
    # Display the calculation step by step
    print("--------------------------------------------------------------")
    print(f"Calculating apparent magnitude for a star at {distance_light_years:.2f} light years")
    print("--------------------------------------------------------------")
    print(f"1. Convert distance to parsecs: {distance_light_years:.2f} × {LIGHT_YEAR_TO_PARSEC:.4f} = {distance_parsecs:.4f} parsecs")
    print(f"2. Calculate log10({distance_parsecs:.4f}) = {log_term:.4f}")
    print(f"3. Apply formula: m_v = M_v + 5 × log10(d) - 5")
    print(f"   m_v = {absolute_magnitude:.2f} + 5 × {log_term:.4f} - 5")
    print(f"   m_v = {absolute_magnitude:.2f} + {5.0 * log_term:.4f} - 5")
    print(f"   m_v = {apparent_magnitude:.4f}")
    print("\nResults:")
    print(f"- Star's absolute magnitude (M_v): {absolute_magnitude:.2f}")
    print(f"- Distance: {distance_light_years:.2f} light years ({distance_parsecs:.4f} parsecs)")
    print(f"- Apparent magnitude (m_v): {apparent_magnitude:.4f}")
    
    # Visibility assessment
    print("\nVisibility to human eye:")
    if apparent_magnitude <= HUMAN_EYE_LIMIT:
        print(f"✓ The star would be visible to the human eye under ideal conditions.")
        print(f"  (Human eye can typically see stars with magnitude up to +{HUMAN_EYE_LIMIT:.1f})")
    else:
        print(f"✗ The star would NOT be visible to the naked human eye.")
        print(f"  (Human eye can typically see stars with magnitude up to +{HUMAN_EYE_LIMIT:.1f})")
        print(f"  A telescope would be needed to observe this star.")
    
    # Telescope requirements
    print("\nTelescope requirements:")
    if min_diameter == 0:
        print("• No telescope needed - visible to naked eye under dark skies")
    else:
        print(f"• Theoretical minimum aperture: {min_diameter:.1f}mm")
        print(f"• Practical recommendation: {telescope_desc}")
        
        # Additional context for very faint stars
        if apparent_magnitude > 10:
            print(f"• Note: Magnitude {apparent_magnitude:.1f} is quite faint and may require")
            print(f"  excellent viewing conditions and experience to locate")
        
        # Examples of telescope types
        if practical_size <= 80:
            print("• Examples: Small refractor, maksutov-cassegrain, or large binoculars")
        elif practical_size <= 114:
            print("• Examples: Small to medium Newtonian, SCT, or refractor")
        elif practical_size <= 200:
            print("• Examples: Medium Newtonian reflector or Schmidt-Cassegrain")
        else:
            print("• Examples: Large Dobsonian reflector or professional equipment")

def main():
    """
    Parse command-line arguments and run the program.
    """
    # Set up argument parser
    parser = argparse.ArgumentParser(
        description="Calculate the apparent magnitude of a star from a given distance and telescope requirements.",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=__doc__.split("\n\n")[2]  # Use the examples section from the module docstring
    )
    
    # Add command-line arguments
    parser.add_argument("-d", "--distance", type=float, default=90.0,
                        help="Distance to the star in light years (default: 90.0)")
    parser.add_argument("-m", "--magnitude", type=float, default=4.83,
                        help="Absolute magnitude of the star (default: 4.83 for the Sun)")
    
    # Parse arguments
    args = parser.parse_args()
    
    # Validate inputs
    if args.distance <= 0:
        parser.error("Distance must be a positive number")
    
    # Display results
    display_results(args.distance, args.magnitude)

if __name__ == "__main__":
    main()
```

### Results

```text
python3 apparentMagnitude.py
--------------------------------------------------------------
Calculating apparent magnitude for a star at 90.00 light years
--------------------------------------------------------------
1. Convert distance to parsecs: 90.00 × 0.3066 = 27.5940 parsecs
2. Calculate log10(27.5940) = 1.4408
3. Apply formula: m_v = M_v + 5 × log10(d) - 5
   m_v = 4.83 + 5 × 1.4408 - 5
   m_v = 4.83 + 7.2041 - 5
   m_v = 7.0341

Results:
- Star's absolute magnitude (M_v): 4.83
- Distance: 90.00 light years (27.5940 parsecs)
- Apparent magnitude (m_v): 7.0341

Visibility to human eye:
✗ The star would NOT be visible to the naked human eye.
  (Human eye can typically see stars with magnitude up to +6.5)
  A telescope would be needed to observe this star.

Telescope requirements:
• Theoretical minimum aperture: 9.0mm
• Practical recommendation: Small telescope or large binoculars (50-60mm) - theoretical minimum very small
• Examples: Small refractor, maksutov-cassegrain, or large binoculars
```

These results confirm our conclusion: from 90 light years, our Sun would have an apparent magnitude of approximately 7.03, making it just beyond naked-eye visibility but easily seen with a telescope—exactly as portrayed in the Star Trek: Enterprise episode.

Below is the run showing the results from the example of a star at 16 light years with an absolute magnitude of 4.4, similar to Vulcan's star (40 Eridani A):

```text
python3 apparentMagnitude.py -d 16 -m 4.4
--------------------------------------------------------------
Calculating apparent magnitude for a star at 16.00 light years
--------------------------------------------------------------
1. Convert distance to parsecs: 16.00 × 0.3066 = 4.9056 parsecs
2. Calculate log10(4.9056) = 0.6907
3. Apply formula: m_v = M_v + 5 × log10(d) - 5
   m_v = 4.40 + 5 × 0.6907 - 5
   m_v = 4.40 + 3.4535 - 5
   m_v = 2.8535

Results:
- Star's absolute magnitude (M_v): 4.40
- Distance: 16.00 light years (4.9056 parsecs)
- Apparent magnitude (m_v): 2.8535

Visibility to human eye:
✓ The star would be visible to the human eye under ideal conditions.
  (Human eye can typically see stars with magnitude up to +6.5)

Telescope requirements:
• No telescope needed - visible to naked eye under dark skies
```

### Explore Further

You can use this program to answer interesting questions like:

1. How far would you need to be from the Sun before it becomes invisible even with the Hubble Space Telescope (which can see objects to about magnitude 31.5)?
2. From which known exoplanets would our Sun be visible to the naked eye?
3. How would Vulcan's star (40 Eridani A) appear from Earth compared to how Earth's Sun appears from Vulcan? (See above)

<div style="text-align: center">⁂</div>

---

## Sources:

<a id="ref1"></a>[1] Two Days and Two Nights (episode) - Memory Alpha - Fandom https://memory-alpha.fandom.com/wiki/Two_Days_and_Two_Nights_(episode)<br>
<a id="ref2"></a>[2] André Bormanis - Wikipedia https://en.wikipedia.org/wiki/Andr%C3%A9_Bormanis<br>
<a id="ref3"></a>[3] Science Logs | Book by Andre Bormanis - Simon & Schuster https://www.simonandschuster.com/books/Science-Logs/Andre-Bormanis/Star-Trek/9780671009977<br>
<a id="ref4"></a>[4] Risa | Memory Alpha - Fandom https://memory-alpha.fandom.com/wiki/Risa<br>
<a id="ref5"></a>[5] Telescope | Memory Alpha - Fandom https://memory-alpha.fandom.com/wiki/Telescope<br>
<a id="ref6"></a>[6] Star Trek Science Logs | Memory Alpha | Fandom https://memory-alpha.fandom.com/wiki/Star_Trek_Science_Logs<br>
<a id="ref7"></a>[7] "Star Trek: Enterprise" Two Days and Two Nights (TV Episode 2002) https://www.imdb.com/title/tt0572262/<br>
<a id="ref8"></a>[8] Risa: Star Trek's Pleasure Planet, Explained https://gamerant.com/risa-star-treks-pleasure-planet-explained/<br>
<a id="ref9"></a>[9] 40 Eridani (Wikipedia) https://en.wikipedia.org/wiki/40_Eridani<br>
<a id="ref10"></a>[10] Script - 2 Days and 2 Nights: "http://www.chakoteya.net/Enterprise/25.htm"


---

## Other Resources:

* Desert Crossing - Wikipedia https://en.wikipedia.org/wiki/Desert_Crossing
* Retro TV Review: Star Trek Enterprise Season One Episode Twenty ... https://latetothegame.blog/2021/06/18/retro-tv-review-star-trek-enterprise-season-one-episode-twenty-four-two-days-and-two-nights/
* Risa: Star Trek's Pleasure Planet, Explained - Game Rant https://gamerant.com/risa-star-treks-pleasure-planet-explained/
* [PDF] Star Trek https://xaeyr.typepad.com/files/franchise-star-trek-tng-technical-manual1.pdf
* Two Days and Two Nights - Wikipedia https://en.wikipedia.org/wiki/Two_Days_and_Two_Nights
* Memory Alpha files by production (ENT: Two Days and Two Nights) https://memory-alpha.fandom.com/wiki/Category:Memory_Alpha_files_by_production_(ENT:_Two_Days_and_Two_Nights)
* Star Trek: Renaissance Technical Manual https://www.st-minutiae.com/stories/renaissance/tm/index.html
* Two Days and Two Nights | Memory Beta, non-canon Star Trek Wiki https://memory-beta.fandom.com/wiki/Two_Days_and_Two_Nights
* Star Trek: The Next Generation Technical Manual - Memory Alpha https://memory-alpha.fandom.com/wiki/Star_Trek:_The_Next_Generation_Technical_Manual
* Full text of "TNG Tech Manual" - Internet Archive https://archive.org/stream/TNGTechManual/TNG%20Tech%20Manual_djvu.txt
* Star Trek: Enterprise: Two Days and Two Nights https://headhuntersholosuite.fandom.com/wiki/Star_Trek:_Enterprise:_Two_Days_and_Two_Nights
* Star Trek: Enterprise – Two Days and Two Nights (Review) https://them0vieblog.com/2015/02/03/star-trek-enterprise-two-days-and-two-nights-review/
* "Star Trek: Enterprise" Fallen Hero (TV Episode 2002) - IMDb https://www.imdb.com/title/tt0572208/
* 'Two Days and Two Nights' and What Happens on Risa... - Star Trek https://www.startrek.com/news/what-happens-on-risa-vacations
* 2002 (production) | Memory Alpha - Fandom https://memory-alpha.fandom.com/wiki/2002_(production)
* "Two Days and Two Nights" | Star Trek: Enterprise - Jammer's Reviews https://www.jammersreviews.com/st-ent/s1/twodays.php
* "Two Days and Two Nights" - Shore leave shenanigans : r/enterprise https://www.reddit.com/r/enterprise/comments/1gjkbgi/two_days_and_two_nights_shore_leave_shenanigans/
* A Look at Two Days and Two Nights (Enterprise) - YouTube https://www.youtube.com/watch?v=8Zi8ZdWKj6k
* Star Trek: Enterprise | Memory Alpha - Fandom https://memory-alpha.fandom.com/wiki/Star_Trek:_Enterprise
* 24: Two Days and Two Nights – Star Trek Enterprise Season 1 ... https://trekintime.show/episodes/24-two-days-and-two-nights-star-trek-enterprise-season-1-episode-25/
* Star Trek: Enterprise S1 E25 "Two Days and Two Nights" Review https://www.youtube.com/watch?v=O7WnkOgcOTQ
* Star Trek History: Two Days and Two Nights https://www.startrek.com/videos/star-trek-history-two-days-and-two-nights
* 40 Eridani A https://memory-alpha.fandom.com/wiki/40_Eridani_A_I

Copyright © 2025 George McGinn - All rights reserved.