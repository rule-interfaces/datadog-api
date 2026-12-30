import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventResponse: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.EventResponse.TypeValue.event)
        public let type: Datadog.EventResponse.TypeValue
        public var attributes: Datadog.EventResponseAttributes?
        public var id: String?

        @inline(never)
        public init(attributes: Datadog.EventResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .event
        }

        private init(type: Datadog.EventResponse.TypeValue, attributes: Datadog.EventResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.EventResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}
