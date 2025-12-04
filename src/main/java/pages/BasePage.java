package pages;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.PageFactory;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.time.Duration;

public class BasePage {
    protected WebDriver driver;
    public BasePage(WebDriver driver) {
        this.driver = driver;
        PageFactory.initElements(driver, this);
    }
    @FindBy(xpath = "/html/body/div/form/input[6]")
    private WebElement btnEnviar;

    @FindBy(xpath = "/html/body/a")
    private WebElement btnVoltar;

    @FindBy(xpath = "/html/body/div/form[1]/input[4]")
    private WebElement btnEnviarPublico;




    public BasePage clicarVoltar(){
        btnVoltar.click();
        return this;
    }
    public BasePage enviar(){
        btnEnviar.click();
        aceitarAlert();
        return this;
    }

    public BasePage clicarEnviar(){
        btnEnviarPublico.click();
        aceitarAlert();
        return this;
    }

    public BasePage aceitarAlert(){
        WebDriverWait wait = new WebDriverWait(driver, Duration.ofSeconds(5));
        wait.until(ExpectedConditions.alertIsPresent());
        driver.switchTo().alert().accept();
        return this;
    }

}
