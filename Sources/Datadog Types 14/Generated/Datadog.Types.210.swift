public import Coder
public import Datadog_Types_1
public import Datadog_Types_7
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StateVariable: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var properties: Datadog.StateVariableProperties
        public let type: Datadog.StateVariable.TypeValue

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, properties: Datadog.StateVariableProperties) {
            self.id = id
            self.name = name
            self.properties = properties
            self.type = .stateVariable
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, properties: Datadog.StateVariableProperties, type: Datadog.StateVariable.TypeValue) {
            self.id = id
            self.name = name
            self.properties = properties
            self.type = type
        }
    }
}

extension Datadog.StateVariable.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StateVariable {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stateVariable
    }
}
