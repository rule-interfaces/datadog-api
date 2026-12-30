public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentCreateOnCallPageDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentCreateOnCallPageDataAttributesRequest
        public let type: Datadog.IncidentCreateOnCallPageDataRequest.TypeValue

        public init(attributes: Datadog.IncidentCreateOnCallPageDataAttributesRequest) {
            self.attributes = attributes
            self.type = .page
        }

        private init(attributes: Datadog.IncidentCreateOnCallPageDataAttributesRequest, type: Datadog.IncidentCreateOnCallPageDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.IncidentCreateOnCallPageDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentCreateOnCallPageDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case page
    }
}
