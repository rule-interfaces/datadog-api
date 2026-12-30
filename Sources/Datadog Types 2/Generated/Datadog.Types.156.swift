public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUploadResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var partUrls: [String]?

        public init(partUrls: [String]? = nil) {
            self.partUrls = partUrls
        }
    }
}
