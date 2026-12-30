public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateResolvedReason: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseUpdateResolvedReasonAttributes
        public let type: Datadog.CaseUpdateResolvedReason.TypeValue

        public init(attributes: Datadog.CaseUpdateResolvedReasonAttributes) {
            self.attributes = attributes
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseUpdateResolvedReasonAttributes, type: Datadog.CaseUpdateResolvedReason.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseUpdateResolvedReason.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseUpdateResolvedReason {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
