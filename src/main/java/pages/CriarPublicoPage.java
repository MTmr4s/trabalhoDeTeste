package pages;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.time.Duration;

public class CriarPublicoPage extends BasePage{
    @FindBy(xpath = "/html/body/div/div[3]/div/div[2]/div/div[2]/a")
    private WebElement btnPublico;

    @FindBy(xpath = "/html/body/div/form/button[1]")
    private WebElement btnCriarPublico;

    @FindBy(id = "nomePublico")
    private WebElement txtNomePublico;

    @FindBy(xpath = "/html/body/div/form[1]/input[4]")
    private WebElement btnCriarPublicoCadastro;

    @FindBy(xpath = "/html/body/div/form[1]/input[4]")
    private WebElement btnEnviarPublico;

    public CriarPublicoPage(WebDriver driver) {super(driver);}


    public CriarPublicoPage clicarPublico(){
        btnPublico.click();
        return this;
    }

    public CriarPublicoPage clicarCriarPublico(){
        btnCriarPublico.click();
        return this;
    }

    public CriarPublicoPage informarNomePublico( String nome){
        txtNomePublico.sendKeys( nome );
        return this;
    }







}


