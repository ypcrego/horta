import os
import re

def get_text_theme_attr(font_size):
    size = float(font_size)
    if size >= 28: return 'headlineMedium'
    if size >= 24: return 'headlineSmall'
    if size >= 20: return 'titleLarge'
    if size >= 18: return 'titleMedium'
    if size >= 16: return 'bodyLarge'
    if size >= 14: return 'bodyMedium'
    if size >= 12: return 'bodySmall'
    return 'labelSmall'

def process_file(filepath):
    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()
    
    out = []
    idx = 0
    changed = False
    
    while True:
        pos = content.find('TextStyle(', idx)
        if pos == -1:
            out.append(content[idx:])
            break
            
        out.append(content[idx:pos])
        
        # find matching paren
        open_parens = 1
        j = pos + 10
        while j < len(content) and open_parens > 0:
            if content[j] == '(': open_parens += 1
            elif content[j] == ')': open_parens -= 1
            j += 1
            
        body = content[pos+10:j-1]
        
        font_match = re.search(r'fontSize:\s*(\d+(?:\.\d+)?)', body)
        if font_match:
            font_size = font_match.group(1)
            theme_attr = get_text_theme_attr(font_size)
            new_body = re.sub(r'fontSize:\s*\d+(?:\.\d+)?\s*,?\s*', '', body).strip()
            
            # Check if there is a 'const ' right before TextStyle
            prev_text = out[-1]
            if prev_text.endswith('const '):
                out[-1] = prev_text[:-6] # remove const
                
            # If the context is passed to Theme.of(context), we need a BuildContext.
            # In Flutter, usually we already have `theme = Theme.of(context)` defined in the build method.
            # So let's use `Theme.of(context)` to be safe, but actually, if there is a `theme` variable it's better.
            # Let's just use `Theme.of(context)` to be globally safe, or `theme` if we know it exists.
            # Most screens in this project have `final theme = Theme.of(context);`.
            # If we use `Theme.of(context)`, it always works. 
            # But wait, what if `context` is not available? (e.g. inside a global const).
            # If it had `fontSize`, it was probably in a build method.
            replacement_prefix = 'Theme.of(context).textTheme'
            
            if new_body == '':
                out.append(f"{replacement_prefix}.{theme_attr}")
            else:
                out.append(f"{replacement_prefix}.{theme_attr}?.copyWith({new_body})")
            changed = True
        else:
            out.append(f"TextStyle({body})")
            
        idx = j
        
    if changed:
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(''.join(out))
        print(f"Updated {filepath}")

for root, _, files in os.walk('lib'):
    for file in files:
        if file.endswith('.dart'):
            process_file(os.path.join(root, file))
