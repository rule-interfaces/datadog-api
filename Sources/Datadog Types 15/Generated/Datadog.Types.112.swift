import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsApiMultistepSubtestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SyntheticsApiMultistepSubtestData.TypeValue.subtest)
        public let type: Datadog.SyntheticsApiMultistepSubtestData.TypeValue
        public var attributes: Datadog.SyntheticsApiMultistepSubtestAttributes?
        public var id: String?

        public init(attributes: Datadog.SyntheticsApiMultistepSubtestAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .subtest
        }

        private init(type: Datadog.SyntheticsApiMultistepSubtestData.TypeValue, attributes: Datadog.SyntheticsApiMultistepSubtestAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SyntheticsApiMultistepSubtestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsApiMultistepSubtestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case subtest
    }
}
