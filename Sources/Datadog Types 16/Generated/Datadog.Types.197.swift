public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseCountResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var groups: [Datadog.CaseCountGroup]

        public init(groups: [Datadog.CaseCountGroup]) {
            self.groups = groups
        }
    }
}
