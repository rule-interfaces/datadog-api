public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthIntakeMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OIDCCloudAuthIntakeMappingDataResponse

        public init(data: Datadog.OIDCCloudAuthIntakeMappingDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthPersonaMappingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OIDCCloudAuthPersonaMappingDataResponse]

        public init(data: [Datadog.OIDCCloudAuthPersonaMappingDataResponse]) {
            self.data = data
        }
    }
}
