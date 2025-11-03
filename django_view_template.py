from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    """
    A Django view that renders a template
    """
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered by a Django view.',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view with conditional logic
def conditional_view(request):
    """
    A Django view with conditional template rendering
    """
    import random
    number = random.randint(1, 100)
    
    context = {
        'random_number': number,
        'message': f'Your random number is {number}'
    }
    
    if number > 50:
        return render(request, 'high_number.html', context)
    else:
        return render(request, 'low_number.html', context)