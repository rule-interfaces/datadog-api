public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMetrics: Hashable, Sendable, JSON.Coded {
        public var cpu: Double?
        public var iowait: Double?
        public var load: Double?

        public init(cpu: Double? = nil, iowait: Double? = nil, load: Double? = nil) {
            self.cpu = cpu
            self.iowait = iowait
            self.load = load
        }
    }
}
