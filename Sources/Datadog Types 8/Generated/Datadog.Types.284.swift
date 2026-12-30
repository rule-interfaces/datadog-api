public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultVariable: Hashable, Sendable, JSON.Coded {
        public var err: String?
        public var errorMessage: String?
        public var example: String?
        public var id: String?
        public var name: String?
        public var pattern: String?
        public var secure: Bool?
        public var type: String?
        public var val: String?
        public var value: String?

        public init(
            err: String? = nil,
            errorMessage: String? = nil,
            example: String? = nil,
            id: String? = nil,
            name: String? = nil,
            pattern: String? = nil,
            secure: Bool? = nil,
            type: String? = nil,
            val: String? = nil,
            value: String? = nil
        ) {
            self.err = err
            self.errorMessage = errorMessage
            self.example = example
            self.id = id
            self.name = name
            self.pattern = pattern
            self.secure = secure
            self.type = type
            self.val = val
            self.value = value
        }
    }
}
