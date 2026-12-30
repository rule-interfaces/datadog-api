public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCloudAuthIntakeMappingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AWSCloudAuthIntakeMappingDataResponse]

        public init(data: [Datadog.AWSCloudAuthIntakeMappingDataResponse]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCloudAuthIntakeMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSCloudAuthIntakeMappingDataResponse

        public init(data: Datadog.AWSCloudAuthIntakeMappingDataResponse) {
            self.data = data
        }
    }
}
