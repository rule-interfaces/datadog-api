public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishFormData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PublishFormDataAttributes
        public let type: Datadog.PublishFormData.TypeValue

        public init(attributes: Datadog.PublishFormDataAttributes) {
            self.attributes = attributes
            self.type = .formPublications
        }

        private init(attributes: Datadog.PublishFormDataAttributes, type: Datadog.PublishFormData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.PublishFormData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PublishFormData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case formPublications = "form_publications"
    }
}
