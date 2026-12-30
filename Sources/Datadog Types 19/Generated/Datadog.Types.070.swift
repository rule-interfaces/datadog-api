public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSkillResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityAgentSkillData

        public init(data: Datadog.SecurityAgentSkillData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyConfigurationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SignalGroupingStrategyConfigurationData

        public init(data: Datadog.SignalGroupingStrategyConfigurationData) {
            self.data = data
        }
    }
}
