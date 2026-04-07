rates = {'Economy': 10, 'Premium': 18, 'SUV': 25}

def calculate_fare(km, vehicle, hour):
    if vehicle not in rates:
        return "Service Not Available"

    total = rates[vehicle] * km

    if hour >= 17 and hour < 20:
        total = total * 1.5
        print("Surge pricing applied (peak hours)")

    return total

print("CityCab Fare Estimator")

km = float(input("Enter distance in km: "))
vehicle = input("Enter vehicle type (Economy / Premium / SUV): ")
hour = int(input("Enter hour of pickup (0-23): "))

fare = calculate_fare(km, vehicle, hour)

if fare == "Service Not Available":
    print("Service Not Available. Please choose Economy, Premium or SUV.")
else:
    print("\n--- Price Receipt ---")
    print("Vehicle :", vehicle)
    print("Distance :", km, "km")
    print("Total Fare : Rs.", fare)
