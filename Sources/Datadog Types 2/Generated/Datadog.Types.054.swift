public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityIntegrationConfigRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var config: JSON

        public init(config: JSON) {
            self.config = config
        }
    }
}
