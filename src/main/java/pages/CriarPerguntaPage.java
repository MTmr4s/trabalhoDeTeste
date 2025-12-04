package pages;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;


public class CriarPerguntaPage extends BasePage {

    @FindBy(xpath = "/html/body/table/tbody/tr[2]/td[4]/a")
    private WebElement btnCriarPergunta;

    @FindBy(xpath = "/html/body/div/form/button[1]")
    private WebElement btnAdicionarPergunta;

    @FindBy(id = "perguntaDescricao")
    private WebElement txtDescricao;



    public CriarPerguntaPage(WebDriver driver) {super(driver);}



    public CriarPerguntaPage clicarCriarPergunta(){
        btnCriarPergunta.click();
        return this;
    }

    public CriarPerguntaPage clicarAdicionarPergunta(){
        btnAdicionarPergunta.click();
        return this;
    }


    public CriarPerguntaPage descricaoPergunta(String pergunta){
        txtDescricao.sendKeys( pergunta );
        return this;
    }



}
