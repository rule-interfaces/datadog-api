public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvestigationResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GetInvestigationResponseDataAttributes
        public var id: String
        public let type: Datadog.GetInvestigationResponseData.TypeValue

        public init(attributes: Datadog.GetInvestigationResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .investigation
        }

        private init(attributes: Datadog.GetInvestigationResponseDataAttributes, id: String, type: Datadog.GetInvestigationResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GetInvestigationResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GetInvestigationResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case investigation
    }
}
