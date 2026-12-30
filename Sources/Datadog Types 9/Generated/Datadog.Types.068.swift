public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationKeyResponseMeta: Hashable, Sendable, JSON.Coded {
        public var maxAllowedPerUser: Int64?
        public var page: Datadog.ApplicationKeyResponseMetaPage?

        public init(maxAllowedPerUser: Int64? = nil, page: Datadog.ApplicationKeyResponseMetaPage? = nil) {
            self.maxAllowedPerUser = maxAllowedPerUser
            self.page = page
        }
    }
}
