public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerraformCloudAuthPersonaMappingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TerraformCloudAuthPersonaMappingDataResponse]

        public init(data: [Datadog.TerraformCloudAuthPersonaMappingDataResponse]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerraformCloudAuthPersonaMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TerraformCloudAuthPersonaMappingDataResponse

        public init(data: Datadog.TerraformCloudAuthPersonaMappingDataResponse) {
            self.data = data
        }
    }
}
