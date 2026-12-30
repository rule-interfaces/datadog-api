public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityDataScannerConditionParameters: Hashable, Sendable, JSON.Coded {
        public var list: [String]?
        public var options: Datadog.ApplicationSecurityDataScannerConditionOptions?
        public var regex: String?

        public init(list: [String]? = nil, options: Datadog.ApplicationSecurityDataScannerConditionOptions? = nil, regex: String? = nil) {
            self.list = list
            self.options = options
            self.regex = regex
        }
    }
}
