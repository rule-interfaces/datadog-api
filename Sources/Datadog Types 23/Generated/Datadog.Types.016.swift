public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventCreateRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EventPayload
        public let type: Datadog.EventCreateRequest.TypeValue

        public init(attributes: Datadog.EventPayload) {
            self.attributes = attributes
            self.type = .event
        }

        private init(attributes: Datadog.EventPayload, type: Datadog.EventCreateRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.EventCreateRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventCreateRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}
