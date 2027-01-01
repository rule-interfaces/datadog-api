import Coder_Macros
public import Datadog_Types
public import Datadog_Types_22
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts2.V2.Cost.Commitments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CommitmentList: CommitmentList.Interface, Sendable {
        public protocol Interface {
            func get(_ query: DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery) async throws(Datadog.Failure) -> Datadog.CommitmentsListResponse
        }
    }
}

extension DatadogContracts2.V2.Cost.Commitments.CommitmentList: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.Commitments.CommitmentList.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/commitments/commitment-list"
        HTTP.Query.form(DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.self)
    }
}

extension DatadogContracts2.V2.Cost.Commitments.CommitmentList {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var provider: DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.Provider
        public var start: Int64
        public var end: Int64
        public var product: String?
        @Named("productScope")
        public var productScope: DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.ProductScope?
        @Named("filterBy")
        public var filterBy: String?
        @Named("commitmentType")
        public var commitmentType: DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.CommitmentType?

        public init(
            provider: DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.Provider,
            start: Int64,
            end: Int64,
            product: String? = nil,
            productScope: DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.ProductScope? = nil,
            filterBy: String? = nil,
            commitmentType: DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.CommitmentType? = nil
        ) {
            self.provider = provider
            self.start = start
            self.end = end
            self.product = product
            self.productScope = productScope
            self.filterBy = filterBy
            self.commitmentType = commitmentType
        }
    }
}

extension DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.Provider {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.ProductScope {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery.CommitmentType {
    public var description: String { rawValue }
}

extension DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery {
    public enum Provider: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case aws
        case azure
        case gcp
    }
}

extension DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery {
    public enum ProductScope: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case single
        case all
    }
}

extension DatadogContracts2.V2.Cost.Commitments.CommitmentList.Request.GetQuery {
    public enum CommitmentType: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case ri
        case sp
        case ppp
        case flexCud = "flex-cud"
    }
}
