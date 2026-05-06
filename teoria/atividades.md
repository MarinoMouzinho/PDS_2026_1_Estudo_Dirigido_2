# Atividades Propostas - Convolução e Sistemas LTI

**Curso:** Engenharia da Computação
**Disciplina:** Processamento Digital de Sinais
**Docente:** Moacy Pereira da Silva
**Discente:** Marino Paulino Mouzinho da Silva

---

## Atividade 1 – Interpretação conceitual

### 1) O que significa afirmar que um sistema é linear e invariante no tempo?

Significa dizer que a saída para uma combinação linear de entradas é a mesma combinação linear das saídas individuais e que se houver um deslocamento na entrada, vai produzir um deslocamento igual na saída daquele sistema, sem alterar a forma de onda.

### 2) Por que a resposta ao impulso é suficiente para caracterizar um sistema LTI?

Porque qualquer sinal discreto pode ser escrito como uma soma ponderada de impulsos deslocados. Como o sistema é linear e invariante, a saída será a mesma soma ponderada das respostas ao impulso deslocadas. Conhecendo \( h[n] \), se conhece a saída para qualquer entrada.

### 3) Qual o significado físico da convolução em sistemas discretos?

A convolução representa a forma como o sistema combina a entrada com sua resposta ao impulso, evidenciando a saída é influenciada por valores passados.

### 4) Qual a diferença entre resposta transitória e regime permanente?

- Transitório: comportamento inicial do sistema após aplicação de uma entrada
- Regime permanente: comportamento do sistema estabilizado

### 5) O que se entende por sistema causal?

É um sistema que depende de valores de entrada do presente e do passado.

### 6) O que se entende por sistema estável?

É um sistema em que entradas limitadas produzem apenas saídas limitadas, também chamado de sistema BIBO estável.

---

## Atividade 2 – Cálculo manual de convolução

$$
x[n] = \{1,2,1\}; h[n] = \{1,1\}
$$

### 1) Calcule manualmente a convolução $y[n] = x[n] ∗ h[n]$.

- \( y[0] = x[0]h[0] = 1\cdot1 = 1 \)
- \( y[1] = x[0]h[1] + x[1]h[0] = 1\cdot1 + 2\cdot1 = 3 \)
- \( y[2] = x[1]h[1] + x[2]h[0] = 2\cdot1 + 1\cdot1 = 3 \)
- \( y[3] = x[2]h[1] = 1\cdot1 = 1 \)

### 2) Apresente o resultado em forma de sequência.

\( y[n] = \{1, 3, 3, 1\} \).

### 3) Explique o significado do resultado obtido.

A entrada original, de duração 3, foi “alongada” para 4 amostras devido ao efeito do sistema. O valor central 2 foi reforçado, gerando uma saída com forma triangular simétrica.

---

## Atividade 3 – Sistema descrito por equação de diferenças

$$
y[n] = 0.8y[n-1] + x[n]
$$condição inicial nula e entrada impulso $x[n] = δ[n]$.

### 1) Determine os primeiros valores de $h[n]$ para $0 ≤ n ≤ 5$
- \( n=0: h[0] = 0.8\cdot0 + 1 = 1 \)
- \( n=1: h[1] = 0.8\cdot1 + 0 = 0.8 \)
- \( n=2: h[2] = 0.8\cdot0.8 + 0 = 0.64 \)
- \( n=3: h[3] = 0.8\cdot0.64 + 0 = 0.512 \)
- \( n=4: h[4] = 0.8\cdot0.512 + 0 = 0.4096 \)
- \( n=5: h[5] = 0.8\cdot0.4096 + 0 = 0.32768 \)

### 2) A partir da resposta ao impulso obtida, discuta se o sistema parece ser estável.

O módulo de \( h[n] = (0.8)^n u[n] \) decai exponencialmente.

\( \sum_{n=0}^{\infty} (0.8)^n = \frac{1}{1-0.8} = 5 < \infty \), logo o sistema é BIBO estável.

### 3) Verifique se o sistema é causal.

O sistema é causal, pois ele depende apenas de valores passados  \( y[n-1] \) e presentes \( x[n] \). 

---

## Atividade 4 – Implementação computacional da convolução

Todas as respostas são baseadas na execução dos scripts `atividade2_4_conv.m` e `atividade2_4_novo_x.m`, presentes na pasta `/simulações`.

### 1) Execute o código e compare o resultado com o cálculo manual.

O resultado do comando `conv (x , h)` foi `1 3 3 1`, idêntico ao cálculo manual.

### 2) Explique a forma do sinal de saída obtido.

![Imagem](../resultados/atividade2_4.png)

O sinal de saída cresce até um pico central e depois decai, ou seja, semelhante a um triângulo. A convolução de duas sequências de valores positivos e formatos “retangulares” produz uma sequência simétrica que representa uma soma ponderada acumulativa.

### 3) Modifique a entrada para $x[n] = {1, 1, 1, 1}$ e interprete o novo resultado. 

Para \( x[n] = \{1, 1, 1, 1\} \), a convolução com \( h[n] = \{1, 1\} \) resulta na sequência: \( \{1, 2, 2, 2, 1\} \)

![Imagem](../resultados/atividade2_4_novo_x.png)

Cada amostra 1 da entrada gera dois pulsos (1 e 1 deslocados). A sobreposição mantém um patamar constante no meio (valor 2) e bordas com valor 1, funcionando como uma média móvel de duas amostras.

---

## Atividade 5 – Suavização de sinais

$$x[n] = \{2, 5, 4, 6, 8, 7, 5, 4\}$$

$$h[n] = \frac{1}{3}\{1, 1, 1\}$$

Todas as respostas são baseadas na execução do script `atividade2_5_suavizacao.m`, presente na pasta `/simulações`.

### 1) Realize a convolução entre $x[n]$ e $h[n]$.

Resultado: \( \approx [0.67, 2.33, 3.67, 5.00, 6.00, 7.00, 6.67, 5.67, 4.33, 2.67, 1.33] \)  

### 2) Apresente o gráfico do sinal original e do sinal filtrado.
**Sinal Original:**
![Original](../resultados/atividade2_5_original.png)

**Sinal Filtrado:**
![Filtrado](../resultados/atividade2_5_suavizacao.png)

### 3) Explique por que esse filtro atua como suavizador.

Esse filtro funciona como suavizador, pois ele substitui cada amostra pela média dela com suas vizinhas. Como os ruídos variam muito de uma amostra para outra, a média local reduz essas variações, atenuando altas frequências e suavizando o sinal.

---

## Atividade 6 – Análise de estabilidade e causalidade

### a) $y[n] = x[n] + x[n − 1]$

Este sistema é causal, pois a saída depende apenas do presente $x[n]$ e passado $x[n-1]$.

\( h[n] = \delta[n] + \delta[n-1] \), a soma dos valores absolutos \( = 2 < \infty \), portanto é BIBO estável.

### b) $y[n] = x[n + 1]$

Não é causal, pois depende de valor futuro.

\( h[n] = \delta[n+1] \), a soma dos valores absolutos \( = 1 < \infty \), portanto é estável.

### c) $h[n] = (0.5)^nu[n]$

É causal, pois  resposta ao impulso é zero para \( n < 0 \).

\( \sum_{n=0}^{\infty} (0.5)^n = 2 < \infty \), estável.

### d) $h[n] = 2^nu[n]$

É causal, pois \( h[n]=0 \) para \( n<0 \).

Não é estável, pois entradas limitadas podem gerar saídas ilimitadas já que \( \sum_{n=0}^{\infty} 2^n \) diverge

---

## Desafio Proposto

Para diminuir o problema de ruídos em medições de sensores, podemos usar um filtro de média móvel junto com a operação de convolução. A resposta ao impulso desse filtro é uma sequência de números iguais, ela funciona de modo que cada ponto do sinal de entrada seja substituído por uma média feita entre ele e seus vizinhos mais próximos.

A suavização acontece exatamente por causa dessa média local feita. O que sobra é a tendência principal da medição, sem as trepidações causadas pelo ruído.

Entretanto, o sinal filtrado sofre um pequeno atraso em relação ao sinal original, porque ele depende de valores anteriores e, às vezes, posteriores, para fazer a média. Além disso, nas primeiras e últimas amostras, como a média não consegue usar todos os vizinhos, o resultado nessas extremidades fica distorcido. Por fim, se o sinal tiver alguma mudança brusca que seja importante, como um pico de informação, o filtro também pode suavizar demais e esconder esse detalhe.