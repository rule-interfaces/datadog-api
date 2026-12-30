public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormVersionData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FormVersionAttributes
        public var id: String
        public let type: Datadog.FormVersionData.TypeValue

        public init(attributes: Datadog.FormVersionAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .formVersions
        }

        private init(attributes: Datadog.FormVersionAttributes, id: String, type: Datadog.FormVersionData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FormVersionData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FormVersionData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formVersions = "form_versions"
    }
}
