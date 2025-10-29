from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'My Template Page',
        'content': 'This is content passed to the template',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'my_template.html', context)

# Alternative view with additional functionality
def another_template_view(request):
    """
    Another example of a Django view that renders a template
    """
    # You can add any logic here before rendering
    import datetime
    context = {
        'current_time': datetime.datetime.now(),
        'page_title': 'Dynamic Page'
    }
    return render(request, 'another_template.html', context)