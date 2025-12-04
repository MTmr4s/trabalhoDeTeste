import base.BaseTest;

import org.testng.annotations.Test;
import pages.CriarPerguntaPage;
import pages.CriarPublicoPage;
import pages.FazerCadastroPage;
import pages.TipoAtendimentoPage;


public class PesquisarProdutoTest extends BaseTest {

    @Test (priority = 1)
    public void validarCadastro(){
        FazerCadastroPage page = new FazerCadastroPage(getDriver());
        String resultadoFinal = page.clicarCadastrar1()
                .informarNome("Claudio Mras")
                .informarEmail("mmras6900@gmail.com")
                .informarUsername("Claudio")
                .informarSenha("12345")
                .informarNumero("(51)999999999")
                .clicarCadastrar2()
                .informarUsuario("Claudio")
                .informarSenha("12345")
                .clicarLogin().toString();
    }

    @Test (priority = 2)
    public void validarCriacaoDePublico(){
        CriarPublicoPage page = new CriarPublicoPage(getDriver());
        String resultado= page.clicarPublico()
                .clicarCriarPublico()
                .informarNomePublico("Teste")
                .clicarEnviar().toString();
    }

   @Test (priority = 3)
    public void validarCriacaoDePergunta(){
        CriarPerguntaPage page = new CriarPerguntaPage(getDriver());
        String resultadoPergunta = page.clicarCriarPergunta()
                .clicarAdicionarPergunta()
                .descricaoPergunta("Quero saber qual é o o nivel escolar que preciso")
                .enviar()
                .clicarVoltar()
                .clicarVoltar().toString();
    }


}



