import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestRequestCertificateItem: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var filename: String?
        @Named("updatedAt")
        public var updatedAt: String?

        public init(content: String? = nil, filename: String? = nil, updatedAt: String? = nil) {
            self.content = content
            self.filename = filename
            self.updatedAt = updatedAt
        }
    }
}
