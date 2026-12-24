# Conversor de Moedas

Aplicativo em **Flutter** que converte valores entre Real, Dólar e Euro usando as cotações atuais buscadas em uma API de finanças.

Projeto desenvolvido durante os estudos de Flutter, trabalhando com requisições HTTP, consumo de API REST e atualização de campos em tempo real.

## Funcionalidades

- **Conversão entre Real, Dólar e Euro** com cotações de compra atualizadas, buscadas na API de finanças da HG Brasil ao abrir o app
- **Conversão em tempo real**: ao digitar um valor em qualquer um dos três campos, os outros dois são recalculados automaticamente
- **Limpeza conjunta**: apagar o valor de um campo limpa os demais
- **Estados de carregamento e erro** exibidos enquanto as cotações são buscadas ou caso a requisição falhe

## Tecnologias

- [Flutter](https://flutter.dev) / Dart
- `http` — requisições à API de cotações

## Como rodar

Pré-requisito: [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado.

```bash
git clone https://github.com/obrunobsilva/conversor-de-moedas.git
cd conversor-de-moedas
flutter pub get
flutter run
```

## Autor

Desenvolvido por **Bruno Silva** — Flutter Developer | AI Engineer.

- Instagram: [@obrunobsilva](https://instagram.com/obrunobsilva)
- LinkedIn: [@obrunobsilva](https://www.linkedin.com/in/obrunobsilva)
