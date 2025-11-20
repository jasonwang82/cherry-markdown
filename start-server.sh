#!/bin/bash

# 在线文档编辑器启动脚本

echo "🚀 正在启动在线文档编辑器..."
echo ""
echo "请选择启动方式："
echo "1. Python HTTP 服务器 (端口 8000)"
echo "2. Node.js http-server (端口 8000)"
echo "3. PHP 内置服务器 (端口 8000)"
echo ""
read -p "请输入选项 (1-3，默认 1): " choice

choice=${choice:-1}

case $choice in
  1)
    if command -v python3 &> /dev/null; then
      echo "✅ 使用 Python 3 启动服务器..."
      echo "📝 访问地址: http://localhost:8000/online-doc-app.html"
      echo "按 Ctrl+C 停止服务器"
      python3 -m http.server 8000
    elif command -v python &> /dev/null; then
      echo "✅ 使用 Python 2 启动服务器..."
      echo "📝 访问地址: http://localhost:8000/online-doc-app.html"
      echo "按 Ctrl+C 停止服务器"
      python -m SimpleHTTPServer 8000
    else
      echo "❌ 未找到 Python，请安装 Python 或选择其他选项"
      exit 1
    fi
    ;;
  2)
    if command -v npx &> /dev/null; then
      echo "✅ 使用 Node.js http-server 启动服务器..."
      echo "📝 访问地址: http://localhost:8000/online-doc-app.html"
      echo "按 Ctrl+C 停止服务器"
      npx http-server -p 8000 -c-1
    else
      echo "❌ 未找到 Node.js/npx，请安装 Node.js 或选择其他选项"
      exit 1
    fi
    ;;
  3)
    if command -v php &> /dev/null; then
      echo "✅ 使用 PHP 内置服务器启动..."
      echo "📝 访问地址: http://localhost:8000/online-doc-app.html"
      echo "按 Ctrl+C 停止服务器"
      php -S localhost:8000
    else
      echo "❌ 未找到 PHP，请安装 PHP 或选择其他选项"
      exit 1
    fi
    ;;
  *)
    echo "❌ 无效选项"
    exit 1
    ;;
esac