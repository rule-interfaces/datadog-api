public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentPolicyVersion: Hashable, Sendable, JSON.Coded {
        public var date: String?
        public var name: String?

        public init(date: String? = nil, name: String? = nil) {
            self.date = date
            self.name = name
        }
    }
}
