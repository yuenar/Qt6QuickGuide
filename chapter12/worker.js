// WorkerScript 后台计算脚本
.pragma library

function fibonacci(n) {
    if (n <= 1) return n;
    return fibonacci(n - 1) + fibonacci(n - 2);
}

// WorkerScript 消息处理函数
function calculateFibonacci(message) {
    var result = fibonacci(message.n);
    return { result: result };
}