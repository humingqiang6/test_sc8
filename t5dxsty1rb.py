from django.shortcuts import render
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
