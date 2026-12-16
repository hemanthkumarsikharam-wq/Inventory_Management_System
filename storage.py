import json
import logging
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

PRODUCT_FILE = BASE_DIR / "products.json"
CONFIG_FILE = BASE_DIR / "config.json"

# Logging configuration
logging.basicConfig(
    filename=BASE_DIR / "application.log",
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s"
)


def load_products():
    try:
        with open(PRODUCT_FILE, "r") as file:
            return json.load(file)

    except FileNotFoundError:
        return []

    except json.JSONDecodeError:
        logging.error("Invalid JSON file")
        return []


def save_products(products):
    with open(PRODUCT_FILE, "w") as file:
        json.dump(products, file, indent=4)

    logging.info("Product data saved successfully")


def load_config():
    try:
        with open(CONFIG_FILE, "r") as file:
            return json.load(file)

    except (FileNotFoundError, json.JSONDecodeError):
        return {"low_stock_threshold": 5}