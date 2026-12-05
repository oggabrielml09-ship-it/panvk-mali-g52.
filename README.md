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

Esses dados descrevem o aparelho de teste informado. Kernel reportado: `5.10.246-android12-9-00016-g101c234ed89f-ab15` (build de 20/04/2026). A versão exata da UAPI Kbase e os recursos expostos pelo firmware ainda não são conhecidos.

## Objetivo

Investigar uma variante de PanVK que consiga inicializar corretamente no caminho proprietário **Mali Kbase/JM** do aparelho e, depois, medir estabilidade e desempenho em cargas reais.

O foco inicial é compatibilidade e diagnóstico. Não serão anunciados ganhos de FPS sem medições reproduzíveis.

## Estado atual

- [x] Repositório criado e perfil do dispositivo documentado.
- [x] Confirmar kernel 5.10.246 e coletar GPU/driver por Device Info HW; [ ] identificar UAPI Kbase exata.
- [x] Comparar o caminho Kbase/JM com os projetos públicos de referência.
- [ ] Fixar commits e patches da base universal Kbase/JM v7 e preparar build reproduzível para Android/AArch64.
- [ ] Validar Vulkan básico (enumeration, compute e apresentação).
- [ ] Testar integração no launcher usado pelo GTA V.
- [ ] Medir FPS, uso de RAM, temperatura e estabilidade.
- [ ] Publicar pacote somente após build e testes reais.

**Ainda não existe um binário próprio neste repositório.** Não instale arquivos fictícios nem substitua o driver do sistema por um pacote não validado.

## Diagnóstico atualizado\n\nA análise está em [docs/KERNEL_510_FINDINGS.md](docs/KERNEL_510_FINDINGS.md). O kernel 5.10 não impede por si só o PanVK, mas há relatos upstream de falhas de autoteste em alguns aparelhos 5.10. Ainda não existe binário próprio compilado ou validado para este Hot 50i.\n\n## Referências técnicas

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


## Última coleta do aparelho

Device Info HW confirmou CPU MediaTek MT6769S, GPU ARM Mali-G52 MC2, OpenGL ES 3.2 (driver r32p1), Vulkan 1.1 e ABI arm64-v8a. O Android também reportou plataforma MT6768. A UAPI Kbase ainda não foi identificada; consulte `docs/KERNEL_510_FINDINGS.md` para as diferenças entre os projetos de referência e o Hot 50i.


## Compilação universal Android

O workflow [Build universal PanVK para Android](.github/workflows/build-panvk-universal.yml) foi preparado com fonte upstream fixada na tag `panvk-kbase-v26.3.1`, Mesa commit fixado pelo `sources.lock`, NDK r30 e ABI Android AArch64. A árvore universal inclui Bifrost v7/JM para Mali-G52. Consulte [docs/BUILD_UNIVERSAL.md](docs/BUILD_UNIVERSAL.md). O artefato é experimental e ainda não foi validado no Hot 50i.
