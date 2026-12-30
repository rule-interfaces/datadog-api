public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationIncidentFieldMappingsItems: Hashable, Sendable, JSON.Coded {
        public var caseField: String?
        public var incidentUserDefinedFieldId: String?

        public init(caseField: String? = nil, incidentUserDefinedFieldId: String? = nil) {
            self.caseField = caseField
            self.incidentUserDefinedFieldId = incidentUserDefinedFieldId
        }
    }
}
