public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneyResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DemJourneyResponseAttributes
        public var id: String
        public let type: Datadog.DemJourneyResponseData.TypeValue

        public init(attributes: Datadog.DemJourneyResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .journeys
        }

        private init(attributes: Datadog.DemJourneyResponseAttributes, id: String, type: Datadog.DemJourneyResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DemJourneyResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DemJourneyResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case journeys
    }
}
