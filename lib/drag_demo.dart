import 'package:flutter/material.dart';

// ==================== 实验二：自由拖拽（GestureDetector + Pan）====================
/// 与原版差异：
/// - 原版：圆形头像 CircleAvatar("A")
/// - 创新版：圆角矩形 + 网格背景 + 实时坐标显示 + 边界约束
///
/// 核心知识点：
/// onPanDown / onPanUpdate / onPanEnd 是"平移（Pan）"手势的三个阶段，
/// 适用于任意方向的自由拖拽场景。
class FreeDragCard extends StatefulWidget {
  const FreeDragCard({super.key});

  @override
  State<FreeDragCard> createState() => _FreeDragCardState();
}

class _FreeDragCardState extends State<FreeDragCard> {
  double _top = 60.0;   // 距离顶部的偏移量（像素）
  double _left = 100.0; // 距离左边的偏移量（像素）

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          // 背景网格线 —— 装饰性元素，帮助用户感知拖拽位置变化
          Positioned.fill(
            child: CustomPaint(
              painter: GridPainter(),
            ),
          ),

          // 可拖拽的目标方块 —— 通过 Positioned 控制绝对位置
          Positioned(
            top: _top,
            left: _left,
            child: GestureDetector(
              // ====== 拖拽手势三阶段 ======
              // 阶段1：手指按下 —— 触发一次，记录初始信息
              onPanDown: (DragDownDetails e) {
                // e.globalPosition 是手指相对于整个屏幕的坐标
                // e.localPosition 是手指相对于被点击 Widget 的坐标
                print("按下位置（相对于屏幕）: ${e.globalPosition}");
              },
              // 阶段2：手指滑动 —— 持续触发，每次传入位移增量
              onPanUpdate: (DragUpdateDetails e) {
                setState(() {
                  // ⚠️ 关键：e.delta.dx/dy 是本次事件的**增量**，不是绝对坐标
                  // 这与 PointerEvent 的 position 不同！
                  _left += e.delta.dx;
                  _top += e.delta.dy;
                  // 边界约束 —— 防止方块被拖出可视区域
                  _left = _left.clamp(0.0, 240.0);
                  _top = _top.clamp(0.0, 180.0);
                });
              },
              // 阶段3：手指离开屏幕 —— 触发一次，可获取最终速度
              onPanEnd: (DragEndDetails e) {
                // e.velocity 包含 x/y 方向的速度（单位：像素/秒）
                // 可用于实现惯性滑动效果
                print("松开时的速度: ${e.velocity}");
              },
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.cyanAccent, Colors.deepPurple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.cyanAccent.withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                // 在方块中心实时显示当前坐标位置
                alignment: Alignment.center,
                child: Text(
                  "(${_left.toInt()}, ${_top.toInt()})",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== 自定义绘制器：背景网格 ====================
/// 使用 CustomPainter 绘制半透明网格线作为装饰背景。
/// 这不是必须的，但能让拖拽效果更有视觉参考感。
class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.05) // 极低不透明度，不会喧宾夺主
      ..strokeWidth = 1;

    // 绘制垂直网格线
    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    // 绘制水平网格线
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
  // 返回 false 表示不需要重绘（静态网格）
}
