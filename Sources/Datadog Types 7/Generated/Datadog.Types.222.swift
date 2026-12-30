public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleProposalError: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var message: String?
        public var type: String?

        public init(kind: String, message: String? = nil, type: String? = nil) {
            self.kind = kind
            self.message = message
            self.type = type
        }
    }
}
