public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsIndexListResponse: Hashable, Sendable, JSON.Coded {
        public var indexes: [Datadog.LogsIndex]?

        public init(indexes: [Datadog.LogsIndex]? = nil) {
            self.indexes = indexes
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationListResponse: Hashable, Sendable, JSON.Coded {
        public var orgs: [Datadog.V1Organization]?

        public init(orgs: [Datadog.V1Organization]? = nil) {
            self.orgs = orgs
        }
    }
}
