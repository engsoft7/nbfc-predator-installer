# NBFC Acer Predator G3-572

Configuração personalizada do **NoteBook FanControl (NBFC)** para o notebook **Acer Predator Helios 300 G3-572**.

## Recursos

* Curva personalizada de ventoinhas CPU e GPU.
* Ativação do controle EC (`ec_sys write_support=1`).
* Configuração automática do serviço NBFC no boot.
* Ajustes para melhorar refrigeração e controle térmico.

## Curva CPU

| Temperatura | Fan  |
| ----------- | ---- |
| 40°C        | 35%  |
| 50°C        | 50%  |
| 60°C        | 65%  |
| 70°C        | 80%  |
| 80°C        | 100% |

## Curva GPU

| Temperatura | Fan  |
| ----------- | ---- |
| 40°C        | 35%  |
| 50°C        | 50%  |
| 60°C        | 70%  |
| 70°C        | 85%  |
| 80°C        | 100% |

As curvas ficam em `Acer Predator G3-572.json`, que é o arquivo aplicado pelo instalador. Para mudar a curva, edite esse arquivo e rode o instalador de novo.

## Instalação

Baixe o repositório inteiro, porque o instalador usa o arquivo da curva que está ao lado dele:

```bash
git clone https://github.com/engsoft7/nbfc-predator-installer.git
cd nbfc-predator-installer
./instalar_nbfc_predator.sh
```

O perfil original fica guardado em `/usr/share/nbfc/configs/Acer Predator G3-572.backup.json`.

## Teste

Verificar status:

```bash
sudo nbfc status
```

Reiniciar serviço:

```bash
sudo systemctl restart nbfc_service
```

## Licença

O instalador (`instalar_nbfc_predator.sh`) e este README são distribuídos sob a licença MIT (`LICENSE`).

O arquivo `Acer Predator G3-572.json` é uma versão modificada do perfil que acompanha o NBFC, de autoria de Chandradeep Dey, com as curvas de ventoinha alteradas em 2026 por engsoft7. Ele segue a licença do NBFC, a GPL-3.0 (`LICENSES/GPL-3.0.txt`), e não a MIT.

- NoteBook FanControl: https://github.com/hirschmann/nbfc
- NBFC-Linux: https://github.com/nbfc-linux/nbfc-linux

