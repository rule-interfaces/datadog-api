public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CustomDestinationResponseDefinition]?

        public init(data: [Datadog.CustomDestinationResponseDefinition]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CustomDestinationResponseDefinition?

        public init(data: Datadog.CustomDestinationResponseDefinition? = nil) {
            self.data = data
        }
    }
}
