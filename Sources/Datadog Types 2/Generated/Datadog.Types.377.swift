public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGatesMonitorRuleOptions: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var duration: Int64?

        public init(query: String, duration: Int64? = nil) {
            self.query = query
            self.duration = duration
        }
    }
}
