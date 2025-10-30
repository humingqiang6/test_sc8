from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'message': 'Hello from Django view!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    
    return render(request, 'sample_template.html', context)

# Alternative view with additional functionality
def another_view(request):
    """
    Another Django view with more complex logic
    """
    if request.method == 'POST':
        # Handle POST request
        data = request.POST.get('data', '')
        context = {'received_data': data}
        return render(request, 'result_template.html', context)
    else:
        # Handle GET request
        context = {
            'page_title': 'Welcome',
            'description': 'This is a sample Django view rendering a template'
        }
        return render(request, 'sample_page.html', context)