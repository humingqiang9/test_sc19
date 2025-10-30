from django.shortcuts import render
from django.http import HttpResponse

def sample_template_view(request):
    """
    A Django view that renders a template.
    """
    context = {
        'title': 'Sample Page',
        'message': 'Welcome to our Django application!',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view with more functionality
def dynamic_template_view(request, template_name='default_template.html'):
    """
    A more flexible Django view that renders a template with dynamic content.
    """
    context = {
        'page_title': 'Dynamic Page',
        'content': 'This content was generated dynamically',
        'user_authenticated': request.user.is_authenticated if hasattr(request, 'user') else False
    }
    return render(request, template_name, context)