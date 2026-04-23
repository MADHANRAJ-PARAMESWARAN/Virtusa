try :
    rates = dict(Economy = 10 , Premium = 18 , SUV = 25)
    f=1

    def calculate_fare(km, type, hod) :
        fp = 0 #fp = final price 
        if hod >= 17 and hod <= 20:
            fp += km*type*1.5
        else : 
            fp += km*type

        return fp

    # hod = hour of the day
    while(f!=0) :
            hod = int(input("Enter the hour of the day\n"))
            if (hod == 0 ): hod = 1
            if hod >= 0 and hod <= 23 or hod == 24:
                f=0

    km = int(input("Enter the KM \n"))
    print("Available Rates respect to per km \n")
    print(rates)

    t = input("Enter the type \n1.Economy,\n2.Premium,\n3.SUV\n ")
    types = {
        "1" : "Economy" ,
        "2" : "Premium" ,
        "3" : "SUV"
    }
    while t not in types.keys():
        print("Service Not Available Kindly enter the Valid Available Service\n")
        t = input("Enter the type \n1.Economy,\n2.Premium,\n3.SUV\n ")
    print(calculate_fare(km,rates[types[t]],hod) )
    
except :
     print("Sorry for the inconvinence caused We will resolve it on a short time")
     
         




