
from selenium.webdriver.common.by import By
from selenium.webdriver.support.ui import Select
import time


def test_sort_products_low_to_high(driver):
    driver.get("https://www.saucedemo.com/")

    driver.find_element(By.ID, "user-name").send_keys("standard_user")
    driver.find_element(By.ID, "password").send_keys("secret_sauce")
    driver.find_element(By.ID, "login-button").click()

    time.sleep(2)

    sort_dropdown = driver.find_element(By.CLASS_NAME, "product_sort_container")
    Select(sort_dropdown).select_by_value("lohi")

    time.sleep(2)

    price_elements = driver.find_elements(By.CLASS_NAME, "inventory_item_price")
    prices = [float(price.text.replace("$", "")) for price in price_elements]

    assert prices == sorted(prices)

    time.sleep(3)
