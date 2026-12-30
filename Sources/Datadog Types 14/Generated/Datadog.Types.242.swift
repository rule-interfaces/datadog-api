public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationStepDetail: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var analysis: String?
        public var entities: [Datadog.SecurityAgentInvestigationStepEntity]?

        public init(name: String, analysis: String? = nil, entities: [Datadog.SecurityAgentInvestigationStepEntity]? = nil) {
            self.name = name
            self.analysis = analysis
            self.entities = entities
        }
    }
}
