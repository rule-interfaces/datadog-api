public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateTitle: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseUpdateTitleAttributes
        public let type: Datadog.CaseUpdateTitle.TypeValue

        public init(attributes: Datadog.CaseUpdateTitleAttributes) {
            self.attributes = attributes
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseUpdateTitleAttributes, type: Datadog.CaseUpdateTitle.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseUpdateTitle.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseUpdateTitle {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
