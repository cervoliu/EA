import os
import json

def count_first_level_items(json_file_path):
    try:
        with open(json_file_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        
        if isinstance(data, dict):
            return len(data)  # 如果是字典，返回键的数量
        elif isinstance(data, list):
            return len(data)  # 如果是列表，返回元素数量
        else:
            return 1  # 如果是单个值（如字符串、数字），返回1
    except (json.JSONDecodeError, UnicodeDecodeError) as e:
        print(f"Error reading {json_file_path}: {e}")
        return 0

def count_json_items_in_dir(directory):
    if not os.path.isdir(directory):
        print(f"Error: {directory} is not a valid directory.")
        return
    
    json_files = [f for f in os.listdir(directory) if f.endswith('.json')]
    if not json_files:
        print(f"No JSON files found in {directory}")
        return
    
    print(f"Counting first-level items in JSON files in: {directory}\n")
    for json_file in json_files:
        file_path = os.path.join(directory, json_file)
        item_count = count_first_level_items(file_path)
        print(f"{json_file}: {item_count} items")

if __name__ == "__main__":
    target_dir = input("Enter the directory path: ").strip()
    count_json_items_in_dir(target_dir)
