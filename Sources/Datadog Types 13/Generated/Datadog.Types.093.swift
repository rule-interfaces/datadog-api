import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMEvent: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RUMEvent.TypeValue.rum)
        public let type: Datadog.RUMEvent.TypeValue
        public var attributes: Datadog.RUMEventAttributes?
        public var id: String?

        public init(attributes: Datadog.RUMEventAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .rum
        }

        private init(type: Datadog.RUMEvent.TypeValue, attributes: Datadog.RUMEventAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.RUMEvent.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rum
    }
}
