# Preparação da compilação universal para o Hot 50i

## Objetivo

Gerar um artefato Android/Bionic AArch64 do PanVK universal v6-v14, com o caminho Mali Kbase/JM Bifrost v7 necessário à Mali-G52 MC2. O build é experimental e não é específico nem validado no Infinix Hot 50i.

## Fonte e reprodutibilidade

O workflow `.github/workflows/build-panvk-universal.yml` fixa o código-fonte do projeto universal em:

- Repositório: https://github.com/zenithblue-oss/panvk-kbase-android
- Commit: `3c82008657f3edd44cc5fbed4c2f80f8a29c90fc` (tag `panvk-kbase-v26.3.1`)
- Mesa: commit fixado pelo `sources.lock` upstream.
- Preparação: `scripts/prepare-rc5-tree.sh`, com patch series universal CSF/JM até `jm-v7-wip 0175`.
- Compilação: Android NDK r30, ABI AArch64, Android API 29.
- Perfil de build: `g615-v11-csf` é usado pelo script upstream para construir a árvore universal preparada; não significa que o Hot 50i tenha GPU G615.

## Execução

O workflow é iniciado automaticamente quando este arquivo de workflow é adicionado/alterado e também pode ser iniciado manualmente em GitHub Actions. Ele compila no runner Linux do GitHub, valida estaticamente ELF/ABI/ICD exports e publica o `.so`, SHA-256, proveniência e log como artifact.

## Limites

- O build ainda precisa concluir com sucesso no GitHub Actions.
- A validação estática não prova que o driver inicializa no telefone.
- O perfil Kbase real do Hot 50i (GPU ID, UAPI, frontend e permissões app-UID) continua sem confirmação.
- O kernel 5.10.246 do aparelho difere dos dispositivos G52 de referência.
- Não instalar o artefato antes de verificar o resultado do build e preparar uma forma de reversão do driver no launcher.
- Não há promessa de aumento de FPS; primeiro são necessários PanProbe e teste de estabilidade no Hot 50i.

## Artefato esperado

`hot50i-panvk-universal-v7-experimental` contendo:

- `libvulkan_panfrost.so`
- `SHA256SUMS.txt`
- `BUILD-PROVENANCE.txt`
- `android-bionic.log`
