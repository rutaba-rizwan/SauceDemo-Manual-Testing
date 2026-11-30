from selenium.webdriver.common.by import By
import time


def test_successful_checkout(driver):

    # 1. Open website
    driver.get("https://www.saucedemo.com/")
    time.sleep(2)

    # 2. Login
    driver.find_element(By.ID, "user-name").send_keys("standard_user")
    driver.find_element(By.ID, "password").send_keys("secret_sauce")
    driver.find_element(By.ID, "login-button").click()

    time.sleep(3)

    # 3. Add product (same working logic as test_cart.py)
    driver.find_element(
        By.ID, "add-to-cart-sauce-labs-backpack"
    ).click()

    time.sleep(2)

    # Verify cart badge
    cart_badge = driver.find_element(
        By.CLASS_NAME, "shopping_cart_badge"
    )
    assert cart_badge.text == "1"

    # 4. Open cart
    driver.find_element(
        By.CLASS_NAME, "shopping_cart_link"
    ).click()

    time.sleep(2)

    # Verify product in cart
    product = driver.find_element(
        By.CLASS_NAME, "inventory_item_name"
    )
    assert product.text == "Sauce Labs Backpack"

    # 5. Checkout
    driver.find_element(By.ID, "checkout").click()
    time.sleep(2)

    # 6. Enter customer information
    driver.find_element(By.ID, "first-name").send_keys("Rutaba")
    driver.find_element(By.ID, "last-name").send_keys("QA")
    driver.find_element(By.ID, "postal-code").send_keys("75300")

    driver.find_element(By.ID, "continue").click()
    time.sleep(2)

    # 7. Verify order overview
    overview_product = driver.find_element(
        By.CLASS_NAME, "inventory_item_name"
    )
    assert overview_product.text == "Sauce Labs Backpack"

    # 8. Finish order
    driver.find_element(By.ID, "finish").click()
    time.sleep(2)

    # 9. Verify confirmation
    confirmation = driver.find_element(
        By.CLASS_NAME, "complete-header"
    ).text

    assert confirmation == "Thank you for your order!"

    time.sleep(3)
