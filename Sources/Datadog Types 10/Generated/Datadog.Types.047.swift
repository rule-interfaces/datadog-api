public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloneFormData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CloneFormData.TypeValue
        public var attributes: Datadog.CloneFormDataAttributes?

        public init(attributes: Datadog.CloneFormDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .forms
        }

        private init(type: Datadog.CloneFormData.TypeValue, attributes: Datadog.CloneFormDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CloneFormData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloneFormData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forms
    }
}
