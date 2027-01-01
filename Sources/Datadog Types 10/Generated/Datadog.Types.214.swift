public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseCountGroup: Hashable, Sendable, JSON.Coded {
        public var group: String
        public var groupValues: [Datadog.CaseCountGroupValue]

        public init(group: String, groupValues: [Datadog.CaseCountGroupValue]) {
            self.group = group
            self.groupValues = groupValues
        }
    }
}
