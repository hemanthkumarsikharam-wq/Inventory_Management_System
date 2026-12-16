
import logging

from inventory.product import Product
from inventory.storage import load_products, save_products, load_config

from inventory.validation import (
    validate_product_id,
    validate_name,
    validate_price,
    validate_quantity
)


class ProductNotFoundError(Exception):
    pass


class DuplicateProductError(Exception):
    pass


class InventoryManager:

    def __init__(self):
        self.products = load_products()
        self.config = load_config()

    # Find Product
    def find_product(self, product_id):
        for p in self.products:
            if p["product_id"] == product_id:
                return p
        raise ProductNotFoundError("Product not found")

    # Add Product
    def add_product(self):
        try:
            product_id = input("Enter Product ID: ").strip()
            validate_product_id(product_id)

            if any(p["product_id"] == product_id for p in self.products):
                raise DuplicateProductError("ID already exists")

            name = input("Enter Product Name: ").strip()
            validate_name(name)

            price = float(input("Enter Price: "))
            validate_price(price)

            quantity = int(input("Enter Quantity: "))
            validate_quantity(quantity)

            product = Product(product_id, name, price, quantity)

            self.products.append(product.to_dict())
            save_products(self.products)

            print("Product added successfully!")
            logging.info("Product added: %s", product_id)

        except (ValueError, DuplicateProductError) as e:
            print("Error:", e)

    # View Products
    def view_products(self):
        if not self.products:
            print("No products available")
            return

        for p in self.products:
            Product(p["product_id"], p["name"],
                    p["price"], p["quantity"]).display()

    # Search Product
    def search_product(self):
        try:
            product_id = input("Enter Product ID: ").strip()
            p = self.find_product(product_id)

            Product(p["product_id"], p["name"],
                    p["price"], p["quantity"]).display()

        except ProductNotFoundError as e:
            print(e)

    # Update Product
    def update_product(self):
        try:
            product_id = input("Enter Product ID: ").strip()
            p = self.find_product(product_id)

            name = input("Enter New Name: ").strip()
            validate_name(name)

            price = float(input("Enter New Price: "))
            validate_price(price)

            quantity = int(input("Enter New Quantity: "))
            validate_quantity(quantity)

            p.update(name=name, price=price, quantity=quantity)
            save_products(self.products)

            print("Product updated successfully!")
            logging.info("Product updated: %s", product_id)

        except (ValueError, ProductNotFoundError) as e:
            print("Error:", e)

    # Delete Product
    def delete_product(self):
        try:
            product_id = input("Enter Product ID: ").strip()
            p = self.find_product(product_id)

            self.products.remove(p)
            save_products(self.products)

            print("Product deleted successfully!")
            logging.info("Product deleted: %s", product_id)

        except ProductNotFoundError as e:
            print(e)

    # Manage Stock
    def manage_stock(self):
        try:
            product_id = input("Enter Product ID: ").strip()
            p = self.find_product(product_id)

            quantity = int(input("Enter Quantity to Add: "))
            validate_quantity(quantity)

            p["quantity"] += quantity
            save_products(self.products)

            print("Stock updated successfully!")
            logging.info("Stock updated: %s", product_id)

        except (ValueError, ProductNotFoundError) as e:
            print("Error:", e)

    # Generate Report
    def generate_report(self):
        total = len(self.products)
        stock = sum(p["quantity"] for p in self.products)
        value = sum(p["price"] * p["quantity"] for p in self.products)

        limit = self.config.get("low_stock_threshold", 5)

        print("\n--- INVENTORY REPORT ---")
        print("Total Products:", total)
        print("Total Stock:", stock)
        print("Total Stock Value:", value)
        print("\nLow Stock Products:")

        for p in self.products:
            if p["quantity"] <= limit:
                print(p["name"], "-", p["quantity"])

        logging.info("Inventory report generated")
