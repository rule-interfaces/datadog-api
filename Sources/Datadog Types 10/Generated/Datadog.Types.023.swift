public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateStatus: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseUpdateStatusAttributes
        public let type: Datadog.CaseUpdateStatus.TypeValue

        public init(attributes: Datadog.CaseUpdateStatusAttributes) {
            self.attributes = attributes
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseUpdateStatusAttributes, type: Datadog.CaseUpdateStatus.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseUpdateStatus.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseUpdateStatus {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
