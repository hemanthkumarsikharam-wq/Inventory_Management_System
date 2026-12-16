
def validate_product_id(product_id):
    if not product_id.isdigit():
        raise ValueError("Product ID must contain numbers only")


def validate_name(name):
    if not name.strip():
        raise ValueError("Product name cannot be empty")


def validate_price(price):
    if price <= 0:
        raise ValueError("Price must be greater than zero")


def validate_quantity(quantity):
    if quantity < 0:
        raise ValueError("Quantity cannot be negative")
