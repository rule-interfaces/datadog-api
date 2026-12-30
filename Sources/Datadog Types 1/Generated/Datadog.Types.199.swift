public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseNotificationRuleTriggerData: Hashable, Sendable, JSON.Coded {
        public var changeType: String?
        public var field: String?
        public var fromStatus: String?
        public var fromStatusName: String?
        public var toStatus: String?
        public var toStatusName: String?

        public init(changeType: String? = nil, field: String? = nil, fromStatus: String? = nil, fromStatusName: String? = nil, toStatus: String? = nil, toStatusName: String? = nil) {
            self.changeType = changeType
            self.field = field
            self.fromStatus = fromStatus
            self.fromStatusName = fromStatusName
            self.toStatus = toStatus
            self.toStatusName = toStatusName
        }
    }
}
