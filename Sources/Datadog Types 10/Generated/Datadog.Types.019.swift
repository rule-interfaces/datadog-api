public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateDescription: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseUpdateDescriptionAttributes
        public let type: Datadog.CaseUpdateDescription.TypeValue

        public init(attributes: Datadog.CaseUpdateDescriptionAttributes) {
            self.attributes = attributes
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseUpdateDescriptionAttributes, type: Datadog.CaseUpdateDescription.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseUpdateDescription.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseUpdateDescription {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
