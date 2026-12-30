public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseCountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseCountResponseData

        public init(data: Datadog.CaseCountResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseNotificationRulesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CaseNotificationRule]?

        public init(data: [Datadog.CaseNotificationRule]? = nil) {
            self.data = data
        }
    }
}
