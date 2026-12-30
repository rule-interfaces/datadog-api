public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCloudAuthPersonaMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GitHubCloudAuthPersonaMappingDataResponse

        public init(data: Datadog.GitHubCloudAuthPersonaMappingDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthIntakeMappingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OIDCCloudAuthIntakeMappingDataResponse]

        public init(data: [Datadog.OIDCCloudAuthIntakeMappingDataResponse]) {
            self.data = data
        }
    }
}
