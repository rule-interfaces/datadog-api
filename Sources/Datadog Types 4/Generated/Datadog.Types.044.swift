public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentServiceNowRecordDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var assignmentGroup: String
        public var configurationItemMapping: String
        public var instanceName: String
        public var recordId: String?

        public init(assignmentGroup: String, configurationItemMapping: String, instanceName: String, recordId: String? = nil) {
            self.assignmentGroup = assignmentGroup
            self.configurationItemMapping = configurationItemMapping
            self.instanceName = instanceName
            self.recordId = recordId
        }
    }
}
