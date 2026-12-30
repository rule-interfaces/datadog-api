public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneyCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var journeyRum: Datadog.DemJourneyRum
        public var name: String
        public var tags: [String]
        public var description: String?
        public var variants: [Datadog.DemVariant]?

        public init(journeyRum: Datadog.DemJourneyRum, name: String, tags: [String], description: String? = nil, variants: [Datadog.DemVariant]? = nil) {
            self.journeyRum = journeyRum
            self.name = name
            self.tags = tags
            self.description = description
            self.variants = variants
        }
    }
}
