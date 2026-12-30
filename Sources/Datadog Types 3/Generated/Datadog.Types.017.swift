public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvestigationResponseLinks: Hashable, Sendable, JSON.Coded {
        public var `self`: String

        public init(self _self: String) {
            self.`self` = _self
        }
    }
}
