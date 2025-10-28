import json
import random
import string
from datetime import datetime

# Определение структуры пользователя
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

def generate_random_filename():
    """Генерирует случайное имя файла с использованием времени и случайных символов"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=6))
    return f"user_data_{timestamp}_{random_part}.json"

def save_user_to_random_file(user):
    """Сохраняет данные пользователя в файл со случайным именем"""
    filename = generate_random_filename()
    
    user_data = {
        "name": user.name,
        "age": user.age
    }
    
    with open(filename, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=2)
    
    print(f"User data saved to file: {filename}")
    return filename

# Создание экземпляра пользователя
user = User("John Doe", 30)
print(f"Created user: Name - {user.name}, Age - {user.age}")

# Сохранение в файл со случайным именем
save_user_to_random_file(user)