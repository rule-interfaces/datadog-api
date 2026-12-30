public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkSweepComparisonAttributes: Hashable, Sendable, JSON.Coded {
        public var steps: [Datadog.GpuBenchmarkSweepComparisonStep]
        public var withSweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(steps: [Datadog.GpuBenchmarkSweepComparisonStep], withSweepId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.steps = steps
            self.withSweepId = withSweepId
        }
    }
}
