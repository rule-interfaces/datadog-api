public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScorecardListResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ScorecardListResponseAttributes
        public var id: String
        public let type: Datadog.ScorecardListResponseData.TypeValue

        public init(attributes: Datadog.ScorecardListResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .scorecard
        }

        private init(attributes: Datadog.ScorecardListResponseAttributes, id: String, type: Datadog.ScorecardListResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ScorecardListResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScorecardListResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scorecard
    }
}
