public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceNowTicketResult: Hashable, Sendable, JSON.Coded {
        public var sysTargetLink: String?

        public init(sysTargetLink: String? = nil) {
            self.sysTargetLink = sysTargetLink
        }
    }
}
