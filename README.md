# Qt Bridge for Rust Factorize

入力した数を素因数分解して、素因数を色の付いたタイルで並べるアプリです。
[Qt Bridge for Rust](https://doc.qt.io/qtbridge-rust/qtbridge/index.html) を使って、Rust の構造体を QML の画面につないでいます。
C++ のコードはありません。

![入力欄に 2026、その下に 2 と 1013 の 2 枚のタイルが並ぶ](factorize.png)

タイルは、小さい素因数から順に 1 枚ずつ現れ、同じ素因数はいつも同じ色になります。
素数を入力すると、タイルは 1 枚だけになり、その下に「素数です！」と出ます。

## ファイル

| ファイル | 中身 |
|---|---|
| `Cargo.toml` | 依存は `qtbridge` の 1 行だけです |
| `src/main.rs` | 素因数分解をする構造体 `Factorizer` と、`main` 関数。素因数は `Vec<i32>` のプロパティで QML に渡します |
| `src/Main.qml` | 画面。`Factorizer` を QML の型として使い、素因数のリストを `Repeater` で並べます |

## 必要なもの

- Qt 6.10 以降
- C++ のコンパイラ（`qtbridge` に入っている C++ のコードをビルドするため）
- Rust 1.88 以降

## ビルドと実行

Qt の場所は、ビルドのときに、`PATH` にある `qmake` で探されます。
インストーラーで入れた Qt を Linux で使うときは、実行時のために、Qt の `lib` を `LD_LIBRARY_PATH` に入れます。

```sh
export PATH=$HOME/Qt/6.12.1/gcc_64/bin:$PATH
export LD_LIBRARY_PATH=$HOME/Qt/6.12.1/gcc_64/lib
cargo run
```

Windows では、Qt の `bin` を `PATH` に入れます。ビルドのときの `qmake` と、実行時の DLL の両方が、これで見つかります。

```bat
set PATH=C:\Qt\6.12.1\msvc2022_64\bin;%PATH%
cargo run
```

最初のビルドでは、依存するクレートをダウンロードしてコンパイルします。手元では、Linux で 2 分ほど、Windows で 5 分ほどかかりました。

## 確かめた環境

Qt 6.12.1 と `qtbridge` 0.4.1 で、次の 2 つの環境で動かしました。

- Linux（Ubuntu 24.04）、Rust 1.100.1
- Windows 11、MSVC 2022、Rust 1.92.0

macOS では試していません。

## 注意

- Qt Bridge for Rust は、まだ Technology Preview です。バージョンが上がると、書き方が変わることがあります
- `#[qslot]` の関数の中でパニックすると、アプリが終了します。`main.rs` の `divisor <= rest / divisor` を `divisor * divisor <= rest` と書くと、2147483647 を入力したときに掛け算が桁あふれして、デバッグビルドではそうなります
- QML は `include_bytes!` で実行ファイルに埋め込まれます。QML だけを直したときも、ビルドし直します
