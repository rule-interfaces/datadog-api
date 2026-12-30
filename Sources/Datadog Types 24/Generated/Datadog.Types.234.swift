public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemInferredJourneyIgnoredData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DemInferredJourneyIgnoredAttributes
        public var id: String
        public let type: Datadog.DemInferredJourneyIgnoredData.TypeValue

        public init(attributes: Datadog.DemInferredJourneyIgnoredAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .journeys
        }

        private init(attributes: Datadog.DemInferredJourneyIgnoredAttributes, id: String, type: Datadog.DemInferredJourneyIgnoredData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DemInferredJourneyIgnoredData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DemInferredJourneyIgnoredData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case journeys
    }
}
