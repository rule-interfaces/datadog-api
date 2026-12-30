public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseBulkUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseBulkUpdateRequestAttributes
        public let type: Datadog.CaseBulkUpdateRequestData.TypeValue

        public init(attributes: Datadog.CaseBulkUpdateRequestAttributes) {
            self.attributes = attributes
            self.type = .bulk
        }

        private init(attributes: Datadog.CaseBulkUpdateRequestAttributes, type: Datadog.CaseBulkUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseBulkUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseBulkUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bulk
    }
}
