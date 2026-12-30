public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.EventPipelineData

        public init(data: Datadog.EventPipelineData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V2EventResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.V2Event?

        public init(data: Datadog.V2Event? = nil) {
            self.data = data
        }
    }
}
