package pages;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.devtools.v140.dom.model.DistributedNodesUpdated;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;


public class FazerCadastroPage extends BasePage {

    @FindBy(xpath = "/html/body/div/div/a/button")
    private WebElement btnCadastrar1;

    @FindBy(xpath = "/html/body/div/div/form/input[7]")
    private WebElement btnCadastrar2;

    @FindBy(xpath = "/html/body/div/div/form/input[4]")
    private WebElement btnLogin;

    @FindBy(id = "nome")
    private WebElement txNome;

    @FindBy(id = "email")
    private WebElement txEmail;

    @FindBy(id = "username")
    private WebElement txUsername;

    @FindBy(id = "senha")
    private WebElement txSenha;

    @FindBy(id = "telefone")
    private WebElement intTelefone;

    @FindBy(id = "usuario")
    private WebElement txUsuario;



    public FazerCadastroPage(WebDriver driver) {
        super(driver);
    }


    public FazerCadastroPage informarNome(String nome) {
        txNome.sendKeys(nome);
        return this;
    }


    public FazerCadastroPage informarEmail(String email) {
             txEmail.sendKeys(email);
             return this;
    }

    public FazerCadastroPage informarUsername(String username) {
        txUsername.sendKeys(username);
        return this;
    }

    public FazerCadastroPage informarSenha(String senha) {
        txSenha.sendKeys(senha);
        return this;
    }

    public FazerCadastroPage informarUsuario(String usuario) {
        txUsuario.sendKeys(usuario);
        return this;
    }

    public FazerCadastroPage informarNumero(String numero) {
        intTelefone.sendKeys(numero);
        return this;
    }

    public FazerCadastroPage clicarCadastrar1(){
        btnCadastrar1.click();
        return this;
    }

    public FazerCadastroPage clicarCadastrar2(){
        btnCadastrar2.click();
        return this;
    }

    public FazerCadastroPage clicarLogin(){
        btnLogin.click();
        return this;
    }



    }

