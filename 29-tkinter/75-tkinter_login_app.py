# Import required libraries
import tkinter as tk
from tkinter import messagebox

# Create the main application window
root = tk.Tk()
root.title("Login Application")
root.geometry("400x300")

# Function to validate login credentials
def login():
    username = username_entry.get().strip()
    password = password_entry.get()

    # Check empty fields
    if not username or not password:
        messagebox.showwarning("Input Error", "Please fill all fields.")

    # Validate credentials
    elif username == "admin" and password == "12345":
        messagebox.showinfo("Success", "Login Successful!")

    # Handle invalid credentials
    else:
        messagebox.showerror("Login Failed", "Invalid Credentials!")

# Create application heading
heading = tk.Label(root, text="Login Application", font=("Arial", 20, "bold"))
heading.pack(pady=15)

# Create username label and entry
username_label = tk.Label(root, text="Username")
username_label.pack()

username_entry = tk.Entry(root, width=30)
username_entry.pack(pady=5)

# Create password label and entry
password_label = tk.Label(root, text="Password")
password_label.pack()

password_entry = tk.Entry(root, width=30, show="*")
password_entry.pack(pady=5)

# Create login button
login_button = tk.Button(root, text="Login", command=login, width=15)
login_button.pack(pady=20)

# Start the Tkinter event loop
root.mainloop()