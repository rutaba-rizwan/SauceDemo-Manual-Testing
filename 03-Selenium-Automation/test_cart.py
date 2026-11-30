
from selenium.webdriver.common.by import By
import time


def test_add_and_remove_product_from_cart(driver):
    driver.get("https://www.saucedemo.com/")

    driver.find_element(By.ID, "user-name").send_keys("standard_user")
    driver.find_element(By.ID, "password").send_keys("secret_sauce")
    driver.find_element(By.ID, "login-button").click()

    time.sleep(3)

    driver.find_element(By.ID, "add-to-cart-sauce-labs-backpack").click()
    time.sleep(2)

    cart_badge = driver.find_element(By.CLASS_NAME, "shopping_cart_badge")
    assert cart_badge.text == "1"

    driver.find_element(By.CLASS_NAME, "shopping_cart_link").click()
    time.sleep(2)

    product = driver.find_element(By.CLASS_NAME, "inventory_item_name")
    assert product.text == "Sauce Labs Backpack"

    driver.find_element(By.ID, "remove-sauce-labs-backpack").click()
    time.sleep(2)

    assert len(driver.find_elements(By.CLASS_NAME, "cart_item")) == 0

    time.sleep(3)
