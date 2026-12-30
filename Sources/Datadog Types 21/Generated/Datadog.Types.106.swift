public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectedCostResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ProjectedCost]?

        public init(data: [Datadog.ProjectedCost]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCloudAuthIntakeMappingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GitHubCloudAuthIntakeMappingDataResponse]

        public init(data: [Datadog.GitHubCloudAuthIntakeMappingDataResponse]) {
            self.data = data
        }
    }
}
