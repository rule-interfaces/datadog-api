public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemInferredJourneyCandidateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DemInferredJourneyCandidateAttributes
        public var id: String
        public let type: Datadog.DemInferredJourneyCandidateData.TypeValue

        public init(attributes: Datadog.DemInferredJourneyCandidateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .journeys
        }

        private init(attributes: Datadog.DemInferredJourneyCandidateAttributes, id: String, type: Datadog.DemInferredJourneyCandidateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DemInferredJourneyCandidateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DemInferredJourneyCandidateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case journeys
    }
}
