public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDegradationRequestDataRelationshipsTemplateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.CreateDegradationRequestDataRelationshipsTemplateData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .degradationTemplates
        }

        private init(id: String, type: Datadog.CreateDegradationRequestDataRelationshipsTemplateData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CreateDegradationRequestDataRelationshipsTemplateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateDegradationRequestDataRelationshipsTemplateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case degradationTemplates = "degradation_templates"
    }
}
