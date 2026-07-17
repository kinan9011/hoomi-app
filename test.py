import re
with open("lib/features/shopping/models/shopping_models.dart", "r") as f:
    content = f.read()

m = re.search(r"class ShoppingItemOut.*?\}", content, re.DOTALL)
if m:
    print(m.group(0))

