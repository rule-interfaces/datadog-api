public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultStepElementUpdates: Hashable, Sendable, JSON.Coded {
        public var multiLocator: [String: String]?
        public var targetOuterHtml: String?
        public var version: Int64?

        public init(multiLocator: [String: String]? = nil, targetOuterHtml: String? = nil, version: Int64? = nil) {
            self.multiLocator = multiLocator
            self.targetOuterHtml = targetOuterHtml
            self.version = version
        }
    }
}
