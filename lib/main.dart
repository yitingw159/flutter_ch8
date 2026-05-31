import 'package:flutter/material.dart';

// ==================== 引入各实验独立文件 ====================
import 'tap_gesture_demo.dart';        // 实验一：点击/双击/长按
import 'drag_demo.dart';               // 实验二：自由拖拽
import 'vertical_drag_demo.dart';      // 实验三：垂直方向拖拽
import 'scale_demo.dart';              // 实验四：双指缩放
import 'gesture_recognizer_demo.dart'; // 实验五：文本内嵌手势识别

void main() {
  runApp(const GestureDemoApp());
}

// ==================== 主入口 ====================
class GestureDemoApp extends StatelessWidget {
  const GestureDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // 隐藏右上角 debug 标签
      title: '手势交互实验室',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const GestureLabHome(),
    );
  }
}

// ==================== 首页：手势实验室总览 ====================
/// 本页面作为所有实验的容器，以列表形式展示5个手势交互实验。
/// 每个实验都被拆分到独立的 .dart 文件中，方便维护和学习。
class GestureLabHome extends StatelessWidget {
  const GestureLabHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('👆 手势交互实验室'),
        centerTitle: true,
        elevation: 2,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ===== 实验1：点击 / 双击 / 长按 ======
          _buildSectionTitle('实验一', '点击 · 双击 · 长按', Icons.touch_app, 'GestureDetector'),
          const SizedBox(height: 12),
          const TapGestureCard(),
          const Divider(height: 32),

          // ===== 实验2：自由拖拽 =====
          _buildSectionTitle('实验二', '自由拖拽', Icons.drag_indicator, 'onPanUpdate'),
          const SizedBox(height: 12),
          const SizedBox(height: 250, child: FreeDragCard()),
          const Divider(height: 32),

          // ===== 实验3：垂直方向拖拽 =====
          _buildSectionTitle('实验三', '垂直方向拖拽', Icons.swap_vert, 'onVerticalDragUpdate'),
          const SizedBox(height: 12),
          const SizedBox(height: 220, child: VerticalDragSlider()),
          const Divider(height: 32),

          // ===== 实验4：双指缩放 =====
          _buildSectionTitle('实验四', '双指缩放', Icons.zoom_out_map, 'onScaleUpdate'),
          const SizedBox(height: 12),
          const ScaleGestureCard(),
          const Divider(height: 32),

          // ===== 实验5：富文本手势识别器（GestureRecognizer）=====
          _buildSectionTitle('实验五', '文本内嵌手势识别', Icons.text_fields, 'TapGestureRecognizer'),
          const SizedBox(height: 8),
          Text(
            "💡 使用 GestureRecognizer 可以让 TextSpan 内的文字独立响应点击事件",
            style: TextStyle(fontSize: 12, color: Colors.grey[500]),
          ),
          const SizedBox(height: 12),
          const RichTextGestureDemo(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  /// 构建章节标题组件
  /// [number] 实验编号（如"实验一"）
  /// [subtitle] 实验副标题（描述内容）
  /// [icon] 左侧图标
  /// [tech] 技术关键词（显示在副标题下方的小字）
  Widget _buildSectionTitle(String number, String subtitle, IconData icon, String tech) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.deepPurple.withOpacity(0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.deepPurpleAccent, size: 22),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$number $subtitle',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white70,
              ),
            ),
            Text(
              tech,
              style: TextStyle(fontSize: 11, color: Colors.grey[500]),
            ),
          ],
        ),
      ],
    );
  }
}
