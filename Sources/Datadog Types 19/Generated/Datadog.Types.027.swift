public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatuspageUrlSettingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatuspageUrlSettingResponseData

        public init(data: Datadog.StatuspageUrlSettingResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionQueryListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RestrictionQueryWithoutRelationships]?

        public init(data: [Datadog.RestrictionQueryWithoutRelationships]? = nil) {
            self.data = data
        }
    }
}
