public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBackfilledDegradationRequestDataRelationshipsTemplateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.CreateBackfilledDegradationRequestDataRelationshipsTemplateData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .degradationTemplates
        }

        private init(id: String, type: Datadog.CreateBackfilledDegradationRequestDataRelationshipsTemplateData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CreateBackfilledDegradationRequestDataRelationshipsTemplateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateBackfilledDegradationRequestDataRelationshipsTemplateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case degradationTemplates = "degradation_templates"
    }
}
