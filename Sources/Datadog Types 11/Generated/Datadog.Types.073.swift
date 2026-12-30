public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Environment: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.EnvironmentAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.Environment.TypeValue

        public init(attributes: Datadog.EnvironmentAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .environments
        }

        private init(attributes: Datadog.EnvironmentAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.Environment.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.Environment.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Environment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case environments
    }
}
