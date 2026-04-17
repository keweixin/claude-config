# Performance Monitor Core Module

## 工具调用追踪器

class PerformanceTracker:
    """追踪并记录所有工具调用的性能数据"""

    def __init__(self):
        self.calls: list[ToolCall] = []
        self.start_time: datetime = datetime.now()
        self.slow_threshold_ms: int = 30000

    def record_call(self, tool: str, duration_ms: int, metadata: dict):
        """记录一次工具调用"""
        call = ToolCall(
            tool=tool,
            duration_ms=duration_ms,
            timestamp=datetime.now(),
            metadata=metadata
        )
        self.calls.append(call)

        if duration_ms > self.slow_threshold_ms:
            self._log_slow_operation(call)

    def get_stats(self) -> PerformanceStats:
        """获取性能统计数据"""
        duration = datetime.now() - self.start_time

        tool_counts = Counter(c.tool for c in self.calls)
        tool_durations = defaultdict(list)

        for call in self.calls:
            tool_durations[call.tool].append(call.duration_ms)

        return PerformanceStats(
            session_duration=str(duration),
            total_calls=len(self.calls),
            tool_usage_breakdown=dict(tool_counts),
            average_durations={
                tool: sum(durations) / len(durations)
                for tool, durations in tool_durations.items()
            },
            slow_operations=self._get_slow_operations()
        )

## 性能指标定义

@dataclass
class ToolCall:
    tool: str
    duration_ms: int
    timestamp: datetime
    metadata: dict

@dataclass
class PerformanceStats:
    session_duration: str
    total_calls: int
    tool_usage_breakdown: dict[str, int]
    average_durations: dict[str, float]
    slow_operations: list[SlowOperation]

@dataclass
class SlowOperation:
    tool: str
    command_preview: str
    duration_ms: int
    timestamp: datetime
