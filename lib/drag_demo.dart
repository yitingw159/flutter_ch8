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
  double _top = 60.0; // 距离顶部的偏移量（像素）
  double _left = 100.0; // 距离左边的偏移量（像素）
  static const double _boxSize = 80.0; // 方块尺寸

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          double maxLeft = constraints.maxWidth - _boxSize;
          double maxTop = constraints.maxHeight - _boxSize;

          return Stack(
            children: [
              Positioned.fill(child: CustomPaint(painter: GridPainter())),
              Positioned(
                top: _top,
                left: _left,
                child: GestureDetector(
                  onPanDown: (DragDownDetails e) {
                    print("按下位置（相对于屏幕）: ${e.globalPosition}");
                  },
                  onPanUpdate: (DragUpdateDetails e) {
                    setState(() {
                      _left += e.delta.dx;
                      _top += e.delta.dy;
                      _left = _left.clamp(0.0, maxLeft);
                      _top = _top.clamp(0.0, maxTop);
                    });
                  },
                  onPanEnd: (DragEndDetails e) {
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
                          color: Colors.cyanAccent.withValues(alpha: 0.5),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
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
          );
        },
      ),
    );
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
