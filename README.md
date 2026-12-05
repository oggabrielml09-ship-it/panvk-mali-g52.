# PanVK G52 MC2 - Hot 50i (experimental)

Projeto experimental para investigar e adaptar o PanVK/Kbase ao Infinix Hot 50i.

## Dispositivo-alvo

| Item | Alvo |
|---|---|
| Aparelho | Infinix Hot 50i |
| SoC | MediaTek Helio G81 |
| GPU | ARM Mali-G52 MC2 (Bifrost, arch 7) |
| Android | 14 |
| Vulkan do sistema | 1.1 |
| RAM física | 4 GB |

Esses dados descrevem o aparelho de teste informado. A versão exata do kernel, a UAPI Kbase e os recursos expostos pelo firmware ainda precisam ser coletados antes de compilar uma variante específica.

## Objetivo

Investigar uma variante de PanVK que consiga inicializar corretamente no caminho proprietário **Mali Kbase/JM** do aparelho e, depois, medir estabilidade e desempenho em cargas reais.

O foco inicial é compatibilidade e diagnóstico. Não serão anunciados ganhos de FPS sem medições reproduzíveis.

## Estado atual

- [x] Repositório criado e perfil do dispositivo documentado.
- [ ] Identificar versão do kernel e UAPI Kbase do Hot 50i.
- [ ] Comparar o caminho Kbase/JM com os projetos públicos de referência.
- [ ] Preparar build reproduzível para Android/AArch64.
- [ ] Validar Vulkan básico (enumeration, compute e apresentação).
- [ ] Testar integração no launcher usado pelo GTA V.
- [ ] Medir FPS, uso de RAM, temperatura e estabilidade.
- [ ] Publicar pacote somente após build e testes reais.

**Ainda não existe um binário próprio neste repositório.** Não instale arquivos fictícios nem substitua o driver do sistema por um pacote não validado.

## Referências técnicas

- [Mesa](https://gitlab.freedesktop.org/mesa/mesa)
- [PanVK Kbase/JM para Mali-G52](https://github.com/LukeValen/panvk-mali-g52)
- [PanVK Bifrost do Soulexit](https://github.com/soulexit/panvk-bifrost-soulexit)
- [Documentação Android NDK](https://developer.android.com/ndk)

Os projetos de referência têm alvos, kernels e níveis de maturidade diferentes. O fato de um driver funcionar em outro Mali-G52 não garante compatibilidade com o Hot 50i.

## Regras do projeto

1. Não anunciar suporte ou ganho de desempenho sem teste no Hot 50i.
2. Não forçar recursos Vulkan que o driver não implementa.
3. Não incluir bibliotecas proprietárias ou blobs sem licença/autorização.
4. Preservar o driver original e oferecer instruções de reversão antes de qualquer teste.
5. Priorizar estabilidade e consumo de memória, já que o aparelho tem 4 GB de RAM.

## Como contribuir com um teste

Abra uma issue com:
- versão do Android e número da compilação;
- versão do kernel (sem dados pessoais);
- nome e versão do launcher;
- driver selecionado;
- resultado de Vulkaninfo ou relatório equivalente;
- FPS médio/mínimo, resolução e configurações;
- log de falha, removendo identificadores pessoais.

## Aviso

Este é um projeto de engenharia reversa/compatibilidade experimental, sem vínculo com ARM, MediaTek, Infinix ou Rockstar Games. PanVK não transforma a GPU em hardware mais potente; qualquer melhora depende de gargalos reais no driver e precisa ser medida.
