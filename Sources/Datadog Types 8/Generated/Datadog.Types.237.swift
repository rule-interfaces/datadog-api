public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultFailure: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var internalCode: String?
        public var internalMessage: String?
        public var message: String?

        public init(code: String? = nil, internalCode: String? = nil, internalMessage: String? = nil, message: String? = nil) {
            self.code = code
            self.internalCode = internalCode
            self.internalMessage = internalMessage
            self.message = message
        }
    }
}
