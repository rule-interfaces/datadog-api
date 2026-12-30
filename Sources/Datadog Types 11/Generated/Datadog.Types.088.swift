public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormPublicationData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FormPublicationAttributes
        public var id: String
        public let type: Datadog.FormPublicationData.TypeValue

        public init(attributes: Datadog.FormPublicationAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .formPublications
        }

        private init(attributes: Datadog.FormPublicationAttributes, id: String, type: Datadog.FormPublicationData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FormPublicationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FormPublicationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formPublications = "form_publications"
    }
}
