import os
import re

def fix_const(filepath, line_nums):
    with open(filepath, 'r', encoding='utf-8') as f:
        lines = f.readlines()
        
    for line_num in line_nums:
        # line_num is 1-based, we want 0-based
        idx = line_num - 1
        
        # We search upwards from the error line up to 5 lines for 'const ' 
        # and remove the first occurrence we find, because usually it's `const Text(` 
        # or `const Column(` just before the `Theme.of(context)`.
        for j in range(idx, max(-1, idx - 8), -1):
            if 'const ' in lines[j]:
                lines[j] = lines[j].replace('const ', '', 1)
                break

    with open(filepath, 'w', encoding='utf-8') as f:
        f.writelines(lines)
    print(f"Fixed const in {filepath}")

def fix_context(filepath, line_nums):
    with open(filepath, 'r', encoding='utf-8') as f:
        lines = f.readlines()
        
    for line_num in line_nums:
        idx = line_num - 1
        # The error is Undefined name 'context'.
        # This usually means Theme.of(context) was generated where we should use 'theme'.
        if 'Theme.of(context)' in lines[idx]:
            lines[idx] = lines[idx].replace('Theme.of(context)', 'theme')

    with open(filepath, 'w', encoding='utf-8') as f:
        f.writelines(lines)
    print(f"Fixed context in {filepath}")

# Map of errors
errors = {
    'lib/features/coordinator/screens/botanical_screen.dart': {'const': [191, 284, 402]},
    'lib/features/coordinator/screens/inventory_screen.dart': {'const': [214]},
    'lib/features/coordinator/screens/overview_screen.dart': {'context': [110, 341, 345, 501, 516, 591, 619]},
    'lib/features/coordinator/screens/users_screen.dart': {'const': [940, 950]},
    'lib/features/coordinator/screens/volunteers_screen.dart': {'const': [128, 141, 523, 531]},
    'lib/features/volunteer/screens/calendar_screen.dart': {'const': [554]},
    'lib/features/volunteer/screens/garden_map_screen.dart': {'const': [378]},
    'lib/features/volunteer/screens/profile_screen.dart': {'const': [129, 234, 301, 346, 407, 421]},
}

for filepath, fixes in errors.items():
    if 'const' in fixes:
        fix_const(filepath, fixes['const'])
    if 'context' in fixes:
        fix_context(filepath, fixes['context'])
