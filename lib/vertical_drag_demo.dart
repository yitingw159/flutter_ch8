import 'package:flutter/material.dart';

// ==================== 实验三：垂直方向拖拽（onVerticalDragUpdate）====================
/// 与原版差异：
/// - 原版：圆形头像只能上下移动
/// - 创新版：音量滑块 UI + 刻度线 + 百分比指示 + 颜色渐变
///
/// 核心知识点：
/// onVerticalDragUpdate 只响应**垂直方向**的拖拽，忽略水平分量。
/// 类似地还有 onHorizontalDragUpdate（仅水平）。
class VerticalDragSlider extends StatefulWidget {
  const VerticalDragSlider({super.key});

  @override
  State<VerticalDragSlider> createState() => _VerticalDragSliderState();
}

class _VerticalDragSliderState extends State<VerticalDragSlider> {
  double _top = 150.0; // 滑块初始位置（像素），靠近底部
  static const double _trackHeight = 160.0; // 可拖拽轨道的总高度

  @override
  Widget build(BuildContext context) {
    // 计算当前进度百分比（0 ~ 100%）
    // 越往上 progress 越大，越往下越小
    double progress = ((_trackHeight - _top) / _trackHeight * 100).clamp(0.0, 100.0);
    // 根据进度选择颜色 —— 低=绿色，高=红色
    Color sliderColor = Color.lerp(
      Colors.green,
      Colors.red,
      (_trackHeight - _top) / _trackHeight,
    )!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // ===== 左侧：轨道背景 =====
          Positioned(
            top: 10,
            bottom: 10,
            left: 50,
            child: Container(
              width: 6, // 细轨道条
              decoration: BoxDecoration(
                color: Colors.grey[800], // 未填充部分的颜色
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),

          // ===== 左侧：已填充轨道（根据滑块位置动态变化）=====
          Positioned(
            top: _top + 30, // +30 是滑块手柄的半径偏移，让填充从手柄中心开始
            bottom: 10,
            left: 50,
            child: Container(
              width: 6,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.green, sliderColor],
                ),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ),

          // ===== 核心：可垂直拖拽的滑块手柄 =====
          Positioned(
            top: _top,
            left: 35,
            child: GestureDetector(
              // ⚠️ 关键：只响应垂直方向的拖拽！
              // 如果用 onPanUpdate 则会同时响应水平+垂直
              onVerticalDragUpdate: (DragUpdateDetails details) {
                setState(() {
                  _top += details.delta.dy;
                  // 将滑块位置约束在轨道范围内，不能超出
                  _top = _top.clamp(0.0, _trackHeight);
                });
              },
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: sliderColor,
                  shape: BoxShape.circle, // 圆形手柄
                  boxShadow: [
                    BoxShadow(
                      color: sliderColor.withOpacity(0.5), // 发光效果
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.drag_handle_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ),

          // ===== 右侧：百分比数值显示 =====
          Positioned(
            right: 20,
            top: 0,
            bottom: 0,
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "${progress.toStringAsFixed(0)}%",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: sliderColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    progress > 66 ? "高" : progress > 33 ? "中" : "低",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ===== 刻度标记 =====
          ...List.generate(5, (index) {
            double y = index * (_trackHeight / 4); // 均匀分布5个刻度点
            return Positioned(
              top: y,
              left: 28,
              child: Text(
                "${100 - index * 25}", // 从上到下：100、75、50、25、0
                style: TextStyle(fontSize: 9, color: Colors.grey[600]),
              ),
            );
          }),
        ],
      ),
    );
  }
}
