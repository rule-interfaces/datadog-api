public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsSchemaData: Hashable, Sendable, JSON.Coded {
        public var className: String
        public var classUid: Int64
        public var schemaType: String
        public var version: String
        public var profiles: [String]?

        public init(className: String, classUid: Int64, schemaType: String, version: String, profiles: [String]? = nil) {
            self.className = className
            self.classUid = classUid
            self.schemaType = schemaType
            self.version = version
            self.profiles = profiles
        }
    }
}
