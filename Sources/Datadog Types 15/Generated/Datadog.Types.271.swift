public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultWarning: Hashable, Sendable, JSON.Coded {
        public var elementBounds: [Datadog.SyntheticsTestResultBounds]?
        public var message: String?
        public var type: String?

        public init(elementBounds: [Datadog.SyntheticsTestResultBounds]? = nil, message: String? = nil, type: String? = nil) {
            self.elementBounds = elementBounds
            self.message = message
            self.type = type
        }
    }
}
