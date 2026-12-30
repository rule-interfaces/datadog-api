public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchingSignalData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MatchingSignalAttributes
        public var id: String
        public let type: Datadog.MatchingSignalData.TypeValue

        public init(attributes: Datadog.MatchingSignalAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .matchingSignal
        }

        private init(attributes: Datadog.MatchingSignalAttributes, id: String, type: Datadog.MatchingSignalData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MatchingSignalData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MatchingSignalData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case matchingSignal = "matching_signal"
    }
}
