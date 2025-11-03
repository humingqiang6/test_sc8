import json
import random
import string

# Определение структуры пользователя
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создание экземпляра пользователя
user = User("Alice", 30)

# Генерация случайного имени файла
random_filename = "user_data_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".json"

# Сохранение данных пользователя в файл
with open(random_filename, 'w') as file:
    json.dump({"name": user.name, "age": user.age}, file)

print(f"User data saved to file: {random_filename}")