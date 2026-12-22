import json, requests, time, sys
from pathlib import Path
from urllib.parse import quote

# Generator: "Unsung inventors" (Inventions & Tech hub, Inventors side), frozen batch.
# Writes assets/tech/unsung_inventors.json (run from the project root).
#
# n=name, inv=invention used every day, cc=ISO2 country code(s) ("/"-joined when several),
# yr=lifespan (None if undocumented, the app then shows a localized note), fa=fact.
# Portrait fetched from Wikipedia by the generator (im).
#
# Content in ENGLISH, no em/en dash as a separator in the fact text.
# Angle: "you use their invention every day without knowing their name".
# Women go to "Women inventors"; famous names go to "Legendary inventors".
# Excluded as unverified: Friedhelm Hillebrand (SMS 160 characters), Jaap Haartsen (Bluetooth).

HEADERS = {"User-Agent": "DailyFactsApp/1.0 (https://powksy.com/daily-facts)"}

# Wikipedia titles when the display name is ambiguous (E. A. Johnson has no article: no portrait).
WIKI_EN = {
    "John O'Sullivan": "John O'Sullivan (engineer)",
    "Chris Messina": "Chris Messina (open-source advocate)",
    "Alexander Bain": "Alexander Bain (inventor)",
    "Mohamed Atalla": "Mohamed M. Atalla",
}

records = [
    {"n": "Norman Joseph Woodland", "inv": "Barcode", "cc": "US", "yr": "1921-2012",
     "fa": "In the winter of 1948, sitting on a beach in Miami, Joseph Woodland drew lines in the sand with his fingers and realized that the dots and dashes of Morse code, which he had learned as a Boy Scout, could be stretched into thin and thick bars. He patented the idea in 1952, then sold the patent for just 15,000 dollars."},

    {"n": "George Laurer", "inv": "Universal Product Code (UPC)", "cc": "US", "yr": "1925-2019",
     "fa": "At IBM, engineer George Laurer was asked to develop a circular, bull's-eye barcode. He found that round codes smudged on high-speed printing presses, and designed the rectangular pattern of stripes instead. Adopted in 1973, it's on almost every product in a supermarket. It was never patented, so he never earned royalties from it."},

    {"n": "John O'Sullivan", "inv": "Key Wi-Fi technology", "cc": "AU", "yr": None,
     "fa": "Australian radio astronomer John O'Sullivan was trying to detect faint radio signals from space. In the early 1990s, he led a CSIRO team that turned the same signal-processing ideas into a way of sending data wirelessly indoors without echoes scrambling it. Their patent became central to Wi-Fi, and by 2012 it had earned CSIRO over 430 million dollars in licenses."},

    {"n": "Ajay Bhatt", "inv": "USB", "cc": "IN/US", "yr": "1957-",
     "fa": "Frustrated by how hard it was to connect a printer to a computer, Intel engineer Ajay Bhatt led the development of USB in the 1990s. Intel made it royalty-free, so he earned nothing directly from the billions of devices using it. Intel later cast an actor as him in a TV ad presenting him as a rock star, which made the real, rather shy Bhatt briefly famous."},

    {"n": "Masahiro Hara", "inv": "QR code", "cc": "JP", "yr": "1957-",
     "fa": "In 1994, engineer Masahiro Hara of Denso Wave created the QR code to track car parts in Toyota factories, reportedly drawing inspiration from the black-and-white patterns of a Japanese board game. Denso kept the patent but chose never to enforce it, so anyone could use the code for free, which is how it ended up on menus and tickets worldwide."},

    {"n": "Shigetaka Kurita", "inv": "Emoji", "cc": "JP", "yr": "1972-",
     "fa": "In 1999, working at the Japanese phone company NTT Docomo, Shigetaka Kurita designed a set of 176 tiny pictograms for mobile phones, each drawn on a grid of just 12 by 12 pixels. They became the first widely used emoji. In 2016, New York's Museum of Modern Art added his original set to its collection."},

    {"n": "Karlheinz Brandenburg", "inv": "MP3", "cc": "DE", "yr": "1954-",
     "fa": "While developing the MP3 format at Germany's Fraunhofer Institute, Karlheinz Brandenburg kept testing it on Suzanne Vega's a cappella song \"Tom's Diner\", because early versions mangled her voice. By his own estimate, he listened to it more than 500 times. The song is now sometimes nicknamed \"the mother of the MP3\"."},

    {"n": "E. A. Johnson", "inv": "Touchscreen", "cc": "GB", "yr": None,
     "fa": "In 1965, Eric Arthur Johnson, an engineer at the Royal Radar Establishment in Malvern, England, published a two-page article describing a screen that could sense the touch of a finger. He designed it for air traffic controllers, decades before touchscreens reached our pockets."},

    {"n": "Larry Tesler", "inv": "Cut, copy and paste", "cc": "US", "yr": "1945-2020",
     "fa": "At Xerox PARC in the 1970s, computer scientist Larry Tesler helped build Gypsy, one of the first text editors to use cut, copy and paste. He hated software \"modes\", where the same key does different things depending on the situation, so much that his car's license plate read NO MODES. He later worked at Apple for 17 years."},

    {"n": "John Shepherd-Barron", "inv": "Cash machine", "cc": "GB", "yr": "1925-2010",
     "fa": "John Shepherd-Barron said he got the idea for a cash machine from chocolate vending machines. The first one opened at a Barclays branch in north London on June 27, 1967, and an actor from the sitcom On the Buses made the first withdrawal. Its credit is disputed: Scottish engineer James Goodfellow had patented a PIN-based system a year earlier."},

    {"n": "Scott Fahlman", "inv": "The smiley :-)", "cc": "US", "yr": "1948-",
     "fa": "In September 1982, on an online message board at Carnegie Mellon, a joke about a mercury spill in an elevator was taken seriously by some readers. Computer scientist Scott Fahlman suggested marking jokes with :-) so nobody would be confused again. The symbol spread to other universities within months."},

    {"n": "Nils Bohlin", "inv": "Three-point seat belt", "cc": "SE", "yr": "1920-2002",
     "fa": "Before joining Volvo, Nils Bohlin designed ejection systems for pilots at the aircraft maker Saab. In 1959, Volvo introduced his three-point seat belt, and the company chose to let other carmakers use the design for free. Volvo credits it with saving more than a million lives."},

    {"n": "Chris Messina", "inv": "The hashtag", "cc": "US", "yr": "1981-",
     "fa": "On August 23, 2007, designer Chris Messina tweeted a suggestion: use the # symbol to group conversations on Twitter. The company reportedly told him the idea was too nerdy to ever catch on. He never patented it, arguing it should be free for everyone, and the hashtag spread to nearly every social network."},

    {"n": "Ethan Zuckerman", "inv": "Pop-up ad", "cc": "US", "yr": "1973-",
     "fa": "In the 1990s, at the website host Tripod, Ethan Zuckerman wrote the code for the first pop-up ad, partly so that advertisers' banners wouldn't appear on pages they found embarrassing. In 2014, he publicly apologized for it, writing: \"I'm sorry. Our intentions were good.\""},

    {"n": "James Ritty", "inv": "Cash register", "cc": "US", "yr": "1836-1918",
     "fa": "Ohio saloon owner James Ritty suspected his bartenders of pocketing cash. On a steamship trip, he was fascinated by a device that counted the propeller's turns, and adapted the idea into a machine that recorded every sale. He patented it in 1879, then sold the business. Under new owners, it became the National Cash Register company."},

    {"n": "Luis von Ahn", "inv": "CAPTCHA and reCAPTCHA", "cc": "GT", "yr": "1978-",
     "fa": "Guatemalan computer scientist Luis von Ahn co-invented the CAPTCHA, the distorted text that proves you're human. He then had a cleverer idea, reCAPTCHA: show people words from old scanned books that computers couldn't read, so millions of users helped digitize books without realizing it. He later co-founded Duolingo."},

    {"n": "Nick Holonyak", "inv": "First visible LED", "cc": "US", "yr": "1928-2022",
     "fa": "On October 9, 1962, at General Electric, Nick Holonyak demonstrated the first semiconductor device to give off visible red light, while rivals were working on invisible infrared. Colleagues called it \"the magic one\". The red LEDs that later lit up calculators, clocks and indicator lights all descend from his work."},

    {"n": "Bob Metcalfe", "inv": "Ethernet", "cc": "US", "yr": "1946-",
     "fa": "In a memo dated May 22, 1973, at Xerox PARC, Bob Metcalfe sketched a network he called Ethernet, named after the \"luminiferous ether\" that physicists once believed carried light. In 1995, he predicted the internet would collapse the following year, promising to eat his words if he was wrong. He later blended a copy of his column and ate it."},

    {"n": "Ray Tomlinson", "inv": "Networked email and the @ sign", "cc": "US", "yr": "1941-2016",
     "fa": "In 1971, engineer Ray Tomlinson sent the first email between two computers sitting side by side. To separate the user's name from the machine's, he picked the @ sign, which he called \"the only preposition on the keyboard\". He never remembered what the first message said, guessing it was something like QWERTYUIOP."},

    {"n": "Gary Starkweather", "inv": "Laser printer", "cc": "US", "yr": "1938-2019",
     "fa": "When Gary Starkweather suggested using a laser to draw images for a Xerox copier, his boss reportedly called it a terrible idea. He transferred to Xerox's research center in Palo Alto in 1971, built the first laser printer within a year, and the product that came out of it, the Xerox 9700, went on to earn more than a billion dollars a year."},

    {"n": "Alexander Bain", "inv": "Fax machine", "cc": "GB", "yr": "1810-1877",
     "fa": "Scottish clockmaker Alexander Bain patented the electric clock in 1841, and in 1843 a device that could scan and reproduce images over wires: the ancestor of the fax machine, more than a century before offices adopted it. The famous physicist Charles Wheatstone even tried to block his patents, and failed."},

    {"n": "Douglas Engelbart", "inv": "Computer mouse", "cc": "US", "yr": "1925-2013",
     "fa": "Douglas Engelbart's team built the first computer mouse in the 1960s, a wooden block with two metal wheels. Nobody remembers who named it; as he said, it just looked like a mouse with a tail. Its patent expired before personal computers took off, so he earned almost nothing from it. Apple licensed it for around 40,000 dollars."},

    {"n": "Eugène Poubelle", "inv": "The household trash can", "cc": "FR", "yr": "1831-1907",
     "fa": "On November 24, 1883, Eugène Poubelle, prefect of the Seine, ordered Paris building owners to provide lidded containers for household waste, with separate bins for different kinds of rubbish. Landlords and ragpickers protested, but Parisians started calling the bins after him. To this day, \"poubelle\" is the French word for trash can."},

    {"n": "Arthur Wynne", "inv": "Crossword puzzle", "cc": "GB/US", "yr": "1871-1945",
     "fa": "On December 21, 1913, Liverpool-born journalist Arthur Wynne published a diamond-shaped \"Word-Cross\" puzzle in the Sunday edition of the New York World. A few weeks later, a typesetting error swapped the words to \"Cross-Word\", and that name stuck."},

    {"n": "Herman Hollerith", "inv": "Punched card tabulating machine", "cc": "US", "yr": "1860-1929",
     "fa": "Herman Hollerith reportedly got his idea from train conductors, who punched holes in tickets to record a passenger's features. His punched-card machines processed the 1890 U.S. census in far less time than the 1880 count had taken by hand. His company later merged into the firm that became IBM."},

    {"n": "Mohamed Atalla", "inv": "MOSFET transistor", "cc": "EG/US", "yr": "1924-2009",
     "fa": "Around 1959, at Bell Labs, Egyptian-born engineer Mohamed Atalla and his colleague Dawon Kahng developed the MOSFET, the type of transistor found by the billions in every chip. An estimated 13 sextillion have been made, which would make it the most manufactured object in human history."},

    {"n": "Fujio Masuoka", "inv": "Flash memory", "cc": "JP", "yr": "1943-",
     "fa": "At Toshiba in the 1980s, Fujio Masuoka invented flash memory, the storage inside USB sticks, phones and SSDs. The name came from how it erased data all at once, which reminded him of a camera flash. Toshiba reportedly gave him a bonus of a few hundred dollars. He sued, and in 2006 settled for 87 million yen."},

    {"n": "Takuo Aoyagi", "inv": "Pulse oximeter", "cc": "JP", "yr": "1936-2020",
     "fa": "In the early 1970s, engineer Takuo Aoyagi realized that the pulsing of blood could be used to measure the oxygen in it with light, without a needle. His employer, Nihon Kohden, didn't see the potential, and other companies built the devices that clip onto patients' fingers. He died in April 2020, just as the pandemic made pulse oximeters famous."},

    {"n": "Kenjiro Takayanagi", "inv": "Electronic television display", "cc": "JP", "yr": "1899-1990",
     "fa": "In December 1926, at a school in Hamamatsu, Kenjiro Takayanagi displayed an image on a cathode ray tube: the katakana character イ, drawn with 40 lines. He chose it as the first letter of an old Japanese poem. Known in Japan as the father of Japanese television, he is almost unknown in the West."},

    {"n": "Ottó Bláthy", "inv": "Modern transformer, electricity meter", "cc": "HU", "yr": "1860-1939",
     "fa": "In 1885, at the Ganz factory in Budapest, Ottó Bláthy and two colleagues developed the closed-core transformer, still the principle that brings electricity into homes. In 1889, he designed one of the first electricity meters for alternating current. In his spare time, he composed record-breaking chess problems."},

    {"n": "Percy Shaw", "inv": "Cat's eyes road reflectors", "cc": "GB", "yr": "1890-1976",
     "fa": "Yorkshireman Percy Shaw patented reflective road studs in 1934. The famous story says he got the idea when a cat's eyes reflected his headlights on a dark road, though he told the origin in different ways over the years. During World War II's blackouts, orders for his \"cat's eyes\" soared."},

    {"n": "Edwin Budding", "inv": "Lawn mower", "cc": "GB", "yr": "c. 1795-1846",
     "fa": "English engineer Edwin Budding saw a machine in a cloth mill that trimmed the fuzz off woollen fabric with a rotating blade, and applied the same idea to grass. He patented the lawn mower in 1830, replacing the scythe. Among the first buyers were London Zoo and Oxford colleges. He also patented an adjustable spanner."},

    {"n": "Hubert Cecil Booth", "inv": "Powered vacuum cleaner", "cc": "GB", "yr": "1871-1955",
     "fa": "In 1901, engineer Hubert Cecil Booth patented a powered machine that sucked up dust instead of blowing it around. His first vacuum cleaner, nicknamed \"Puffing Billy\", was so big that it was pulled by horses and parked in the street, with long hoses fed through the windows of the building being cleaned."},

    {"n": "Gustaf Dalén", "inv": "Sun valve, AGA cooker", "cc": "SE", "yr": "1869-1937",
     "fa": "Swedish engineer Gustaf Dalén invented a valve that switched lighthouse lamps on at dusk and off at dawn, letting them run unattended for up to a year. In 1912, the year he won the Nobel Prize in Physics, an explosion during a test blinded him. Blind, he went on to invent the AGA cooker in 1922."},
]


def wiki_img(title: str) -> str | None:
    for attempt in range(2):
        try:
            if attempt == 0:
                url = (f"https://en.wikipedia.org/w/api.php?action=query&prop=pageimages"
                       f"&format=json&titles={quote(title)}&pithumbsize=500")
                r = requests.get(url, headers=HEADERS, timeout=10)
                pages = r.json().get("query", {}).get("pages", {})
                for page in pages.values():
                    src = page.get("thumbnail", {}).get("source")
                    if src:
                        return src
            else:
                url = f"https://en.wikipedia.org/api/rest_v1/page/summary/{quote(title)}"
                r = requests.get(url, headers=HEADERS, timeout=10)
                if r.status_code == 200:
                    src = r.json().get("thumbnail", {}).get("source")
                    if src:
                        return src
        except Exception:
            pass
    return None


def main():
    total = len(records)
    found = 0
    for i, s in enumerate(records):
        title = WIKI_EN.get(s["n"], s["n"])
        img = wiki_img(title)
        s["im"] = img
        if img:
            found += 1
        status = "ok" if img else "xx"
        sys.stdout.buffer.write((f"  [{i+1:2}/{total}] {status} {s['n']}" + chr(10)).encode("utf-8"))
        sys.stdout.buffer.flush()
        time.sleep(2.5)

    out = Path("assets/tech/unsung_inventors.json")
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(records, ensure_ascii=False, separators=(',', ':')), encoding="utf-8")
    sys.stdout.buffer.write((chr(10) + f"Done: {found}/{total} images found." + chr(10)).encode("utf-8"))


if __name__ == "__main__":
    main()
