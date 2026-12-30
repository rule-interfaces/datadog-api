public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityRiskContributorsAttributes: Hashable, Sendable, JSON.Coded {
        public var custom: Datadog.EntityRiskContributorsCustom

        public init(custom: Datadog.EntityRiskContributorsCustom) {
            self.custom = custom
        }
    }
}
