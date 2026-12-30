public import Coder
public import Datadog_Types
public import Datadog_Types_23
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension DatadogContracts16.V2.ProductCatalog {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Skus: Skus.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts16.V2.ProductCatalog.Skus.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.ProductCatalogSKUsResponse
        }
    }
}

extension DatadogContracts16.V2.ProductCatalog.Skus: HTTP.Interface {}

extension DatadogContracts16.V2.ProductCatalog.Skus.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/product-catalog/skus"
        HTTP.Query.form(DatadogContracts16.V2.ProductCatalog.Skus.Request.ListQuery.self)
    }
}

extension DatadogContracts16.V2.ProductCatalog.Skus {
    public enum Request {}
}

extension DatadogContracts16.V2.ProductCatalog.Skus.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public let version: DatadogContracts16.V2.ProductCatalog.Skus.Request.ListQuery.Version
        public var asOfDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(asOfDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.asOfDate = asOfDate
            self.version = .v1
        }

        private init(version: DatadogContracts16.V2.ProductCatalog.Skus.Request.ListQuery.Version, asOfDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?) {
            self.version = version
            self.asOfDate = asOfDate
        }
    }
}

extension DatadogContracts16.V2.ProductCatalog.Skus.Request.ListQuery.Version {
    public var description: String { rawValue }
}

extension DatadogContracts16.V2.ProductCatalog.Skus.Request.ListQuery {
    public enum Version: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case v1
    }
}
