import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart'; // 引入手势识别器相关类

// ==================== 实验五：富文本手势识别器（GestureRecognizer）====================
///
/// 【知识点】GestureRecognizer vs GestureDetector
/// - GestureDetector 是 Widget，包裹在组件外层使用
/// - GestureRecognizer 是底层识别器，可以绑定到 TextSpan 等非 Widget 元素上
/// - 使用 GestureRecognizer 必须手动调用 dispose() 释放资源！
///
/// 与原版差异：
/// - 原版只有一个可点击的"点我变色"文字
/// - 创新版：3 个可点击关键词，各自独立切换颜色和样式
/// - 加入点击计数器和状态徽章
/// - 模拟"用户协议"页面中点击不同条款的场景
class RichTextGestureDemo extends StatefulWidget {
  const RichTextGestureDemo({super.key});

  @override
  State<RichTextGestureDemo> createState() => _RichTextGestureDemoState();
}

class _RichTextGestureDemoState extends State<RichTextGestureDemo> {
  // 为每个可点击的关键词创建独立的 TapGestureRecognizer 实例
  // 每个识别器管理自己的手势监听和状态
  final TapGestureRecognizer _tapRecognizer1 = TapGestureRecognizer(); // 对应 "Flutter"
  final TapGestureRecognizer _tapRecognizer2 = TapGestureRecognizer(); // 对应 "Dart"
  final TapGestureRecognizer _tapRecognizer3 = TapGestureRecognizer(); // 对应 "用户协议"

  // 每个关键词的独立状态 —— 是否被选中（变色/加粗）
  bool _active1 = false;
  bool _active2 = false;
  bool _active3 = false;

  // 点击次数统计 —— 用于展示交互反馈
  int _count1 = 0, _count2 = 0, _count3 = 0;

  @override
  void dispose() {
    // ⚠️ 关键！使用 GestureRecognizer 必须在 dispose 中手动释放资源
    // 原因：GestureRecognizer 内部通过 GestureBinding 注册了指针事件监听，
    //       如果不释放会造成内存泄漏，且可能产生无效的回调触发
    _tapRecognizer1.dispose();
    _tapRecognizer2.dispose();
    _tapRecognizer3.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // ===== 富文本区域：模拟协议条款页面 =====
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[850],
              borderRadius: BorderRadius.circular(10),
            ),
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 15, color: Colors.white70, height: 1.8),
                children: [
                  // 普通文本 —— 无交互
                  const TextSpan(text: "欢迎使用本应用。本应用使用 "),

                  // 可点击关键词 1："Flutter" —— 点击后变蓝 + 加粗 + 下划线
                  TextSpan(
                    text: "Flutter",
                    style: TextStyle(
                      fontSize: 17,
                      color: _active1 ? Colors.lightBlueAccent : Colors.amber,
                      fontWeight: _active1 ? FontWeight.bold : FontWeight.normal,
                      // 选中时显示下划线装饰，模拟超链接效果
                      decoration: _active1 ? TextDecoration.underline : TextDecoration.none,
                    ),
                    // 通过级联操作符(..) 给 recognizer 设置 onTap 回调
                    recognizer: _tapRecognizer1
                      ..onTap = () {
                        setState(() {
                          _active1 = !_active1; // 切换激活状态
                          _count1++;           // 计数器 +1
                        });
                      },
                  ),

                  const TextSpan(text: " 和 "),

                  // 可点击关键词 2："Dart" —— 点击后变绿 + 加粗 + 下划线
                  TextSpan(
                    text: "Dart",
                    style: TextStyle(
                      fontSize: 17,
                      color: _active2 ? Colors.greenAccent : Colors.teal,
                      fontWeight: _active2 ? FontWeight.bold : FontWeight.normal,
                      decoration: _active2 ? TextDecoration.underline : TextDecoration.none,
                    ),
                    recognizer: _tapRecognizer2
                      ..onTap = () {
                        setState(() {
                          _active2 = !_active2;
                          _count2++;
                        });
                      },
                  ),

                  const TextSpan(text: " 构建。继续使用即表示您同意我们的 "),

                  // 可点击关键词 3："《用户协议》" —— 点击后变紫 + 加粗 + 下划线
                  TextSpan(
                    text: "《用户协议》",
                    style: TextStyle(
                      fontSize: 16,
                      color: _active3 ? Colors.purpleAccent : Colors.orange,
                      fontWeight: _active3 ? FontWeight.bold : FontWeight.normal,
                      decoration: _active3 ? TextDecoration.underline : TextDecoration.none,
                    ),
                    recognizer: _tapRecognizer3
                      ..onTap = () {
                        setState(() {
                          _active3 = !_active3;
                          _count3++;
                        });
                      },
                  ),

                  const TextSpan(text: " 和隐私条款。"),
                ],
              ),
            ),
          ),

          const SizedBox(height: 14),

          // ===== 点击统计面板 —— 显示每个关键词的被点击次数和当前状态 =====
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildClickBadge("Flutter", _count1, _active1, Colors.amber, Colors.lightBlueAccent),
              _buildClickBadge("Dart", _count2, _active2, Colors.teal, Colors.greenAccent),
              _buildClickBadge("协议", _count3, _active3, Colors.orange, Colors.purpleAccent),
            ],
          ),

          const SizedBox(height: 8),

          // 底部操作提示
          Text(
            "💡 点击上方高亮文字查看效果（再次点击取消）",
            style: TextStyle(fontSize: 11, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }

  /// 构建每个关键词的点击统计徽章
  /// [label]      关键词名称
  /// [count]      被点击次数
  /// [active]     当前是否处于激活状态
  /// [normalColor]   未激活时的颜色
  /// [activeColor]   激活后的颜色
  Widget _buildClickBadge(
    String label,
    int count,
    bool active,
    Color normalColor,
    Color activeColor,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 圆形数字徽章
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            // 背景色随激活状态变化
            color: (active ? activeColor : normalColor).withOpacity(0.15),
            shape: BoxShape.circle,
            border: Border.all(
              color: active ? activeColor : normalColor.withOpacity(0.4),
              width: 1.5,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            "$count",
            style: TextStyle(
              fontSize: 18,
              color: active ? activeColor : normalColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 4),
        // 关键词标签
        Text(label, style: TextStyle(fontSize: 11, color: Colors.grey[500])),
        // 激活状态指示
        Text(
          active ? "已选中" : "未选",
          style: TextStyle(fontSize: 9, color: active ? Colors.greenAccent : Colors.grey[700]),
        ),
      ],
    );
  }
}
