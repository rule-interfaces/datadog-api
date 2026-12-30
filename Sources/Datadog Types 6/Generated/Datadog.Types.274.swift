public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostmortemCellDefinition: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: Datadog.PostmortemCellDefinition.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .markdown
        }

        private init(text: String, type: Datadog.PostmortemCellDefinition.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension Datadog.PostmortemCellDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PostmortemCellDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case markdown
    }
}
