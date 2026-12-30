public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TerraformCloudAuthPersonaMappingCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var accountIdentifier: String
        public var issuerUrl: Datadog.TerraformCloudAuthPersonaMappingCreateAttributes.IssuerUrl
        public var subPattern: String

        public init(accountIdentifier: String, issuerUrl: Datadog.TerraformCloudAuthPersonaMappingCreateAttributes.IssuerUrl, subPattern: String) {
            self.accountIdentifier = accountIdentifier
            self.issuerUrl = issuerUrl
            self.subPattern = subPattern
        }
    }
}

extension Datadog.TerraformCloudAuthPersonaMappingCreateAttributes.IssuerUrl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "https://app.terraform.io": .httpsAppTerraformIo
            case "https://app.eu.terraform.io": .httpsAppEuTerraformIo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .httpsAppTerraformIo: "https://app.terraform.io"
        case .httpsAppEuTerraformIo: "https://app.eu.terraform.io"
        case .other(let value): value
        }
    }
}

extension Datadog.TerraformCloudAuthPersonaMappingCreateAttributes {
    public enum IssuerUrl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case httpsAppTerraformIo
        case httpsAppEuTerraformIo
        case other(String)
    }
}
