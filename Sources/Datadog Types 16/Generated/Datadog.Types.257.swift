public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationUpdateDataRelationships: Hashable, Sendable, JSON.Coded {
        public var createdByUser: Datadog.DegradationUpdateDataRelationshipsUser?
        public var degradation: Datadog.DegradationUpdateDataRelationshipsDegradation?
        public var deletedByUser: Datadog.DegradationUpdateDataRelationshipsUser?
        public var lastModifiedByUser: Datadog.DegradationUpdateDataRelationshipsUser?
        public var statusPage: Datadog.DegradationUpdateDataRelationshipsStatusPage?

        public init(
            createdByUser: Datadog.DegradationUpdateDataRelationshipsUser? = nil,
            degradation: Datadog.DegradationUpdateDataRelationshipsDegradation? = nil,
            deletedByUser: Datadog.DegradationUpdateDataRelationshipsUser? = nil,
            lastModifiedByUser: Datadog.DegradationUpdateDataRelationshipsUser? = nil,
            statusPage: Datadog.DegradationUpdateDataRelationshipsStatusPage? = nil
        ) {
            self.createdByUser = createdByUser
            self.degradation = degradation
            self.deletedByUser = deletedByUser
            self.lastModifiedByUser = lastModifiedByUser
            self.statusPage = statusPage
        }
    }
}
