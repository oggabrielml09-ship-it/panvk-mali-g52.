# Perfil técnico: Infinix Hot 50i

## Dados conhecidos

- SoC: MediaTek Helio G81
- GPU: Mali-G52 MC2, arquitetura Bifrost
- Android: 14
- Vulkan do driver de fábrica: 1.1
- RAM física: 4 GB
- Uso pretendido: launcher Android para um port não oficial de GTA V

## Dados ainda necessários para uma compilação compatível

- `uname -a`: versão completa do kernel.
- Versão da UAPI Kbase exposta pelo driver.
- Identificação do dispositivo GPU e limites de memória.
- ABI do pacote/loader usado pelo launcher.
- Logs Vulkan do próprio launcher, sem dados pessoais.

## Observação importante

Não presumir que o Infinix Hot 50i usa a mesma versão de kernel, UAPI ou implementação de gralloc do Xiaomi Redmi 13C ou do Vivo V21s. O nome comercial da GPU não é suficiente para escolher um binário.

## Plano de validação

1. Confirmar detecção do dispositivo e criação da instância Vulkan.
2. Confirmar seleção do driver alternativo no launcher.
3. Rodar teste simples de compute e renderização.
4. Testar estabilidade por 10 a 15 minutos.
5. Só então medir GTA, sempre comparando com o driver atual sob as mesmas condições.
