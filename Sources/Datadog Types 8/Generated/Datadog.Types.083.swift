public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationAccountSettingsUpdate: Hashable, Sendable, JSON.Coded {
        public var accountSid: String?
        public var censorLogs: Bool?

        public init(accountSid: String? = nil, censorLogs: Bool? = nil) {
            self.accountSid = accountSid
            self.censorLogs = censorLogs
        }
    }
}
