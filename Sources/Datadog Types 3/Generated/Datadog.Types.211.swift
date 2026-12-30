public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GpuBenchmarkDeploymentSettingDiff: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var from: String
        public var to: String
        public var fromSource: String?
        public var role: String?
        public var toSource: String?

        public init(field: String, from: String, to: String, fromSource: String? = nil, role: String? = nil, toSource: String? = nil) {
            self.field = field
            self.from = from
            self.to = to
            self.fromSource = fromSource
            self.role = role
            self.toSource = toSource
        }
    }
}
