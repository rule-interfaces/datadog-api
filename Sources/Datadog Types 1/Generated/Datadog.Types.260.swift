public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseManagementIntegrationTemplateData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.CaseManagementIntegrationTemplateData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .integrationTemplates
        }

        private init(id: String, type: Datadog.CaseManagementIntegrationTemplateData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CaseManagementIntegrationTemplateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseManagementIntegrationTemplateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationTemplates = "integration_templates"
    }
}
