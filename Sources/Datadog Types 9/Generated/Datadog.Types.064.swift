public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIKeysResponseMeta: Hashable, Sendable, JSON.Coded {
        public var maxAllowed: Int64?
        public var page: Datadog.APIKeysResponseMetaPage?

        public init(maxAllowed: Int64? = nil, page: Datadog.APIKeysResponseMetaPage? = nil) {
            self.maxAllowed = maxAllowed
            self.page = page
        }
    }
}
