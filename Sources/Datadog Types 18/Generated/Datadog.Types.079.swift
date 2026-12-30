public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchDegradationTemplateRequestData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.PatchDegradationTemplateRequestData.TypeValue
        public var attributes: Datadog.PatchDegradationTemplateRequestDataAttributes?

        public init(id: String, attributes: Datadog.PatchDegradationTemplateRequestDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .degradationTemplates
        }

        private init(id: String, type: Datadog.PatchDegradationTemplateRequestData.TypeValue, attributes: Datadog.PatchDegradationTemplateRequestDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.PatchDegradationTemplateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchDegradationTemplateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case degradationTemplates = "degradation_templates"
    }
}
