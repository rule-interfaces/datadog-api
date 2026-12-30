import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormDataDefinition: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.FormDataDefinition.TypeValue.object)
        public let type: Datadog.FormDataDefinition.TypeValue
        public var description: String?
        public var properties: JSON?
        public var required: [String]?
        public var title: String?
        @Rest
        public var additional: [String: JSON]

        public init(description: String? = nil, properties: JSON? = nil, required: [String]? = nil, title: String? = nil, additional: [String: JSON] = [:]) {
            self.description = description
            self.properties = properties
            self.required = required
            self.title = title
            self.additional = additional
            self.type = .object
        }

        private init(type: Datadog.FormDataDefinition.TypeValue, description: String?, properties: JSON?, required: [String]?, title: String?, additional: [String: JSON]) {
            self.type = type
            self.description = description
            self.properties = properties
            self.required = required
            self.title = title
            self.additional = additional
        }
    }
}

extension Datadog.FormDataDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FormDataDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case object
    }
}
