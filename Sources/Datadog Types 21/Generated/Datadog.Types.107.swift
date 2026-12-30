public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCloudAuthIntakeMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GitHubCloudAuthIntakeMappingDataResponse

        public init(data: Datadog.GitHubCloudAuthIntakeMappingDataResponse) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCloudAuthPersonaMappingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GitHubCloudAuthPersonaMappingDataResponse]

        public init(data: [Datadog.GitHubCloudAuthPersonaMappingDataResponse]) {
            self.data = data
        }
    }
}
