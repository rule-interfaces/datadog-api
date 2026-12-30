public import Datadog_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts20.V2.Synthetics.Tests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VersionHistory: VersionHistory.Interface, Sendable {
        public protocol Interface {
            func list(publicId: String, _ query: DatadogContracts20.V2.Synthetics.Tests.VersionHistory.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.SyntheticsTestVersionHistoryResponse
            func get(
                publicId: String,
                versionNumber: Int64,
                _ query: DatadogContracts20.V2.Synthetics.Tests.VersionHistory.Request.GetQuery
            ) async throws(Datadog.Failure) -> Datadog.SyntheticsTestVersionResponse
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.VersionHistory: HTTP.Interface {}

extension DatadogContracts20.V2.Synthetics.Tests.VersionHistory.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/synthetics/tests/fast/{}", "api/v2/synthetics/tests/network/{}")
        "api/v2/synthetics/tests"
        \.publicId
        "version_history"
        HTTP.Query.form(DatadogContracts20.V2.Synthetics.Tests.VersionHistory.Request.ListQuery.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.VersionHistory.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/synthetics/tests/browser/{}/results")
        "api/v2/synthetics/tests"
        \.publicId
        "version_history"
        \.versionNumber
        HTTP.Query.form(DatadogContracts20.V2.Synthetics.Tests.VersionHistory.Request.GetQuery.self)
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.VersionHistory {
    public enum Request {}
}

extension DatadogContracts20.V2.Synthetics.Tests.VersionHistory.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var lastVersionNumber: Int64?
        public var limit: Int64?

        public init(lastVersionNumber: Int64? = nil, limit: Int64? = nil) {
            self.lastVersionNumber = lastVersionNumber
            self.limit = limit
        }
    }
}

extension DatadogContracts20.V2.Synthetics.Tests.VersionHistory.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var includeChangeMetadata: Bool?
        public var onlyCheckExistence: Bool?

        public init(includeChangeMetadata: Bool? = nil, onlyCheckExistence: Bool? = nil) {
            self.includeChangeMetadata = includeChangeMetadata
            self.onlyCheckExistence = onlyCheckExistence
        }
    }
}
