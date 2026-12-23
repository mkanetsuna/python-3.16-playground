"""文字集合の差を使って、英小文字から母音を除く。"""

import re

consonants = re.findall(r"[a-z--[aeiou]]", "hello world")
assert consonants == list("hllwrld")
print(consonants)
