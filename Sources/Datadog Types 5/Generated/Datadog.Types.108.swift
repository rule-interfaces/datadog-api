public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpScanRequestDataAttributesLibrariesItems: Hashable, Sendable, JSON.Coded {
        public var isDev: Bool
        public var isDirect: Bool
        public var packageManager: String
        public var purl: String
        public var exclusions: [String]?
        public var targetFrameworks: [String]?

        public init(isDev: Bool, isDirect: Bool, packageManager: String, purl: String, exclusions: [String]? = nil, targetFrameworks: [String]? = nil) {
            self.isDev = isDev
            self.isDirect = isDirect
            self.packageManager = packageManager
            self.purl = purl
            self.exclusions = exclusions
            self.targetFrameworks = targetFrameworks
        }
    }
}
