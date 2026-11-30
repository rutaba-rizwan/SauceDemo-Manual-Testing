from selenium.webdriver.common.by import By
import time


def test_valid_login(driver):
    driver.get("https://www.saucedemo.com/")
    time.sleep(2)

    driver.find_element(By.ID, "user-name").send_keys("standard_user")
    time.sleep(2)
    driver.find_element(By.ID, "password").send_keys("secret_sauce")
    time.sleep(2)
    driver.find_element(By.ID, "login-button").click()
    time.sleep(2)

    assert "inventory" in driver.current_url
    assert driver.find_element(By.CLASS_NAME, "title").text == "Products"

    driver.save_screenshot("pictures/02_Login_Success.png")

    time.sleep(3)
    