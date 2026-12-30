public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LicensesListResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LicensesListResponseDataAttributes
        public var id: String
        public let type: Datadog.LicensesListResponseData.TypeValue

        public init(attributes: Datadog.LicensesListResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .licenserequest
        }

        private init(attributes: Datadog.LicensesListResponseDataAttributes, id: String, type: Datadog.LicensesListResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LicensesListResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LicensesListResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case licenserequest
    }
}
