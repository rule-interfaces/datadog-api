public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkCostGpus: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var usdPerGpuHour: Double
        public var instanceType: String?
        public var model: String?
        public var region: String?
        public var role: String?

        public init(count: Int64, usdPerGpuHour: Double, instanceType: String? = nil, model: String? = nil, region: String? = nil, role: String? = nil) {
            self.count = count
            self.usdPerGpuHour = usdPerGpuHour
            self.instanceType = instanceType
            self.model = model
            self.region = region
            self.role = role
        }
    }
}
