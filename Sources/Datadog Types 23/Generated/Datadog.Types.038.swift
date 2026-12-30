public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTypeListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IncidentTypeObject]

        public init(data: [Datadog.IncidentTypeObject]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTypeResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentTypeObject

        public init(data: Datadog.IncidentTypeObject) {
            self.data = data
        }
    }
}
