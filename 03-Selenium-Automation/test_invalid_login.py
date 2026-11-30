from selenium.webdriver.common.by import By
import time


def test_invalid_login(driver):
    driver.get("https://www.saucedemo.com/")
    time.sleep(2)

    driver.find_element(By.ID, "user-name").send_keys("standard_user")
    time.sleep(1)

    driver.find_element(By.ID, "password").send_keys("wrong_password")
    time.sleep(1)

    driver.find_element(By.ID, "login-button").click()
    time.sleep(2)

    error_message = driver.find_element(
        By.CLASS_NAME, "error-message-container"
    ).text

    assert "Username and password do not match" in error_message

    time.sleep(3)