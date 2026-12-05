# Compatibilidade do kernel 5.10 do Hot 50i

## Dados confirmados

- Aparelho: Infinix Hot 50i
- SoC informado: MediaTek Helio G81
- GPU informada: Mali-G52 MC2, Bifrost v7 / JM
- Android: 14
- Kernel informado: `5.10.246-android12-9-00016-g101c234ed89f-ab15`
- Build do kernel: `#1 Mon Apr 20 13:08:01 UTC 2026`
- Vulkan do driver de fábrica: 1.1
- RAM física: 4 GB

## O que a pesquisa confirmou

1. O PanVK Kbase/JM público já suporta a família Bifrost v7, incluindo Mali-G52, e existe uso comprovado em um MediaTek Helio G80 com Mali-G52 MC2. Esse aparelho de referência, porém, usa kernel 4.14 e Kbase uAPI JM 11.27. Isso não comprova compatibilidade do Hot 50i.
2. A linha universal mais recente do projeto zenithblue-oss publica um driver Android AArch64 e cobre Bifrost v6/v7. A matriz pública também registra aparelhos com kernel 5.10, mas há uma observação específica de falhas nos autotestes em telefones com kernel 5.10, possivelmente ligadas à memória cacheada fornecida pelo kernel.
3. A seleção correta do perfil Kbase não pode ser feita apenas pelo número do kernel ou pelo nome comercial Mali-G52. O projeto upstream recomenda identificar conjuntamente arquitetura PanVK, GPU ID, frontend (JM/CSF) e versão da Kbase uAPI.
4. O Hot 50i usa a geração Bifrost/JM esperada para a Mali-G52 MC2, mas ainda não temos o GPU ID de hardware nem a versão da Kbase uAPI exposta pelo aparelho. O sufixo `android12` no nome do kernel não revela a versão da Kbase.

## Conclusão técnica atual

A base mais racional para uma compilação experimental é o PanVK Kbase universal para Android/AArch64, com perfil Bifrost v7 + JM. Não há evidência suficiente para criar um patch específico do Hot 50i ou afirmar que um binário já está compatível.

O kernel 5.10 é um risco conhecido de bring-up: o upstream documenta falhas de autoteste em alguns aparelhos 5.10 associadas possivelmente à memória cacheada. Isso precisa ser medido no Hot 50i antes de qualquer pacote ser chamado de funcional.

## O que ainda não pode ser descoberto remotamente

A versão exata da Kbase uAPI, GPU ID, propriedades de coerência/cache e permissões efetivas de `/dev/mali0` são expostas pelo aparelho, não codificadas de forma confiável na string da versão do kernel. Não existe consulta pública que permita inferir esses valores com segurança a partir de `5.10.246-android12-9`.

O coletor `tools/collect-hot50i-info.sh` foi ampliado para registrar nós sysfs e metadados Kbase/Mali que estejam legíveis sem root. Ele é somente leitura. Mesmo que esses arquivos não exponham a UAPI, o resultado evita inventar uma versão.

## Critério de entrega

Não produzir ZIP com nome de driver funcional antes de:
- identificar o GPU ID e a UAPI Kbase/JM;
- compilar a base Android/AArch64;
- passar enumeração Vulkan e testes de renderização/compute;
- validar apresentação no launcher;
- testar estabilidade no próprio Hot 50i.

Um binário universal de terceiros não deve ser renomeado como build personalizado deste projeto.


## Atualização após leitura do Device Info HW (05/12/2026)

O usuário confirmou no próprio aparelho:

- CPU/SoC exibido pelo app: **MT6769S**, fornecedor MediaTek, 8 núcleos (2×2,00 GHz Cortex-A75 + 6×1,70 GHz Cortex-A55).
- GPU: **Mali-G52 MC2**, fornecedor ARM.
- OpenGL ES: **3.2**, string de driver reportada: `v1.r32p1-01eac0...`.
- Vulkan: **1.1**.
- ABI: `arm64-v8a`.
- Propriedade `ro.board.platform`/plataforma retornada anteriormente: `MT6768`; `ro.soc.model`: `6769`.

A diferença de nomenclatura MT6768/MT6769S foi preservada como reportada. Não assumir que sejam identificadores intercambiáveis sem consultar propriedades adicionais ou documentação do fabricante.

## Referências upstream mais recentes

A investigação encontrou duas bases mais próximas:

1. **LukeValen/panvk-mali-g52**: projeto experimental para Mali-G52 MC2 / MT6769V-CZ (plataforma mt6768), Kbase/JM, Android 14, mas o alvo documentado usa kernel 4.19.191 e Kbase UAPI 11.38. É uma referência arquitetural muito próxima, não um binário validado para o Hot 50i.
2. **zenithblue-oss/panvk-kbase-android**: a linha RC4/mais recente declara suporte experimental Bifrost v7 (inclui G52) sobre Kbase/JM. A documentação registra testes básicos em Galaxy A06 com Helio G85, Mali-G52 MC2 r1, Android 14 e Kbase UAPI 11.38. O projeto também documenta que nem todas as funcionalidades Vulkan estão implementadas em v7 e que a validação é parcial.

Essas referências tornam plausível continuar pela base universal Kbase/JM v7, mas não eliminam a diferença crítica: a UAPI do Hot 50i permanece desconhecida e o kernel é 5.10.246, diferente do kernel 4.19 do alvo MT6769V/CZ.

## Decisão técnica

- Não usar Turnip/Adreno.
- Não copiar e executar scripts de build do projeto Redmi sem revisar caminhos absolutos, commits e patches.
- Usar a base universal Kbase/JM v7 como candidata principal para estudo/build, mantendo o projeto G52 específico como referência de implementação.
- Antes de empacotar, comparar as definições ioctl/UAPI usadas pela base com a UAPI real do Hot 50i, e executar os testes de probe/self-test. Se o aparelho não expuser os nós Kbase ao shell, não presumir que a interface esteja ausente: pode ser restrição de permissões.
- Nenhum aumento de FPS está garantido. O gargalo do GTA V pode continuar sendo CPU, RAM, GPU ou a camada de tradução do port.
