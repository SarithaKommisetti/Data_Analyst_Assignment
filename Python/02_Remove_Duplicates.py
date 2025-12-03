def remove_duplicates(given_string):
    final_string="" 
    for i in given_string:
        if i not in final_string:
            final_string+=i 
    return final_string
given_string=str(input())
result=remove_duplicates(given_string) 
print(result)