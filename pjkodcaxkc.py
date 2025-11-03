from django.shortcuts import render
from django.http import HttpResponse
from django.template import loader

def my_template_view(request):
    """
    A Django view that renders a template with context data
    """
    # Sample context data
    context = {
        'page_title': 'Welcome to My Site',
        'welcome_message': 'Hello and welcome to our Django application!',
        'features': [
            'Fast rendering',
            'Secure templates',
            'Dynamic content'
        ],
        'user_count': 1250
    }
    
    # Render the template with context
    return render(request, 'my_template.html', context)

def another_template_view(request):
    """
    Another example of a Django view rendering a template
    """
    template = loader.get_template('another_template.html')
    context = {
        'title': 'Another Page',
        'data': {'key1': 'value1', 'key2': 'value2'}
    }
    
    return HttpResponse(template.render(context, request))