import Coder_Macros
public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_8
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts20.V2.Synthetics.Tests.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MultipartPresignedUrls: MultipartPresignedUrls.Interface, Sendable {
        public protocol Interface {
            func create(
                publicId: String,
                _ request: DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.SyntheticsTestFileMultipartPresignedUrlsResponse
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/synthetics/tests"
        \.publicId
        "files/multipart-presigned-urls"
        HTTP.Body.json(DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Request.Create.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls {
    public enum Request {}
}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bucketKeyPrefix")
        public var bucketKeyPrefix: DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Request.Create.BucketKeyPrefix
        public var parts: [Datadog.SyntheticsTestFileMultipartPresignedUrlsPart]

        public init(
            bucketKeyPrefix: DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Request.Create.BucketKeyPrefix,
            parts: [Datadog.SyntheticsTestFileMultipartPresignedUrlsPart]
        ) {
            self.bucketKeyPrefix = bucketKeyPrefix
            self.parts = parts
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Request.Create.BucketKeyPrefix {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api-upload-file": .apiUploadFile
            case "browser-upload-file-step": .browserUploadFileStep
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiUploadFile: "api-upload-file"
        case .browserUploadFileStep: "browser-upload-file-step"
        case .other(let value): value
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Request.Create {
    public enum BucketKeyPrefix: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiUploadFile
        case browserUploadFileStep
        case other(String)
    }
}
