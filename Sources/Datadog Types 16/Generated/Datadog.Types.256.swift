public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationDataRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.DegradationDataRelationshipsCreatedByUser?
        public var lastModifiedByUser: Datadog.DegradationDataRelationshipsLastModifiedByUser?
        public var statusPage: Datadog.DegradationDataRelationshipsStatusPage?
        public var template: Datadog.DegradationDataRelationshipsTemplate?

        public init(
            createdByUser: Datadog.DegradationDataRelationshipsCreatedByUser? = nil,
            lastModifiedByUser: Datadog.DegradationDataRelationshipsLastModifiedByUser? = nil,
            statusPage: Datadog.DegradationDataRelationshipsStatusPage? = nil,
            template: Datadog.DegradationDataRelationshipsTemplate? = nil
        ) {
            self.createdByUser = createdByUser
            self.lastModifiedByUser = lastModifiedByUser
            self.statusPage = statusPage
            self.template = template
        }
    }
}
