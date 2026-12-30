public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAuthConfigKeys: Hashable, Sendable, JSON.Coded {
        public var accessKeyId: String
        public var secretAccessKey: String?

        public init(accessKeyId: String, secretAccessKey: String? = nil) {
            self.accessKeyId = accessKeyId
            self.secretAccessKey = secretAccessKey
        }
    }
}
