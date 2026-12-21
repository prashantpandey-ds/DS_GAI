# import library
import tkinter as tk

# Create the main application
root=tk.Tk()
root.title("Simple Tkinter App")
root.geometry("200x100")

# Function to display_Hello
def greet():
    print("Hello,Kya Haal Hai!")
    print("Bye")
    
# Create a button that triggers the greet functioon
greet_button=tk.Button(root,text="Greet",command=greet)
greet_button.pack(pady=10)

# Start the tkinter event loo
root.mainloop()