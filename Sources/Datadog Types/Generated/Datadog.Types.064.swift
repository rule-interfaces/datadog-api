public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ServiceDefinitionData]?

        public init(data: [Datadog.ServiceDefinitionData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionGetResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ServiceDefinitionData?

        public init(data: Datadog.ServiceDefinitionData? = nil) {
            self.data = data
        }
    }
}
