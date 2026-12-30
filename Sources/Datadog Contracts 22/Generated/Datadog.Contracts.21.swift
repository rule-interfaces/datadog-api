public import Datadog_Types
public import Datadog_Types_9
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts22.V1.Integration.Aws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Filtering: Filtering.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DatadogContracts22.V1.Integration.Aws.Filtering.Request.ListQuery) async throws(Datadog.Failure) -> Datadog.AWSTagFilterListResponse
            func create(_ request: DatadogContracts22.V1.Integration.Aws.Filtering.Request.Create) async throws(Datadog.Failure) -> JSON
            func delete(_ request: DatadogContracts22.V1.Integration.Aws.Filtering.Request.Delete) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws.Filtering: HTTP.Interface {}

extension DatadogContracts22.V1.Integration.Aws.Filtering.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/integration/aws/filtering"
        HTTP.Query.form(DatadogContracts22.V1.Integration.Aws.Filtering.Request.ListQuery.self)
    }
}

extension DatadogContracts22.V1.Integration.Aws.Filtering.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/integration/aws/filtering"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Aws.Filtering.Request.Create.self)
    }
}

extension DatadogContracts22.V1.Integration.Aws.Filtering.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/integration/aws/filtering"
        HTTP.Body.json(DatadogContracts22.V1.Integration.Aws.Filtering.Request.Delete.self)
    }
}

extension DatadogContracts22.V1.Integration.Aws.Filtering {
    public enum Request {}
}

extension DatadogContracts22.V1.Integration.Aws.Filtering.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var accountId: String

        public init(accountId: String) {
            self.accountId = accountId
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws.Filtering.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var namespace: DatadogContracts22.V1.Integration.Aws.Filtering.Request.Create.Namespace?
        public var tagFilterStr: String?

        public init(accountId: String? = nil, namespace: DatadogContracts22.V1.Integration.Aws.Filtering.Request.Create.Namespace? = nil, tagFilterStr: String? = nil) {
            self.accountId = accountId
            self.namespace = namespace
            self.tagFilterStr = tagFilterStr
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws.Filtering.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var namespace: DatadogContracts22.V1.Integration.Aws.Filtering.Request.Delete.Namespace?

        public init(accountId: String? = nil, namespace: DatadogContracts22.V1.Integration.Aws.Filtering.Request.Delete.Namespace? = nil) {
            self.accountId = accountId
            self.namespace = namespace
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws.Filtering.Request.Create.Namespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elb": .elb
            case "application_elb": .applicationElb
            case "sqs": .sqs
            case "rds": .rds
            case "custom": .custom
            case "network_elb": .networkElb
            case "lambda": .lambda
            case "step_functions": .stepFunctions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elb: "elb"
        case .applicationElb: "application_elb"
        case .sqs: "sqs"
        case .rds: "rds"
        case .custom: "custom"
        case .networkElb: "network_elb"
        case .lambda: "lambda"
        case .stepFunctions: "step_functions"
        case .other(let value): value
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws.Filtering.Request.Create {
    public enum Namespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elb
        case applicationElb
        case sqs
        case rds
        case custom
        case networkElb
        case lambda
        case stepFunctions
        case other(String)
    }
}

extension DatadogContracts22.V1.Integration.Aws.Filtering.Request.Delete.Namespace {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "elb": .elb
            case "application_elb": .applicationElb
            case "sqs": .sqs
            case "rds": .rds
            case "custom": .custom
            case "network_elb": .networkElb
            case "lambda": .lambda
            case "step_functions": .stepFunctions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elb: "elb"
        case .applicationElb: "application_elb"
        case .sqs: "sqs"
        case .rds: "rds"
        case .custom: "custom"
        case .networkElb: "network_elb"
        case .lambda: "lambda"
        case .stepFunctions: "step_functions"
        case .other(let value): value
        }
    }
}

extension DatadogContracts22.V1.Integration.Aws.Filtering.Request.Delete {
    public enum Namespace: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elb
        case applicationElb
        case sqs
        case rds
        case custom
        case networkElb
        case lambda
        case stepFunctions
        case other(String)
    }
}
