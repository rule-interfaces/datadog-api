import Coder_Macros
public import Datadog_Types
public import Datadog_Types_24
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scalar: Scalar.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.CommitmentsOnDemandHotspotsScalarResponse
        }
    }
}

extension DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/commitments/on-demand-hot-spots/scalar"
        HTTP.Query.form(DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Request.GetQuery.self)
    }
}

extension DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var provider: DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Request.GetQuery.Provider
        public var start: Int64
        public var end: Int64
        public var product: String?
        @Named("productScope")
        public var productScope: DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Request.GetQuery.ProductScope?
        @Named("filterBy")
        public var filterBy: String?

        public init(
            provider: DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Request.GetQuery.Provider,
            start: Int64,
            end: Int64,
            product: String? = nil,
            productScope: DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Request.GetQuery.ProductScope? = nil,
            filterBy: String? = nil
        ) {
            self.provider = provider
            self.start = start
            self.end = end
            self.product = product
            self.productScope = productScope
            self.filterBy = filterBy
        }
    }
}

extension DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Request.GetQuery.Provider {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Request.GetQuery.ProductScope {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Request.GetQuery {
    public enum Provider: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case aws
        case azure
        case gcp
    }
}

extension DatadogContracts2.V2.Cost.Commitments.OnDemandHotSpots.Scalar.Request.GetQuery {
    public enum ProductScope: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case single
        case all
    }
}
