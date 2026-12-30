public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAssertionJavascript: Hashable, Sendable, JSON.Coded {
        public var code: String
        public let type: Datadog.SyntheticsAssertionJavascript.TypeValue

        public init(code: String) {
            self.code = code
            self.type = .javascript
        }

        private init(code: String, type: Datadog.SyntheticsAssertionJavascript.TypeValue) {
            self.code = code
            self.type = type
        }
    }
}

extension Datadog.SyntheticsAssertionJavascript.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsAssertionJavascript {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case javascript
    }
}
