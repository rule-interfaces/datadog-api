public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneratedMetricAttributesRelationship: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GeneratedMetricAttributesRelationshipData?
        public var links: Datadog.GeneratedMetricAttributesRelationshipLinks?

        public init(data: Datadog.GeneratedMetricAttributesRelationshipData? = nil, links: Datadog.GeneratedMetricAttributesRelationshipLinks? = nil) {
            self.data = data
            self.links = links
        }
    }
}
