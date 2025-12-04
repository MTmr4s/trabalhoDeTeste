package pages;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.time.Duration;

public class TipoAtendimentoPage  extends BasePage{


    @FindBy(xpath = "/html/body/div/div[3]/div/div[3]/div/div[2]/a")
    private WebElement btnAtendimento;

    @FindBy(xpath = "/html/body/div/form/button[1]")
    private WebElement btnCriarAtendimento;

    @FindBy(id = "nomeAtendimento")
    private WebElement txtNomeAtendimento;


    @FindBy(xpath = "/html/body/div/form[1]/input[4]")
    private WebElement btnEnviarAtendimento;

    public TipoAtendimentoPage(WebDriver driver) {super(driver);}

    public TipoAtendimentoPage clicarAtendimento(){
        btnAtendimento.click();
        return this;
    }

    public TipoAtendimentoPage clicarCriarAtendimento(){
        btnCriarAtendimento.click();
        return this;
    }

    public TipoAtendimentoPage informarAtendimento( String aten){
        txtNomeAtendimento.sendKeys( aten );
        return this;
    }








}
