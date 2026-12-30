public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCloudAuthPersonaMappingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AWSCloudAuthPersonaMappingDataResponse]

        public init(data: [Datadog.AWSCloudAuthPersonaMappingDataResponse]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCloudAuthPersonaMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSCloudAuthPersonaMappingDataResponse

        public init(data: Datadog.AWSCloudAuthPersonaMappingDataResponse) {
            self.data = data
        }
    }
}
