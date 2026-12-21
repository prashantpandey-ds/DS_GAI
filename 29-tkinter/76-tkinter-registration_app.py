# Import required libraries
import tkinter as tk
from tkinter import messagebox

# Create the main application window
root = tk.Tk()
root.title("Registration Application")
root.geometry("400x450")

# Function to register a user
def register():
    name = name_entry.get().strip()
    email = email_entry.get().strip()
    password = password_entry.get()
    confirm_password = confirm_entry.get()

    # Validate empty fields
    if not all([name, email, password, confirm_password]):
        messagebox.showwarning("Input Error", "Please fill all fields.")

    # Basic email validation
    elif "@" not in email or "." not in email.split("@")[-1]:
        messagebox.showerror("Error", "Enter a valid email address.")

    # Validate password length
    elif len(password) < 8:
        messagebox.showerror("Error", "Password must contain at least 8 characters.")

    # Validate password confirmation
    elif password != confirm_password:
        messagebox.showerror("Error", "Passwords do not match.")

    else:
        messagebox.showinfo("Success", f"Registration validated for {name}!")
        clear_fields()

# Function to clear input fields
def clear_fields():
    name_entry.delete(0, tk.END)
    email_entry.delete(0, tk.END)
    password_entry.delete(0, tk.END)
    confirm_entry.delete(0, tk.END)

# Application heading
tk.Label(root, text="User Registration",
         font=("Arial", 20, "bold")).pack(pady=15)

# Name
tk.Label(root, text="Full Name").pack()
name_entry = tk.Entry(root, width=35)
name_entry.pack(pady=5)

# Email
tk.Label(root, text="Email Address").pack()
email_entry = tk.Entry(root, width=35)
email_entry.pack(pady=5)

# Password
tk.Label(root, text="Password").pack()
password_entry = tk.Entry(root, width=35, show="*")
password_entry.pack(pady=5)

# Confirm password
tk.Label(root, text="Confirm Password").pack()
confirm_entry = tk.Entry(root, width=35, show="*")
confirm_entry.pack(pady=5)

# Register button
tk.Button(root, text="Register", command=register,
          width=20).pack(pady=15)

# Reset button
tk.Button(root, text="Reset", command=clear_fields,
          width=20).pack()

# Start the event loop
root.mainloop()