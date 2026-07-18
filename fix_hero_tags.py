import os
import re

files_to_fix = [
    "lib/features/locations/ui/locations_screen.dart",
    "lib/features/tags/ui/tags_list_screen.dart",
    "lib/features/food/ui/food_dashboard_screen.dart",
    "lib/features/shopping/ui/shopping_lists_screen.dart",
    "lib/features/recipes/ui/recipes_screen.dart",
    "lib/features/printing/ui/printing_dashboard_screen.dart",
    "lib/features/utilities/ui/utilities_dashboard_screen.dart",
    "lib/features/subscription_tracker/ui/subscription_tracker_dashboard_screen.dart"
]

for filepath in files_to_fix:
    if not os.path.exists(filepath):
        print(f"Not found: {filepath}")
        continue
    with open(filepath, 'r') as f:
        content = f.read()
    
    # Replace FloatingActionButton( and FloatingActionButton.extended(
    # Only if it doesn't already have heroTag:
    
    # regex to find FloatingActionButton(
    content = re.sub(r'FloatingActionButton\(', r'FloatingActionButton(\nheroTag: null,', content)
    content = re.sub(r'FloatingActionButton\.extended\(', r'FloatingActionButton.extended(\nheroTag: null,', content)
    
    with open(filepath, 'w') as f:
        f.write(content)
    print(f"Fixed {filepath}")

