# Coleta de diagnóstico do Hot 50i

O script `tools/collect-hot50i-info.sh` é somente leitura. Ele coleta versão do Android/kernel, nós de dispositivo Mali/Kbase visíveis ao Termux, bibliotecas Vulkan e memória disponível. Não altera o sistema.

## Executar no Termux

1. Instale o Termux por uma fonte confiável, se ainda não tiver.
2. Baixe o script deste repositório ou copie seu conteúdo para `collect-hot50i-info.sh`.
3. Execute:

```sh
chmod +x collect-hot50i-info.sh
./collect-hot50i-info.sh
```

O arquivo `$HOME/hot50i-panvk-diagnostics.txt` será criado. Revise antes de compartilhar. Algumas informações podem não aparecer sem permissões elevadas; isso é esperado e não é motivo para tentar root.

## Por que isso é necessário

O PanVK Kbase/JM depende da interface exposta pelo driver de kernel. Dois aparelhos com Mali-G52 MC2 podem usar versões diferentes de kernel, UAPI Kbase, alocador/gralloc e integração Vulkan. Sem identificar essas diferenças, um binário compilado para outro telefone pode falhar ao iniciar ou travar o aparelho.

## Critério para produzir um APK/ZIP

Não publicar pacote instalável até:
- identificar a interface Kbase do Hot 50i;
- confirmar a base Mesa e os patches compatíveis;
- compilar para AArch64/Android;
- validar enumeração Vulkan, renderização e apresentação;
- testar o pacote no launcher sem substituir o driver de fábrica.

Um build que apenas compila não é considerado pronto. O artefato precisa passar testes no aparelho-alvo.
