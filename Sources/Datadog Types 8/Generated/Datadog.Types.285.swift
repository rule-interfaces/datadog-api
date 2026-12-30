public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultRumContext: Hashable, Sendable, JSON.Coded {
        public var applicationId: String?
        public var sessionId: String?
        public var viewId: String?

        public init(applicationId: String? = nil, sessionId: String? = nil, viewId: String? = nil) {
            self.applicationId = applicationId
            self.sessionId = sessionId
            self.viewId = viewId
        }
    }
}
