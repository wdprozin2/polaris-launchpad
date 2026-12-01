# XEN Polaris 16G

Perfil comunitário para a RX 580 2048SP de 8 GB e 16 GB de RAM, derivado do Safe Mode do [RAZDA4A XEN](https://github.com/crossducking/RAZDA4A-XEN/tree/0a26c193cc1640f05fa392ee05fcd8f23bf68e42).

Abra o PowerShell na pasta deste projeto. Informe a pasta do seu jogo e a que contém o XEN com suas dependências.

~~~powershell
.\iniciar.ps1 -Jogo "D:\Jogos\GTA VI" -Motor "D:\Motores\XEN" -Verificar
.\iniciar.ps1 -Jogo "D:\Jogos\GTA VI" -Motor "D:\Motores\XEN"
~~~

O primeiro comando verifica a biblioteca Bink e os caminhos. O segundo inicia o perfil Series S. A pasta de dados e cache padrão é %LOCALAPPDATA%\xen-polaris-16g. Para usar um perfil existente, passe -Perfil com a pasta que contém data e cache.

## Resultados

- A biblioteca Bink2Scarlett.dll da instalação original restaurou a imagem no seletor PLAYER e na tela de carregamento. O launcher compara seu SHA-256 com a versão testada.
- Saída em 720p, escala 0,67, texturas limitadas a 512 px, geração de quadros desligada e limite de cópias de buffers reduzido de 1.280 para 896 MB. [Perfil completo](perfil.env)
- O DualShock 4 via USB respondeu como controle XInput usando DS4Windows.
- A execução chegou à sequência do prólogo. Nas oito amostras com mais de 400 desenhos por quadro, o painel indicou entre 5 e 19 FPS. Na última, sobraram 153 MiB de RAM. Houve travamentos e o controle do personagem na missão continua sem confirmação. [Medições](medicoes.csv)

## Interface em 720p (experimental)

Com o jogo fechado, guarde uma cópia de data/7952987A/storage/settings/settings.xml. Em uiResolution, defina width como 1280 e height como 720. As medições acima são anteriores a esse ajuste.
