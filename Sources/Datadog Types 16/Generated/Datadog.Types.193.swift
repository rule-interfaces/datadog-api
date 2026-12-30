public import Coder
import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomConnection: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CustomConnection.TypeValue.customConnections)
        public let type: Datadog.CustomConnection.TypeValue
        public var attributes: Datadog.CustomConnectionAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.CustomConnectionAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .customConnections
        }

        private init(type: Datadog.CustomConnection.TypeValue, attributes: Datadog.CustomConnectionAttributes?, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CustomConnection.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomConnection {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customConnections = "custom_connections"
    }
}
