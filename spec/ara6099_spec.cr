require "./spec_helper"

describe Ara6099 do
  it "calculates the deterministic demo" do
    r = Ara6099.demo
    r[0].should be_close(0.0, 0.01)
    r[1].should be_close(0.0, 0.01)
    r[2].should be_close(98.0, 0.01)
    r[3].should be_close(100.0, 0.01)
  end

  it "matches a hand-checked case" do
    # remaining 20-5=15; needed 15/5=3 per period; projected 5+2*5=15; progress 5/20*100=25
    r = Ara6099.calculate(20.0, 5.0, 2.0, 5.0, 1)
    r[0].should be_close(15.0, 0.01)
    r[1].should be_close(3.0, 0.01)
    r[2].should be_close(15.0, 0.01)
    r[3].should be_close(25.0, 0.01)
  end

  it "embeds the whole 60xx family with search and theme/role filters" do
    page = Ara6099::PAGE
    Ara6099::AGENTS.should eq(98)
    page.should contain(%("n": 6001))
    page.should contain(%("n": 6050))
    page.should contain(%("n": 6091))
    page.should contain(%("n": 6098))
    page.should_not contain(%("n": 5999))
    page.should_not contain(%("n": 6000))
    page.should contain(%(id="q"))
    page.should contain(%(id="theme"))
    page.should contain(%(id="role"))
    page.should contain(%(id="counts"))
    page.should contain("https://github.com/allyxzs/ara")
  end

  it "is educational: does not replace a qualified professional or emergency services, local export/import" do
    page = Ara6099::PAGE
    page.should contain("does not replace a qualified professional or emergency services")
    page.should contain("Não substitui profissional habilitado nem serviços de emergência")
    page.should contain("No reemplaza a un profesional calificado ni a los servicios de emergencia")
    page.should contain(%(id="expbtn"))
    page.should contain(%(id="impfile"))
    File.read("README.md").should contain("does not replace a qualified professional or emergency services")
    File.read("README.pt-BR.md").should contain("Não substitui profissional habilitado nem serviços de emergência")
    File.read("README.es.md").should contain("No reemplaza a un profesional calificado ni a los servicios de emergencia")
  end

  it "applies the pace factor to the projection" do
    # variant 3 factor 1.45: projected 5 + 2*1.45*5 = 19.5
    Ara6099.calculate(20.0, 5.0, 2.0, 5.0, 3)[2].should be_close(19.5, 0.01)
  end

  it "rejects negative inputs and bad variants" do
    expect_raises(ArgumentError) { Ara6099.calculate(-1.0, 1.0, 1.0, 1.0) }
    expect_raises(ArgumentError) { Ara6099.calculate(1.0, 1.0, 1.0, 1.0, 9) }
  end

  it "serves a trilingual page (EN default, PT, ES) with a saved preference" do
    page = Ara6099::PAGE
    page.should contain(%("en"))
    page.should contain(%("pt"))
    page.should contain(%("es"))
    page.should contain("localStorage")
    page.should contain(%(data-lang="pt"))
    page.should contain(%(data-lang="es"))
    page.should contain(Ara6099::NAME_PT)
    page.should contain(Ara6099::NAME_ES)
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
    File.exists?("README.pt-BR.md").should be_true
    File.exists?("README.es.md").should be_true
  end

  it "is an accessibility example: skip link, visible focus, aria-live, reduced motion, alt text" do
    page = Ara6099::PAGE
    page.should contain(%(class="skip"))
    page.should contain(":focus-visible")
    page.should contain(%(aria-live="polite"))
    page.should contain("prefers-reduced-motion")
    page.should contain(%(role="img"))
    File.read("README.md").should contain("![demo](assets/demo.gif)")
    File.read("README.md").should contain(%(alt="))
  end

  it "renders a deterministic chart" do
    Ara6099.grafico_svg.should eq(Ara6099.grafico_svg)
    Ara6099.grafico_svg.should contain("<svg")
  end
end
