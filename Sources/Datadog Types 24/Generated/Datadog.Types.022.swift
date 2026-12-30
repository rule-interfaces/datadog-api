public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneyCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DemJourneyCreateAttributes
        public let type: Datadog.DemJourneyCreateData.TypeValue

        public init(attributes: Datadog.DemJourneyCreateAttributes) {
            self.attributes = attributes
            self.type = .journeys
        }

        private init(attributes: Datadog.DemJourneyCreateAttributes, type: Datadog.DemJourneyCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DemJourneyCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DemJourneyCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case journeys
    }
}
