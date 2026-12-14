/*
 * 「AIが書いたコードを読む練習5」でClaudeが出してきたコード
 *　C++20のコード
 *  
 */

#include <iostream>
#include <vector>
#include <ranges>   // C++20

int main() {
    std::vector<int> arr = {10, 20, 30, 40, 50};

    // 1. インデックスを使う（符号なし整数のアンダーフローに注意）
    std::cout << "インデックス: ";
    for (std::size_t i = arr.size(); i-- > 0; ) {
        std::cout << arr[i] << " ";
    }
    std::cout << "\n";

    // 2. 逆イテレータを使う
    std::cout << "逆イテレータ: ";
    for (auto it = arr.rbegin(); it != arr.rend(); ++it) {
        std::cout << *it << " ";
    }
    std::cout << "\n";

    // 3. C++20 の std::views::reverse を使う（いちばん読みやすい）
    std::cout << "views::reverse: ";
    for (int x : arr | std::views::reverse) {
        std::cout << x << " ";
    }
    std::cout << "\n";

    // 4. 通常の配列（C配列）の場合
    int carr[] = {1, 2, 3, 4, 5};
    int n = sizeof(carr) / sizeof(carr[0]);
    std::cout << "C配列: ";
    for (int i = n - 1; i >= 0; --i) {
        std::cout << carr[i] << " ";
    }
    std::cout << "\n";

    return 0;
}