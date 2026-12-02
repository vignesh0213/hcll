import io.github.bonigarcia.wdm.WebDriverManager;
import org.openqa.selenium.*;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.apache.commons.io.FileUtils;

import java.io.File;
import java.io.IOException;
import java.time.Duration;

public class invalidcredentials {

    public static void main(String[] args) throws IOException {

        WebDriverManager.chromedriver().setup();
        WebDriver driver = new ChromeDriver();

        driver.manage().window().maximize();
        driver.get("https://github.com/login");

        WebDriverWait wait =
                new WebDriverWait(driver, Duration.ofSeconds(20));

        driver.findElement(By.id("login_field"))
                .sendKeys("invalidtestuser123456");

        wait.until(ExpectedConditions.elementToBeClickable(
                By.id("password"))).sendKeys("wrong123");

        driver.findElement(By.name("commit")).click();

        wait.until(ExpectedConditions.textToBePresentInElementLocated(
                By.id("js-flash-container"),
                "Incorrect username or password"));

        System.out.println("Invalid Credentials Detected");
        System.out.println("Test Case PASSED");

        TakesScreenshot ts = (TakesScreenshot) driver;
        File file = ts.getScreenshotAs(OutputType.FILE);

        FileUtils.copyFile(file,
                new File("./Screenshots/Image2.png"));

        System.out.println("Screenshot Saved Successfully!");
    }
}
