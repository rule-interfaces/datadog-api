public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingCaseResponseDataRelationships: Hashable, Sendable, JSON.Coded {
        public var createdBy: Datadog.RelationshipToUser?
        public var modifiedBy: Datadog.RelationshipToUser?
        public var project: Datadog.CaseManagementProject?

        public init(createdBy: Datadog.RelationshipToUser? = nil, modifiedBy: Datadog.RelationshipToUser? = nil, project: Datadog.CaseManagementProject? = nil) {
            self.createdBy = createdBy
            self.modifiedBy = modifiedBy
            self.project = project
        }
    }
}
