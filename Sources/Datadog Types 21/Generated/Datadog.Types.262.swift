public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDeploymentConfig: Hashable, Sendable, JSON.Coded {
        public var end: Datadog.GpuBenchmarkConfigCapture?
        public var start: Datadog.GpuBenchmarkConfigCapture?

        public init(end: Datadog.GpuBenchmarkConfigCapture? = nil, start: Datadog.GpuBenchmarkConfigCapture? = nil) {
            self.end = end
            self.start = start
        }
    }
}
