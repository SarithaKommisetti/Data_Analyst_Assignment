def time_conversion(number):
    hours=number//60 
    minutes=number%60 
    return f"{hours} hrs {minutes} minutes"
    
number=int(input())
result=time_conversion(number)
print(result)