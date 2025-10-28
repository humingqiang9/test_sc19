.section .text
.global add_numbers

# Function: add_numbers
# Parameters: two integers in %rdi and %rsi (first and second parameters in System V ABI)
# Returns: sum of the two integers in %rax
add_numbers:
    movq    %rdi, %rax    # Move first parameter to %rax
    addq    %rsi, %rax    # Add second parameter to %rax
    ret                   # Return with result in %rax