public import Coder
public import Datadog_Types_1
public import Datadog_Types_20
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionQuery: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var properties: Datadog.ActionQueryProperties
        public let type: Datadog.ActionQuery.TypeValue
        public var events: [Datadog.AppBuilderEvent]?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, properties: Datadog.ActionQueryProperties, events: [Datadog.AppBuilderEvent]? = nil) {
            self.id = id
            self.name = name
            self.properties = properties
            self.events = events
            self.type = .action
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, properties: Datadog.ActionQueryProperties, type: Datadog.ActionQuery.TypeValue, events: [Datadog.AppBuilderEvent]?) {
            self.id = id
            self.name = name
            self.properties = properties
            self.type = type
            self.events = events
        }
    }
}

extension Datadog.ActionQuery.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ActionQuery {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case action
    }
}
