public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMultipleRulesetsResponseDataAttributesRulesetsItemsRulesItemsTestsItems: Hashable, Sendable, JSON.Coded {
        public var annotationCount: Int64?
        public var code: String?
        public var filename: String?

        public init(annotationCount: Int64? = nil, code: String? = nil, filename: String? = nil) {
            self.annotationCount = annotationCount
            self.code = code
            self.filename = filename
        }
    }
}
