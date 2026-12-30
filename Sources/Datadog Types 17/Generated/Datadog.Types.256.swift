public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceControlMitigationDefinition: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var executionModes: [String]
        public var id: String
        public var permissions: [String]
        public var supportedParameters: [Datadog.GovernanceControlParameterDefinition]
        public var title: String

        public init(description: String, executionModes: [String], id: String, permissions: [String], supportedParameters: [Datadog.GovernanceControlParameterDefinition], title: String) {
            self.description = description
            self.executionModes = executionModes
            self.id = id
            self.permissions = permissions
            self.supportedParameters = supportedParameters
            self.title = title
        }
    }
}
