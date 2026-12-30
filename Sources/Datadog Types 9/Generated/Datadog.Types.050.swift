public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1AWSEventBridgeDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var status: String?

        public init(status: String? = nil) {
            self.status = status
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSTagFilterListResponse: Hashable, Sendable, JSON.Coded {
        public var filters: [Datadog.AWSTagFilter]?

        public init(filters: [Datadog.AWSTagFilter]? = nil) {
            self.filters = filters
        }
    }
}
