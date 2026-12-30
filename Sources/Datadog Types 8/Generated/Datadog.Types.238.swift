public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultTrace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var otelId: String?

        public init(id: String? = nil, otelId: String? = nil) {
            self.id = id
            self.otelId = otelId
        }
    }
}
