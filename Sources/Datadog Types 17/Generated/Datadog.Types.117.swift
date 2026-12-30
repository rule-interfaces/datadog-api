public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkConnectionTestCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var endpoint: Datadog.GpuBenchmarkEndpointInput

        public init(endpoint: Datadog.GpuBenchmarkEndpointInput) {
            self.endpoint = endpoint
        }
    }
}
