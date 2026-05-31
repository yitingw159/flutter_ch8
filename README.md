# 手势交互实验室

基于 Flutter 官方文档第八章《手势处理》实现的手势识别学习项目。

## 📖 学习内容

本项目复现了 Flutter 文档中关于手势识别的核心知识点：

| 实验 | 名称 | 核心 API |
|-----|------|---------|
| 实验一 | 点击·双击·长按 | `GestureDetector` + `onTap` / `onDoubleTap` / `onLongPress` |
| 实验二 | 自由拖拽 | `onPanStart` / `onPanUpdate` / `onPanEnd` |
| 实验三 | 垂直方向拖拽 | `onVerticalDragUpdate` |
| 实验四 | 双指缩放 | `onScaleStart` / `onScaleUpdate` / `onScaleEnd` |
| 实验五 | 文本内嵌手势识别 | `TapGestureRecognizer` + `RichText` |

## 🏗️ 项目结构

```
lib/
├── main.dart                   # 主入口
├── tap_gesture_demo.dart       # 实验一：点击/双击/长按
├── drag_demo.dart              # 实验二：自由拖拽
├── vertical_drag_demo.dart     # 实验三：垂直拖拽滑块
├── scale_demo.dart             # 实验四：双指缩放
└── gesture_recognizer_demo.dart # 实验五：RichText 手势识别
```

## 🚀 运行方式

```bash
# 安装依赖
flutter pub get

# 运行应用
flutter run
```

## 📚 主要概念

### GestureDetector
Flutter 中最常用的手势识别组件，包裹任意 Widget 使其能够响应触摸手势。

```dart
GestureDetector(
  onTap: () => print('单击'),
  onDoubleTap: () => print('双击'),
  onLongPress: () => print('长按'),
  child: Container(...),
)
```

### 手势冲突
- **单击与双击冲突**：系统需要等待约 300ms 确认不是双击后才能触发单击
- **水平与垂直滑动**：Flutter 会根据初始移动方向决定抢占

### RawGestureDetector
用于自定义手势识别器，可同时监听多个手势。

## 📺 界面预览

应用首页以卡片列表形式展示 5 个实验，点击即可进入对应手势的交互演示。

## � 实验截图

### 实验一：点击·双击·长按

| 代码截图 | 结果截图 |
|---------|---------|
| ![code1](images/code1.png) | ![res1](images/res1.png) |

### 实验二：自由拖拽

| 代码截图 | 结果截图 |
|---------|---------|
| ![code2](images/code2.png) | ![res2](images/res2.png) |

### 实验三：垂直方向拖拽

| 代码截图 | 结果截图 |
|---------|---------|
| ![code3](images/code3.png) | ![res3](images/res3.png) |

### 实验四：双指缩放

| 代码截图 | 结果截图 |
|---------|---------|
| ![code4](images/code4.png) | ![res4](images/res4.png) |

### 实验五：文本内嵌手势识别

| 代码截图 | 结果截图 |
|---------|---------|
| ![code5](images/code5.png) | ![res5](images/res5.png) |

## �🔧 技术栈

- Flutter 3.x
- Material Design 3
- Dark Theme

## 📄 License

MIT