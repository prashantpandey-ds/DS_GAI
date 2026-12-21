# import tkinter
import tkinter as tk

# Create the main application window
root=tk.Tk()
root.title("Simple Tkinter App")
root.geometry("200x100") # Set Window size

# Function to print "Hello, World!" in the console
def greet():
    print("Hello,Namaste")
    print("good bye")
    print("Welcome to Tkinter")

# Create a button that triggers the greet() function
greet_button=tk.Button(root,text="Click here",command=greet) 
greet_button.pack(pady=20) # Pack the button into the window

# Start the Tkinter event loop
root.mainloop()   
