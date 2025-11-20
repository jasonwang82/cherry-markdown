# 在线文档编辑器应用

这是一个基于 Cherry Markdown 构建的现代化在线文档编辑应用。

## 功能特性

### ✨ 核心功能
- **实时预览**：双栏编辑预览模式，所见即所得
- **自动保存**：内容自动保存到浏览器本地存储
- **文档导出**：支持导出为 Markdown 和 PDF 格式
- **响应式设计**：适配桌面和移动设备

### 📝 编辑功能
- 丰富的 Markdown 语法支持
- 代码高亮（支持多种编程语言）
- 数学公式渲染（MathJax）
- 表格编辑和图表生成
- Mermaid 流程图支持
- 图片、视频、音频插入

### 🎨 界面特性
- 现代化渐变设计
- 深色/浅色主题切换
- 浮动工具栏和气泡工具栏
- 实时字数统计
- 状态栏显示

## 使用方法

### 直接打开
1. 确保 `dist` 目录中包含以下文件：
   - `cherry-markdown.js`
   - `cherry-markdown.css`

2. 在浏览器中直接打开 `online-doc-app.html` 文件

### 使用本地服务器（推荐）
```bash
# 使用 Python 启动简单 HTTP 服务器
python3 -m http.server 8000

# 或使用 Node.js 的 http-server
npx http-server -p 8000

# 然后在浏览器中访问
# http://localhost:8000/online-doc-app.html
```

## 功能说明

### 工具栏按钮
- **保存**：将文档保存为 `.md` 文件并下载
- **导出**：导出文档为 PDF 格式
- **新建**：清空当前内容，创建新文档

### 快捷键
Cherry Markdown 支持 CodeMirror 的所有快捷键，包括：
- `Ctrl/Cmd + B`：加粗
- `Ctrl/Cmd + I`：斜体
- `Ctrl/Cmd + K`：插入链接
- 更多快捷键请参考 [CodeMirror 文档](https://codemirror.net/5/demo/sublime.html)

### 自动保存
- 文档内容会自动保存到浏览器的本地存储（localStorage）
- 下次打开页面时会自动恢复上次编辑的内容

## 自定义配置

可以在 `online-doc-app.html` 中的 `initEditor` 函数中修改配置：

```javascript
const config = {
  // 编辑器配置
  editor: {
    defaultModel: 'edit&preview', // 或 'editOnly', 'previewOnly'
    height: '100%',
  },
  
  // 工具栏配置
  toolbars: {
    theme: 'dark', // 或 'light'
    // 自定义工具栏按钮...
  },
  
  // 语法配置
  engine: {
    syntax: {
      codeBlock: {
        theme: 'twilight', // 代码主题
      },
      // 更多语法配置...
    },
  },
};
```

## 依赖说明

应用需要以下外部资源（通过 CDN 加载）：
- **ECharts 4.6.0**：用于图表渲染
- **KaTeX 0.12.0**：用于数学公式渲染（可选）
- **MathJax 3**：用于数学公式渲染（已配置）

## 浏览器兼容性

- Chrome/Edge（推荐）
- Firefox
- Safari
- 移动浏览器

## 注意事项

1. **本地存储限制**：浏览器本地存储有大小限制（通常 5-10MB），如果文档很大可能无法保存
2. **CORS 限制**：如果通过 `file://` 协议打开，某些功能可能受限，建议使用 HTTP 服务器
3. **PDF 导出**：PDF 导出功能需要浏览器支持，某些浏览器可能需要额外配置

## 故障排除

### 编辑器无法加载
- 检查 `dist` 目录中的文件是否存在
- 检查浏览器控制台是否有错误信息
- 尝试使用 HTTP 服务器而不是直接打开文件

### 样式显示异常
- 确保 `cherry-markdown.css` 文件路径正确
- 清除浏览器缓存后重试

### 功能不工作
- 检查浏览器控制台的错误信息
- 确保所有依赖的 CDN 资源可以正常加载
- 检查网络连接

## 开发建议

如果需要进一步定制或扩展功能：

1. **添加自定义工具栏**：参考 Cherry Markdown 文档中的自定义菜单示例
2. **集成后端服务**：可以修改保存功能，将文档保存到服务器
3. **添加文档管理**：可以实现文档列表、分类等功能
4. **用户认证**：可以添加登录功能，实现多用户支持

## 相关资源

- [Cherry Markdown 官方文档](https://github.com/Tencent/cherry-markdown)
- [Markdown 语法指南](https://www.markdownguide.org/)
- [CodeMirror 文档](https://codemirror.net/5/)

## 许可证

本项目使用 Apache-2.0 许可证。