import json, requests, time, sys
from pathlib import Path
from urllib.parse import quote

# Generator: "Everyday objects" (Inventions & Tech hub, Inventions side), frozen batch.
# Writes assets/tech/everyday_objects.json (run from the project root).
#
# n=object name, inv=inventor(s) credited (None if unknown), cc=ISO2 country code(s) ("/"-joined when
# several), yr=year (or approximate date), fa=fact,
# wk=Wikipedia article title of the OBJECT (image source, not the inventor's portrait)
#
# Content in ENGLISH, no em/en dash as a separator in the fact text.
# Scope (sorting rule decided on 2026-10-29): everyday objects designed ON PURPOSE with an unusual
# origin story. Objects born from an accident go to "Accidental inventions" (Post-it, Velcro, Slinky,
# Play-Doh, Super Glue...). Objects already told in "Women inventors" are excluded (windshield wiper,
# coffee filter, dishwasher, paper bag, Liquid Paper, waterproof diaper, bra, Monopoly...).
# Excluded as unreliable: the paint roller (murky, contested history).

HEADERS = {"User-Agent": "DailyFactsApp/1.0 (https://powksy.com/daily-facts)"}

records = [
    {"n": "The zipper", "inv": "Whitcomb Judson & Gideon Sundback", "cc": "US/SE", "yr": "1913",
     "wk": "Zipper",
     "fa": "Whitcomb Judson patented a \"clasp locker\" in 1893, but it jammed and nobody wanted it. Swedish-American engineer Gideon Sundback reworked it into the modern design in 1913. The name came even later, when the B.F. Goodrich company used it on rubber boots and called them zippers. Judson died in 1909, never hearing the word."},

    {"n": "The paper clip", "inv": None, "cc": "NO", "yr": "c. 1890s",
     "wk": "Paper clip",
     "fa": "Norway proudly credits the paper clip to Johan Vaaler, and even built a giant statue of one in his honor. The catch: Vaaler patented a different design, and the classic \"Gem\" clip on the statue was never patented and has no known inventor. During World War II, Norwegians wore paper clips on their lapels as a silent sign of resistance."},

    {"n": "The mass-produced toothbrush", "inv": "William Addis", "cc": "GB", "yr": "c. 1780",
     "wk": "Toothbrush",
     "fa": "In 1770, William Addis was jailed in London's Newgate prison for causing a riot. In his cell, he drilled small holes in a bone saved from a meal and tied in tufts of bristles. Once out, he started mass-producing toothbrushes, and the company he founded still makes them today, as Wisdom."},

    {"n": "The safety pin", "inv": "Walter Hunt", "cc": "US", "yr": "1849",
     "wk": "Safety pin",
     "fa": "According to the popular account, Walter Hunt owed a draftsman 15 dollars and twisted a piece of wire into the safety pin in about three hours to pay him back. He patented it on April 10, 1849, then sold all the rights for just 400 dollars. Others went on to make a fortune from it."},

    {"n": "The shopping cart", "inv": "Sylvan Goldman", "cc": "US", "yr": "1937",
     "wk": "Shopping cart",
     "fa": "Oklahoma grocer Sylvan Goldman introduced his folding shopping cart in 1937, so customers could buy more than one basket could hold. At first, shoppers ignored it, and some said it reminded them of baby carriages. Goldman reportedly hired models to push the carts around his store until shoppers followed."},

    {"n": "The traffic light", "inv": "John Peake Knight", "cc": "GB", "yr": "1868",
     "wk": "Traffic light",
     "fa": "The world's first traffic light was installed outside the Houses of Parliament in London in December 1868, designed by railway engineer John Peake Knight using railway semaphore arms and a gas lamp for night. About a month later, a gas leak made it explode, injuring the police officer who operated it. Traffic lights didn't return to London for decades."},

    {"n": "The Band-Aid", "inv": "Earle Dickson", "cc": "US", "yr": "1920",
     "wk": "Adhesive bandage",
     "fa": "Earle Dickson's new wife, Josephine, kept cutting and burning herself in the kitchen, and the bandages of the time were impossible to put on alone. Dickson, a cotton buyer at Johnson & Johnson, stuck squares of gauze along a strip of surgical tape so she could cut off a piece herself. His employer launched it as the Band-Aid in 1921."},

    {"n": "The cotton swab", "inv": "Leo Gerstenzang", "cc": "US", "yr": "1923",
     "wk": "Cotton swab",
     "fa": "Leo Gerstenzang got the idea after watching his wife wrap wisps of cotton around toothpicks to clean their baby. He started selling ready-made swabs in 1923 under the name \"Baby Gays\". The packaging later became \"Q-Tips Baby Gays\", and the \"Baby Gays\" part was eventually dropped. The Q is said to stand for quality."},

    {"n": "The facial tissue", "inv": "Kimberly-Clark", "cc": "US", "yr": "1924",
     "wk": "Facial tissue",
     "fa": "Kleenex grew out of a World War I material that Kimberly-Clark developed as a filter for gas masks. After the war, the company launched it in 1924 as a disposable towel for removing cold cream and makeup. Customers kept writing in that they used it to blow their noses, so it was relaunched as the disposable handkerchief."},

    {"n": "The umbrella in London", "inv": "Jonas Hanway", "cc": "GB", "yr": "c. 1750s",
     "wk": "Umbrella",
     "fa": "In the 1750s, Londoner Jonas Hanway is said to have become the first man to carry an umbrella in the city's streets. Umbrellas were then seen as a feminine accessory, and coachmen, who lost business from people sheltering from the rain, jeered at him and threw rubbish. He kept carrying it for decades, and the umbrella caught on."},

    {"n": "The escalator", "inv": "Jesse Reno", "cc": "US/GB", "yr": "1898",
     "wk": "Escalator",
     "fa": "Jesse Reno installed an \"inclined elevator\" as a ride at Coney Island in 1896. When London's Harrods opened England's first moving staircase in 1898, it was really a leather conveyor belt. Some customers were so shaken by the ride that, according to the store's legend, staff waited at the top with brandy and smelling salts."},

    {"n": "The pencil with an eraser", "inv": "Hymen Lipman", "cc": "US", "yr": "1858",
     "wk": "Pencil",
     "fa": "On March 30, 1858, Philadelphia stationer Hymen Lipman patented a pencil with an eraser attached to one end. He later sold the patent for a reported 100,000 dollars. In 1875, the U.S. Supreme Court ruled it invalid: sticking two existing things together, the judges said, was not an invention."},

    {"n": "Crayola crayons", "inv": "Edwin Binney & Harold Smith", "cc": "US", "yr": "1903",
     "wk": "Crayola",
     "fa": "In 1903, Binney & Smith noticed that schools needed cheap, safe wax crayons, and launched a box of eight colors for five cents. The name was coined by Alice Binney, a former schoolteacher and wife of the company's founder, by blending the French word \"craie\", meaning chalk, with \"ola\", from oleaginous, meaning oily."},

    {"n": "Commercial toilet paper", "inv": "Joseph Gayetty", "cc": "US", "yr": "1857",
     "wk": "Toilet paper",
     "fa": "In December 1857, New Yorker Joseph Gayetty began selling the first packaged toilet paper in the United States, sold as a medicated product moistened with aloe. Each sheet was watermarked with his name. Before that, many Americans simply used old newspapers and catalogs."},

    {"n": "The flush toilet", "inv": "John Harington", "cc": "GB", "yr": "1596",
     "wk": "Flush toilet",
     "fa": "Sir John Harington, a godson of Queen Elizabeth I, designed a flushing toilet and installed one for her at Richmond Palace. In 1596, he described it in a book titled \"The Metamorphosis of Ajax\", a pun on \"jakes\", slang for a toilet. The idea didn't catch on, and flush toilets only spread two centuries later."},

    {"n": "The alarm clock", "inv": "Levi Hutchins", "cc": "US", "yr": "1787",
     "wk": "Alarm clock",
     "fa": "In 1787, clockmaker Levi Hutchins of Concord, New Hampshire, built a clock to wake himself up before sunrise. It could ring at only one time, 4 a.m., his own wake-up hour, and he never thought to make it adjustable. It is often called the first American alarm clock."},

    {"n": "The pull tab", "inv": "Ermal Fraze", "cc": "US", "yr": "1959",
     "wk": "Drink can",
     "fa": "At a picnic in 1959, Ohio toolmaker Ermal Fraze realized he had forgotten his can opener and couldn't open his drink. He designed a can top with a built-in tab, patented it, and sold it to Alcoa. The first brand to use it was Iron City Beer in Pittsburgh. The tabs that came off were later replaced by the stay-on tabs we use today."},

    {"n": "The garbage bag", "inv": "Harry Wasylyk & Larry Hansen", "cc": "CA", "yr": "1950",
     "wk": "Bin bag",
     "fa": "Around 1950, Winnipeg inventor Harry Wasylyk began making disposable polyethylene bags, and his first customer was the Winnipeg General Hospital, looking for a more hygienic way to handle waste. He is credited with the invention alongside Larry Hansen of Ontario. Union Carbide later bought the business and sold the bags to households under the Glad name from the late 1960s."},

    {"n": "The Swiss Army knife", "inv": "Karl Elsener", "cc": "CH", "yr": "1891",
     "wk": "Swiss Army knife",
     "fa": "In 1891, cutler Karl Elsener began supplying knives to Swiss soldiers, with a blade, a can opener and a screwdriver for dismantling rifles. In 1897, he added a corkscrew and a second blade to create the \"officer's knife\". His company's name, Victorinox, combines his mother's name, Victoria, with \"inox\", for stainless steel."},

    {"n": "The bottle cap", "inv": "William Painter", "cc": "US", "yr": "1892",
     "wk": "Crown cork",
     "fa": "In 1892, William Painter patented the \"crown cork\", a crimped metal cap that finally sealed bottles reliably. He gave a famous piece of advice to one of his salesmen: invent something people use and throw away, so they keep buying it. That salesman was King Gillette, who went on to invent the disposable razor blade."},

    {"n": "Masking tape", "inv": "Richard Drew", "cc": "US", "yr": "1925",
     "wk": "Masking tape",
     "fa": "Richard Drew, a young lab assistant at 3M, saw car painters struggling to paint clean two-tone lines, and created masking tape in 1925. Legend says an early version had too little glue, and a painter supposedly told him to take it back to his \"Scotch\" bosses, then slang for stingy. The name stuck: in 1930, Drew invented Scotch transparent tape."},

    {"n": "Bubble gum", "inv": "Walter Diemer", "cc": "US", "yr": "1928",
     "wk": "Bubble gum",
     "fa": "Walter Diemer wasn't a chemist but an accountant at the Fleer candy company when, in 1928, he found a gum recipe stretchy enough to blow bubbles. He colored it pink because that was the only food coloring he had at hand, which is why bubble gum is still pink today. He reportedly never received royalties."},

    {"n": "The Tetra Pak carton", "inv": "Ruben Rausing & Erik Wallenberg", "cc": "SE", "yr": "1952",
     "wk": "Tetra Pak",
     "fa": "Swedish entrepreneur Ruben Rausing wanted to sell milk in cheap paper packaging, and his engineer Erik Wallenberg came up with a tetrahedron shaped from a tube. Rausing's wife Elisabeth reportedly suggested sealing the cartons while they were being filled, like stuffing sausages. The first machine started filling cream cartons at a dairy in Lund in 1952."},

    {"n": "Flat-pack furniture", "inv": "Gillis Lundgren", "cc": "SE", "yr": "1956",
     "wk": "Ready-to-assemble furniture",
     "fa": "According to IKEA's founding legend, designer Gillis Lundgren couldn't fit a table into his car after a photo shoot around 1956, so he took the legs off. The idea of selling furniture flat, for customers to assemble at home, became IKEA's signature. Lundgren went on to design the Billy bookcase."},

    {"n": "The vacuum flask", "inv": "James Dewar", "cc": "GB/DE", "yr": "1892",
     "wk": "Vacuum flask",
     "fa": "Scottish scientist James Dewar created the vacuum flask in 1892 to keep chemicals cold in his lab, and never patented it. German glassblowers saw its potential for keeping drinks hot, patented their own version, and registered the name Thermos. Dewar sued them and lost."},

    {"n": "Instant coffee", "inv": "Max Morgenthaler (Nestlé)", "cc": "CH", "yr": "1938",
     "wk": "Nescafé",
     "fa": "After the 1929 crash, Brazil was stuck with a huge coffee surplus and asked Nestlé to find a way to preserve it. Swiss chemist Max Morgenthaler led the research into a soluble coffee powder that kept the aroma. Nescafé went on sale in Switzerland on April 1, 1938."},

    {"n": "Sliced bread", "inv": "Otto Rohwedder", "cc": "US", "yr": "1928",
     "wk": "Sliced bread",
     "fa": "Jeweler Otto Rohwedder spent years on a bread-slicing machine, and in 1917 a fire destroyed his prototype and blueprints. He started again, and on July 7, 1928, a bakery in Chillicothe, Missouri, sold the first loaves of commercially sliced bread. It was an instant sensation, even though his first machine fell apart after about six months of heavy use."},

    {"n": "The jigsaw puzzle", "inv": "John Spilsbury", "cc": "GB", "yr": "1766",
     "wk": "Jigsaw puzzle",
     "fa": "The first commercial jigsaw puzzles weren't games but geography lessons. In the 1760s, London mapmaker John Spilsbury glued maps onto wood and cut them along the borders of countries, so that children learned geography by putting the pieces back together. He called them \"dissected maps\"."},

    {"n": "The rubber band", "inv": "Stephen Perry", "cc": "GB", "yr": "1845",
     "wk": "Rubber band",
     "fa": "On March 17, 1845, Stephen Perry of the London rubber company Messers Perry and Co patented the rubber band, originally meant to hold papers and envelopes together. It was only possible thanks to vulcanized rubber, which had been made stable a few years earlier. In his patent, Perry carefully stayed out of the bitter dispute over who had invented vulcanization."},

    {"n": "Tupperware", "inv": "Earl Tupper", "cc": "US", "yr": "1946",
     "wk": "Tupperware",
     "fa": "Earl Tupper's airtight plastic containers sold poorly in stores. Their success came from Brownie Wise, a single mother who sold them at home parties, where the hostess demonstrated the famous seal. Tupper pulled the product from shops and made her a vice president, then fired her in 1958, reportedly frustrated by all the press attention she was getting."},

    {"n": "The pressure cooker", "inv": "Denis Papin", "cc": "FR", "yr": "1679",
     "wk": "Steam digester",
     "fa": "In 1679, French physicist Denis Papin presented his \"steam digester\" to the Royal Society in London: a sealed pot that cooked food under pressure, soft enough to tenderize bones. To stop it from exploding, he added a weighted safety valve, an idea that later proved crucial for steam engines."},

    {"n": "The Bic Cristal pen", "inv": "Marcel Bich", "cc": "FR", "yr": "1950",
     "wk": "Bic Cristal",
     "fa": "Launched in France in 1950 by Marcel Bich, using László Bíró's ballpoint design, the Bic Cristal has two holes with two different jobs. The small hole in the barrel balances air pressure so the ink flows. The hole in the cap was added decades later for safety: if a child swallows the cap, air can still get through."},

    {"n": "The French press", "inv": "Attilio Calimani & Giulio Moneta", "cc": "IT", "yr": "1929",
     "wk": "French press",
     "fa": "The French press is, for the most part, Italian. The design we know today, with a mesh filter sealed against the glass, was patented in 1929 by Milanese designers Attilio Calimani and Giulio Moneta. Another Italian, Faliero Bondanini, patented an improved version in 1958 and manufactured it in France, which helped the name stick."},

    {"n": "The moka pot", "inv": "Alfonso Bialetti", "cc": "IT", "yr": "1933",
     "wk": "Moka pot",
     "fa": "The Bialetti Moka Express appeared in 1933, and according to company lore, it was inspired by an early washing machine that pushed hot soapy water up through a central tube. Its octagonal aluminum shape became an icon of Italian design. When Alfonso's son Renato died in 2016, he was buried in a giant replica of the pot."},

    {"n": "The automatic rice cooker", "inv": "Yoshitada & Fumiko Minami (Toshiba)", "cc": "JP", "yr": "1955",
     "wk": "Rice cooker",
     "fa": "Toshiba wanted a machine that cooked rice by itself, and turned to a small firm run by Yoshitada Minami. He understood the electrics but not the cooking, so his wife Fumiko spent years testing temperatures and timings in their home. Her key finding was to cut the power once the water boiled, and the automatic rice cooker went on sale in 1955."},

    {"n": "Karaoke", "inv": "Daisuke Inoue", "cc": "JP", "yr": "1971",
     "wk": "Karaoke",
     "fa": "Around 1971, Japanese musician Daisuke Inoue built one of the first karaoke machines, so people could sing along to music without a live band. In 2004, he received the Ig Nobel Peace Prize for \"providing an entirely new way for people to learn to tolerate each other\", and Nobel laureates sang to him at the ceremony."},

    {"n": "The Walkman", "inv": "Sony (Masaru Ibuka & Akio Morita)", "cc": "JP", "yr": "1979",
     "wk": "Walkman",
     "fa": "Sony co-founder Masaru Ibuka wanted a small player to listen to opera on long flights. The first Walkman went on sale in Japan on July 1, 1979, and it came with two headphone jacks and a \"hotline\" button: Akio Morita feared it would seem rude to listen to music alone. The second jack disappeared a few years later."},

    {"n": "The hair dryer", "inv": "Alexandre Godefroy", "cc": "FR", "yr": "1888",
     "wk": "Hair dryer",
     "fa": "The first hair dryer was a seated hood, designed in 1888 by French hairdresser Alexandre Godefroy for his salon, and it was heated by a gas stove. Handheld dryers only became common decades later. In the meantime, some women dried their hair by attaching a hose to the exhaust end of their vacuum cleaners."},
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
        title = s.pop("wk")
        img = wiki_img(title)
        s["im"] = img
        if img:
            found += 1
        status = "ok" if img else "xx"
        sys.stdout.buffer.write((f"  [{i+1:2}/{total}] {status} {s['n']} ({title})" + chr(10)).encode("utf-8"))
        sys.stdout.buffer.flush()
        time.sleep(2.5)

    out = Path("assets/tech/everyday_objects.json")
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(records, ensure_ascii=False, separators=(',', ':')), encoding="utf-8")
    sys.stdout.buffer.write((chr(10) + f"Done: {found}/{total} images found." + chr(10)).encode("utf-8"))


if __name__ == "__main__":
    main()
