public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationTemplateDataRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.DegradationTemplateDataRelationshipsCreatedByUser?
        public var lastModifiedByUser: Datadog.DegradationTemplateDataRelationshipsLastModifiedByUser?
        public var statusPage: Datadog.DegradationTemplateDataRelationshipsStatusPage?

        public init(
            createdByUser: Datadog.DegradationTemplateDataRelationshipsCreatedByUser? = nil,
            lastModifiedByUser: Datadog.DegradationTemplateDataRelationshipsLastModifiedByUser? = nil,
            statusPage: Datadog.DegradationTemplateDataRelationshipsStatusPage? = nil
        ) {
            self.createdByUser = createdByUser
            self.lastModifiedByUser = lastModifiedByUser
            self.statusPage = statusPage
        }
    }
}
