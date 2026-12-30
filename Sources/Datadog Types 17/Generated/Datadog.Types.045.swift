public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentCreatePageFromIncidentDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentCreatePageFromIncidentDataAttributesRequest
        public let type: Datadog.IncidentCreatePageFromIncidentDataRequest.TypeValue

        public init(attributes: Datadog.IncidentCreatePageFromIncidentDataAttributesRequest) {
            self.attributes = attributes
            self.type = .page
        }

        private init(attributes: Datadog.IncidentCreatePageFromIncidentDataAttributesRequest, type: Datadog.IncidentCreatePageFromIncidentDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.IncidentCreatePageFromIncidentDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentCreatePageFromIncidentDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case page
    }
}
