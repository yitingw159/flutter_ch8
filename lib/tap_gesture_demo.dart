import 'package:flutter/material.dart';

// ==================== 实验一：点击/双击/长按（GestureDetector）====================
/// 与原版差异：
/// - 原版：蓝色矩形 + 文字切换（简单）
/// - 创新版：卡片式UI + 动画变色 + 操作计数器
///
/// 核心知识点：
/// GestureDetector 是 Flutter 中最常用的手势识别 Widget，
/// 它可以包裹任意子 Widget，使其能够响应用户的触摸手势。
class TapGestureCard extends StatefulWidget {
  const TapGestureCard({super.key});

  @override
  State<TapGestureCard> createState() => _TapGestureCardState();
}

class _TapGestureCardState extends State<TapGestureCard> {
  String _operation = "等待操作..."; // 当前显示的手势名称
  int _tapCount = 0;     // 点击次数统计
  int _doubleTapCount = 0; // 双击次数统计
  int _longPressCount = 0; // 长按次数统计

  @override
  Widget build(BuildContext context) {
    // 根据当前操作动态切换颜色 —— 让视觉反馈更直观
    Color cardColor;
    switch (_operation) {
      case "单击":
        cardColor = Colors.blue;
        break;
      case "双击":
        cardColor = Colors.green;
        break;
      case "长按":
        cardColor = Colors.orange;
        break;
      default:
        cardColor = Colors.deepPurple.withOpacity(0.6);
    }

    return GestureDetector(
      // ====== 三种基本触摸事件 ======
      onTap: () {
        // onTap：单击回调 —— 用户轻触屏幕后快速抬起时触发
        // 注意：如果同时设置了 onTap 和 onDoubleTap，
        // 框架会等待约300ms确认是否为双击，所以单击会有短暂延迟
        setState(() {
          _operation = "单击";
          _tapCount++;
        });
      },
      onDoubleTap: () {
        // onDoubleTap：双击回调 —— 用户在短时间内连续两次轻触屏幕时触发
        // 触发间隔由系统决定，通常在 300ms 以内
        setState(() {
          _operation = "双击";
          _doubleTapCount++;
        });
      },
      onLongPress: () {
        // onLongPress：长按回调 —— 用户手指按住超过 500ms 时触发
        // 长按常用于弹出菜单、进入编辑模式等场景
        setState(() {
          _operation = "长按";
          _longPressCount++;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200), // 颜色过渡动画，让变化更平滑
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: cardColor.withOpacity(0.4),
              blurRadius: 16,
              offset: const Offset(0, 6), // 底部阴影，增加立体感
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _operation,
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            // 统计面板 —— 记录每种手势被触发了几次
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatBadge("👆 单击", _tapCount, Colors.blueAccent),
                _buildStatBadge("👆👆 双击", _doubleTapCount, Colors.greenAccent),
                _buildStatBadge("✋ 长按", _longPressCount, Colors.orangeAccent),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 构建统计徽章组件
  /// [label] 手势名称标签
  /// [count] 该手势被触发的次数
  /// [color] 徽章主题色
  Widget _buildStatBadge(String label, int count, Color color) {
    return Column(
      children: [
        Text(
          "$count",
          style: TextStyle(
            fontSize: 20,
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 11, color: Colors.white70),
        ),
      ],
    );
  }
}
