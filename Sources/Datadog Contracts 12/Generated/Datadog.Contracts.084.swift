import Coder_Macros
public import Datadog_Types
public import Datadog_Types_8
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Synthetics.Tests.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Download: Download.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                publicId: String,
                _ request: DatadogContracts12.V2.Synthetics.Tests.Files.Download.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.SyntheticsTestFileDownloadResponse
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Tests.Files.Download: HTTP.Interface {}

extension DatadogContracts12.V2.Synthetics.Tests.Files.Download.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/synthetics/tests"
        \.publicId
        "files/download"
        HTTP.Body.json(DatadogContracts12.V2.Synthetics.Tests.Files.Download.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts12.V2.Synthetics.Tests.Files.Download {
    public enum RequestValues {}
}

extension DatadogContracts12.V2.Synthetics.Tests.Files.Download.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("bucketKey")
        public var bucketKey: String

        public init(bucketKey: String) {
            self.bucketKey = bucketKey
        }
    }
}
