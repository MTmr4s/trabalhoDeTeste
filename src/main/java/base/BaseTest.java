package base;
import org.openqa.selenium.WebDriver;

import org.openqa.selenium.edge.EdgeDriver;
import org.testng.annotations.BeforeClass;


public class BaseTest {
    public String driverPath;
    public String url;
    public WebDriver driver;

    @BeforeClass
    public void precond() {
        url = "http://localhost/FGTAS/controller/autenticaController.php?op=loginForm";
        driver = new EdgeDriver();
        driver.get( url );
        driver.manage().window().maximize();

    }

    protected WebDriver getDriver() {
        return driver;
    }


}
