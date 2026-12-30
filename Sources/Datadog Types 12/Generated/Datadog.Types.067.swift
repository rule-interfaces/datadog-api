public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTransitionFormDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var elements: [Datadog.IncidentTransitionFormElement]
        public var incidentState: String

        public init(elements: [Datadog.IncidentTransitionFormElement], incidentState: String) {
            self.elements = elements
            self.incidentState = incidentState
        }
    }
}
