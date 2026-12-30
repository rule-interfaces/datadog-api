public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBlueprintsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.BlueprintData]?

        public init(data: [Datadog.BlueprintData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBlueprintsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.BlueprintMetadataData]?

        public init(data: [Datadog.BlueprintMetadataData]? = nil) {
            self.data = data
        }
    }
}
