public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDegradationTemplateRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateDegradationTemplateRequestData.TypeValue
        public var attributes: Datadog.CreateDegradationTemplateRequestDataAttributes?

        public init(attributes: Datadog.CreateDegradationTemplateRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .degradationTemplates
        }

        private init(type: Datadog.CreateDegradationTemplateRequestData.TypeValue, attributes: Datadog.CreateDegradationTemplateRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CreateDegradationTemplateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateDegradationTemplateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case degradationTemplates = "degradation_templates"
    }
}
