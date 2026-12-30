public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataTransform: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var properties: Datadog.DataTransformProperties
        public let type: Datadog.DataTransform.TypeValue

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, properties: Datadog.DataTransformProperties) {
            self.id = id
            self.name = name
            self.properties = properties
            self.type = .dataTransform
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, properties: Datadog.DataTransformProperties, type: Datadog.DataTransform.TypeValue) {
            self.id = id
            self.name = name
            self.properties = properties
            self.type = type
        }
    }
}

extension Datadog.DataTransform.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DataTransform {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataTransform
    }
}
