public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedOrgsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ManagedOrgsData
        public var included: [Datadog.OrgData]

        public init(data: Datadog.ManagedOrgsData, included: [Datadog.OrgData]) {
            self.data = data
            self.included = included
        }
    }
}
