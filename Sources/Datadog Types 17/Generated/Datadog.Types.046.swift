public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentOnCallPageDataRequest: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IncidentOnCallPageDataRequest.TypeValue
        public var attributes: Datadog.IncidentOnCallPageDataAttributesRequest?

        public init(id: String, attributes: Datadog.IncidentOnCallPageDataAttributesRequest? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .page
        }

        private init(id: String, type: Datadog.IncidentOnCallPageDataRequest.TypeValue, attributes: Datadog.IncidentOnCallPageDataAttributesRequest?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.IncidentOnCallPageDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentOnCallPageDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case page
    }
}
