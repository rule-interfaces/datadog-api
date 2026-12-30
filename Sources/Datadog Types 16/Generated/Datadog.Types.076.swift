public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUploadResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateUploadResponseData?

        public init(data: Datadog.CreateUploadResponseData? = nil) {
            self.data = data
        }
    }
}
