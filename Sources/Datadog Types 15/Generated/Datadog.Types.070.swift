public import Datadog_Types_1
public import Datadog_Types_8
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageLogsByIndexResponse: Hashable, Sendable, JSON.Coded {
        public var usage: [Datadog.UsageLogsByIndexHour]?

        public init(usage: [Datadog.UsageLogsByIndexHour]? = nil) {
            self.usage = usage
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserListResponse: Hashable, Sendable, JSON.Coded {
        public var users: [Datadog.V1User]?

        public init(users: [Datadog.V1User]? = nil) {
            self.users = users
        }
    }
}
