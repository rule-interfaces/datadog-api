public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRuleTriggerData: Hashable, Sendable, JSON.Coded {
        public var approvalType: String?
        public var changeType: String?
        public var field: String?
        public var fromStatusName: String?
        public var toStatusName: String?

        public init(approvalType: String? = nil, changeType: String? = nil, field: String? = nil, fromStatusName: String? = nil, toStatusName: String? = nil) {
            self.approvalType = approvalType
            self.changeType = changeType
            self.field = field
            self.fromStatusName = fromStatusName
            self.toStatusName = toStatusName
        }
    }
}
