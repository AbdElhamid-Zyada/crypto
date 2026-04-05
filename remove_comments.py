import os
import re

def remove_comments(code):
    pattern = re.compile(
        r'//.*?$|/\*.*?\*/|\'(?:\\.|[^\\\'])*\'|"(?:\\.|[^\\"])*"',
        re.DOTALL | re.MULTILINE
    )
    def replacer(match):
        s = match.group(0)
        if s.startswith('/'):
            return ""
        else:
            return s

    return re.sub(pattern, replacer, code)

root_dir = "lib"

count = 0
for root, dirs, files in os.walk(root_dir):
    for file in files:
        if file.endswith('.dart') and not file.endswith('.g.dart') and not file.endswith('.freezed.dart'):
            filepath = os.path.join(root, file)
            with open(filepath, 'r', encoding='utf-8') as f:
                content = f.read()
            
            new_content = remove_comments(content)
            
            if content != new_content:
                # Clean up multiple empty lines
                new_content = re.sub(r'\n{3,}', '\n\n', new_content)
                with open(filepath, 'w', encoding='utf-8') as f:
                    f.write(new_content)
                count += 1

print(f"Comments removed from {count} files.")
