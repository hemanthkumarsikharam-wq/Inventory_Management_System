from inventory.operations import InventoryManager

manager = InventoryManager()


def main():

    while True:

        print("\n================================")
        print("   INVENTORY MANAGEMENT SYSTEM")
        print("================================")

        print("1. Add Product")
        print("2. View Products")
        print("3. Search Product")
        print("4. Update Product")
        print("5. Delete Product")
        print("6. Manage Stock")
        print("7. Generate Report")
        print("8. Exit")

        try:
            choice = int(input("\nEnter your choice: "))

            if choice == 1:
                manager.add_product()

            elif choice == 2:
                manager.view_products()

            elif choice == 3:
                manager.search_product()

            elif choice == 4:
                manager.update_product()

            elif choice == 5:
                manager.delete_product()

            elif choice == 6:
                manager.manage_stock()

            elif choice == 7:
                manager.generate_report()

            elif choice == 8:
                print("Thank you for using Inventory Management System!")
                break

            else:
                print("Invalid choice! Try again.")

        except ValueError:
            print("Please enter a valid number.")


if __name__ == "__main__":
    main()