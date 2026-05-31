import 'package:flutter/material.dart';

// ==================== 实验四：缩放手势（onScaleUpdate）====================
/// 与原版差异：
/// - 原版：缩放图片（需要外部资源文件）
/// - 创新版：卡片式缩放 + 图标动画 + 进度条指示 + 颜色随比例变化
///
/// 核心知识点：
/// onScaleUpdate 用于识别"缩放"手势（双指捏合/张开）。
/// ScaleUpdateDetails.scale 表示累积的缩放比例，1.0 为原始大小，
/// <1.0 表示缩小，>1.0 表示放大。
class ScaleGestureCard extends StatefulWidget {
  const ScaleGestureCard({super.key});

  @override
  State<ScaleGestureCard> createState() => _ScaleGestureCardState();
}

class _ScaleGestureCardState extends State<ScaleGestureCard> {
  double _scale = 1.0;       // 当前缩放比例（由 onScaleUpdate 自动管理）
  double _baseWidth = 200.0; // 基础宽度（未缩放时的原始尺寸）

  @override
  Widget build(BuildContext context) {
    // 计算实际显示宽度，限制在 50% ~ 300% 范围内
    double currentWidth = _baseWidth * _scale.clamp(0.5, 3.0);

    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 操作提示
          Text(
            "双指捏合或张开来缩放",
            style: TextStyle(fontSize: 13, color: Colors.grey[500]),
          ),
          const SizedBox(height: 16),

          // ===== 核心：可缩放的交互区域 =====
          GestureDetector(
            // 缩放过程中持续触发
            // ⚠️ details.scale 是**累积值**，不是增量！
            // 每次新的一轮缩放手势开始时，scale 会从 1.0 重新计数
            onScaleUpdate: (ScaleUpdateDetails details) {
              setState(() {
                _scale = details.scale;
              });
            },
            // 缩放手势结束（两指离开屏幕）
            onScaleEnd: (_) {
              print("缩放结束，最终比例: ${_scale.clamp(0.5, 3.0).toStringAsFixed(2)}");
              // 注意：如果希望松手后保持缩放状态不变，可以在这里重置 _scale = 1.0 并调整 baseWidth
              // 但本示例选择了直接用 clamp 约束显示效果
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 100), // 缩放过渡动画
              curve: Curves.easeOutCubic,                // 缓出曲线，更自然
              width: currentWidth,
              height: currentWidth * 0.55, // 保持固定宽高比
              decoration: BoxDecoration(
                // 渐变色随缩放比例动态变化 —— 小=蓝色系，大=红色系
                gradient: LinearGradient(
                  colors: [
                    Colors.blue.shade400,
                    Color.lerp(Colors.blue, Colors.red, (_scale - 0.5) / 2.5)!,
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.purple.withOpacity(0.3 * _scale), // 阴影也跟着变强
                    blurRadius: 16 * _scale,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // 图标也随缩放比例变化大小（有上下限）
                  Icon(
                    Icons.zoom_out_map,
                    size: 24 * _scale.clamp(0.7, 1.5),
                    color: Colors.white,
                  ),
                  const SizedBox(height: 8),
                  // 显示当前百分比
                  Text(
                    "${(_scale * 100).toStringAsFixed(0)}%",
                    style: TextStyle(
                      fontSize: 20 * _scale.clamp(0.7, 1.3),
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // ===== 备选：Slider 滑块控制（电脑/模拟器可用）=====
          // ⚠️ onScaleUpdate 是双指手势，在电脑面板上无法触发。
          //    这里提供 Slider 作为备选交互方式，效果一致。
          Row(
            children: [
              Icon(Icons.touch_app, size: 16, color: Colors.grey[500]),
              const SizedBox(width: 6),
              Text(
                "滑块控制:",
                style: TextStyle(fontSize: 12, color: Colors.grey[500]),
              ),
              Expanded(
                child: SliderTheme(
                  data: SliderThemeData(
                    thumbColor: Colors.deepPurpleAccent,
                    activeTrackColor: Colors.deepPurpleAccent.withOpacity(0.5),
                    inactiveTrackColor: Colors.grey[700],
                    trackHeight: 3,
                    thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
                  ),
                  child: Slider(
                    value: _scale.clamp(0.5, 3.0),
                    min: 0.5,
                    max: 3.0,
                    onChanged: (double value) {
                      setState(() {
                        _scale = value;
                      });
                    },
                  ),
                ),
              ),
              Text(
                "${(_scale * 100).toStringAsFixed(0)}%",
                style: TextStyle(fontSize: 13, color: Colors.deepPurpleAccent, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          // ===== 底部：范围指示条 =====
          Row(
            children: [
              _buildRangeLabel("50%"),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // 计算滑块在进度条上的位置
                    double indicatorPosition =
                        ((currentWidth - 100) / 400) * constraints.maxWidth;
                    return Stack(
                      children: [
                        // 轨道背景
                        Container(
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.grey[700],
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        // 当前位置指示圆点
                        Positioned(
                          left: indicatorPosition.clamp(0.0, constraints.maxWidth - 12),
                          top: -4,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: Colors.deepPurpleAccent,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              _buildRangeLabel("300%"),
            ],
          ),
        ],
      ),
    );
  }

  /// 构建范围标签组件
  Widget _buildRangeLabel(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(text, style: TextStyle(fontSize: 11, color: Colors.grey[600])),
    );
  }
}
