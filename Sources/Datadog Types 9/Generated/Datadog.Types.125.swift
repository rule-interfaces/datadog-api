import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSMThreatsAgentEvent: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CSMThreatsAgentEvent.TypeValue.secruntime)
        public let type: Datadog.CSMThreatsAgentEvent.TypeValue
        public var attributes: Datadog.CSMThreatsAgentEventAttributes?
        public var id: String?

        public init(attributes: Datadog.CSMThreatsAgentEventAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .secruntime
        }

        private init(type: Datadog.CSMThreatsAgentEvent.TypeValue, attributes: Datadog.CSMThreatsAgentEventAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CSMThreatsAgentEvent.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CSMThreatsAgentEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secruntime
    }
}
