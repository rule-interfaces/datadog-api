public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFormData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateFormDataAttributes
        public let type: Datadog.CreateFormData.TypeValue

        public init(attributes: Datadog.CreateFormDataAttributes) {
            self.attributes = attributes
            self.type = .forms
        }

        private init(attributes: Datadog.CreateFormDataAttributes, type: Datadog.CreateFormData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateFormData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateFormData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forms
    }
}
