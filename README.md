# Valadares Digital 🟣🟡

Aplicativo oficial **Valadares Digital** desenvolvido em Flutter com paleta Roxo e Amarelo, preparado com pipeline de CI/CD via **GitHub Actions** para gerar automaticamente o `.aab` (Google Play Store) e o `.apk` (instalação direta).

## Identificadores do App
* **Package Name (Application ID):** `br.com.app.gpu2915750.gpu639f305430402029c93a06b5836634a0`
* **Target SDK:** 34 (Android 14)
* **Min SDK:** 21 (Android 5.0 Lollipop)

## Como funciona a compilação no GitHub Actions
Ao fazer o `git push` para a branch `main` ou `master` no GitHub:
1. O workflow `.github/workflows/build.yml` roda em uma máquina Ubuntu com Java 17 e Flutter 3.24.x.
2. Ele configura a chave de assinatura (Keystore) fixa de release.
3. Compila o `app-release.aab` e o `app-release.apk`.
4. Disponibiliza ambos para download na aba **Actions** > escolha a execução > seção **Artifacts**.
