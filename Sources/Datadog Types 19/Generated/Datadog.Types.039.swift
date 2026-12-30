public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipMappingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TeamsOwnershipMappingResponseData]

        public init(data: [Datadog.TeamsOwnershipMappingResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipMappingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamsOwnershipMappingResponseData

        public init(data: Datadog.TeamsOwnershipMappingResponseData) {
            self.data = data
        }
    }
}
