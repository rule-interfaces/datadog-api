public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSuiteResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var deletedAt: String?
        public var publicId: String?

        public init(deletedAt: String? = nil, publicId: String? = nil) {
            self.deletedAt = deletedAt
            self.publicId = publicId
        }
    }
}
