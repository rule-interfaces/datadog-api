public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSamplesRelationship: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.IssueSampleReference]

        public init(data: [Datadog.IssueSampleReference]) {
            self.data = data
        }
    }
}
