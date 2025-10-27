import os
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def create_django_view_file():
    """Create a Django view in a randomly named .py file."""
    # Generate random filename
    random_filename = generate_random_filename()
    filepath = os.path.join('/workspace', random_filename)
    
    # Django view content
    django_view_content = '''from django.shortcuts import render
from django.http import HttpResponse


def template_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Dynamic Page',
        'content': 'This is a Django view in a randomly named file!',
        'data': {
            'status': 'success',
            'count': 42
        }
    }
    
    return render(request, 'dynamic_template.html', context)
'''
    
    # Write the content to the randomly named file
    with open(filepath, 'w') as f:
        f.write(django_view_content)
    
    print(f"Django view created in: {filepath}")
    return filepath

if __name__ == "__main__":
    create_django_view_file()