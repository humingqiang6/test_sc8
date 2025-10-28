from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A sample Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view example with conditional logic
def conditional_view(request):
    """
    A Django view with conditional rendering
    """
    import datetime
    context = {
        'current_time': datetime.datetime.now(),
        'user_authenticated': request.user.is_authenticated if hasattr(request, 'user') else False
    }
    
    if request.method == 'POST':
        # Handle POST request
        context['message'] = 'Form submitted successfully!'
        return render(request, 'post_response.html', context)
    else:
        # Handle GET request
        return render(request, 'sample_template.html', context)