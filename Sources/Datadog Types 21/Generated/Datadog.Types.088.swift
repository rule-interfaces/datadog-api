public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMRecoveryCreateAttributes
        public var type: String?

        public init(attributes: Datadog.RUMRecoveryCreateAttributes, type: String? = nil) {
            self.attributes = attributes
            self.type = type
        }
    }
}
