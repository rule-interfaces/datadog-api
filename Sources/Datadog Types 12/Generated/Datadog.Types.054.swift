public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInvestigationsResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ListInvestigationsResponseDataAttributes
        public var id: String
        public let type: Datadog.ListInvestigationsResponseData.TypeValue

        public init(attributes: Datadog.ListInvestigationsResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .investigation
        }

        private init(attributes: Datadog.ListInvestigationsResponseDataAttributes, id: String, type: Datadog.ListInvestigationsResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ListInvestigationsResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ListInvestigationsResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case investigation
    }
}
