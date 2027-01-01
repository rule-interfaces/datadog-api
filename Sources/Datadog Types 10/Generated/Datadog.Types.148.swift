public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseNotificationRuleTrigger: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseNotificationRuleTriggerData?
        public var type: String?

        public init(data: Datadog.CaseNotificationRuleTriggerData? = nil, type: String? = nil) {
            self.data = data
            self.type = type
        }
    }
}
