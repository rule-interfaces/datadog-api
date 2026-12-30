import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsApiMultistepParentTestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SyntheticsApiMultistepParentTestData.TypeValue.parentTest)
        public let type: Datadog.SyntheticsApiMultistepParentTestData.TypeValue
        public var attributes: Datadog.SyntheticsApiMultistepParentTestAttributes?
        public var id: String?

        public init(attributes: Datadog.SyntheticsApiMultistepParentTestAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .parentTest
        }

        private init(type: Datadog.SyntheticsApiMultistepParentTestData.TypeValue, attributes: Datadog.SyntheticsApiMultistepParentTestAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SyntheticsApiMultistepParentTestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsApiMultistepParentTestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case parentTest = "parent_test"
    }
}
