public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentHandlesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IncidentHandleDataResponse]
        public var included: [Datadog.IncidentHandleIncludedItemResponse]?

        public init(data: [Datadog.IncidentHandleDataResponse], included: [Datadog.IncidentHandleIncludedItemResponse]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
