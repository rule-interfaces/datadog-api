public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDatasetVolume: Hashable, Sendable, JSON.Coded {
        public var claimName: String
        public var path: String

        public init(claimName: String, path: String) {
            self.claimName = claimName
            self.path = path
        }
    }
}
