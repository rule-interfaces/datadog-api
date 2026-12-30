public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_21
public import Datadog_Types_22
public import Datadog_Types_23
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum ActionConnectionIntegration: Hashable, Sendable, JSON.Coded {
        indirect case awsIntegration(Datadog.AWSIntegration)
        indirect case anthropicIntegration(Datadog.AnthropicIntegration)
        indirect case asanaIntegration(Datadog.AsanaIntegration)
        indirect case azureIntegration(Datadog.AzureIntegration)
        indirect case circleCiIntegration(Datadog.CircleCIIntegration)
        indirect case clickupIntegration(Datadog.ClickupIntegration)
        indirect case cloudflareIntegration(Datadog.CloudflareIntegration)
        indirect case configCatIntegration(Datadog.ConfigCatIntegration)
        indirect case datadogIntegration(Datadog.DatadogIntegration)
        indirect case fastlyIntegration(Datadog.FastlyIntegration)
        indirect case freshserviceIntegration(Datadog.FreshserviceIntegration)
        indirect case gcpIntegration(Datadog.GCPIntegration)
        indirect case geminiIntegration(Datadog.GeminiIntegration)
        indirect case githubIntegration(Datadog.GithubIntegration)
        indirect case gitlabIntegration(Datadog.GitlabIntegration)
        indirect case greyNoiseIntegration(Datadog.GreyNoiseIntegration)
        indirect case httpIntegration(Datadog.HTTPIntegration)
        indirect case launchDarklyIntegration(Datadog.LaunchDarklyIntegration)
        indirect case notionIntegration(Datadog.NotionIntegration)
        indirect case oktaIntegration(Datadog.OktaIntegration)
        indirect case openAiIntegration(Datadog.OpenAIIntegration)
        indirect case serviceNowIntegration(Datadog.ServiceNowIntegration)
        indirect case splitIntegration(Datadog.SplitIntegration)
        indirect case statsigIntegration(Datadog.StatsigIntegration)
        indirect case virusTotalIntegration(Datadog.VirusTotalIntegration)
        case other(JSON)
    }
}

extension Datadog.ActionConnectionIntegration {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("HTTP") { return .httpIntegration(try Datadog.HTTPIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Anthropic") { return .anthropicIntegration(try Datadog.AnthropicIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Asana") { return .asanaIntegration(try Datadog.AsanaIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Azure") { return .azureIntegration(try Datadog.AzureIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CircleCI") { return .circleCiIntegration(try Datadog.CircleCIIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Clickup") { return .clickupIntegration(try Datadog.ClickupIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Cloudflare") { return .cloudflareIntegration(try Datadog.CloudflareIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ConfigCat") { return .configCatIntegration(try Datadog.ConfigCatIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Datadog") { return .datadogIntegration(try Datadog.DatadogIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Fastly") { return .fastlyIntegration(try Datadog.FastlyIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Freshservice") { return .freshserviceIntegration(try Datadog.FreshserviceIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("GCP") { return .gcpIntegration(try Datadog.GCPIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Gemini") { return .geminiIntegration(try Datadog.GeminiIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Github") { return .githubIntegration(try Datadog.GithubIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Gitlab") { return .gitlabIntegration(try Datadog.GitlabIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("GreyNoise") { return .greyNoiseIntegration(try Datadog.GreyNoiseIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("LaunchDarkly") { return .launchDarklyIntegration(try Datadog.LaunchDarklyIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Notion") { return .notionIntegration(try Datadog.NotionIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Okta") { return .oktaIntegration(try Datadog.OktaIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OpenAI") { return .openAiIntegration(try Datadog.OpenAIIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ServiceNow") { return .serviceNowIntegration(try Datadog.ServiceNowIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Split") { return .splitIntegration(try Datadog.SplitIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("Statsig") { return .statsigIntegration(try Datadog.StatsigIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("VirusTotal") { return .virusTotalIntegration(try Datadog.VirusTotalIntegration.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("AWS") { return .awsIntegration(try Datadog.AWSIntegration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .awsIntegration(let value): try Datadog.AWSIntegration.coder.json(value)
                case .anthropicIntegration(let value): try Datadog.AnthropicIntegration.coder.json(value)
                case .asanaIntegration(let value): try Datadog.AsanaIntegration.coder.json(value)
                case .azureIntegration(let value): try Datadog.AzureIntegration.coder.json(value)
                case .circleCiIntegration(let value): try Datadog.CircleCIIntegration.coder.json(value)
                case .clickupIntegration(let value): try Datadog.ClickupIntegration.coder.json(value)
                case .cloudflareIntegration(let value): try Datadog.CloudflareIntegration.coder.json(value)
                case .configCatIntegration(let value): try Datadog.ConfigCatIntegration.coder.json(value)
                case .datadogIntegration(let value): try Datadog.DatadogIntegration.coder.json(value)
                case .fastlyIntegration(let value): try Datadog.FastlyIntegration.coder.json(value)
                case .freshserviceIntegration(let value): try Datadog.FreshserviceIntegration.coder.json(value)
                case .gcpIntegration(let value): try Datadog.GCPIntegration.coder.json(value)
                case .geminiIntegration(let value): try Datadog.GeminiIntegration.coder.json(value)
                case .githubIntegration(let value): try Datadog.GithubIntegration.coder.json(value)
                case .gitlabIntegration(let value): try Datadog.GitlabIntegration.coder.json(value)
                case .greyNoiseIntegration(let value): try Datadog.GreyNoiseIntegration.coder.json(value)
                case .httpIntegration(let value): try Datadog.HTTPIntegration.coder.json(value)
                case .launchDarklyIntegration(let value): try Datadog.LaunchDarklyIntegration.coder.json(value)
                case .notionIntegration(let value): try Datadog.NotionIntegration.coder.json(value)
                case .oktaIntegration(let value): try Datadog.OktaIntegration.coder.json(value)
                case .openAiIntegration(let value): try Datadog.OpenAIIntegration.coder.json(value)
                case .serviceNowIntegration(let value): try Datadog.ServiceNowIntegration.coder.json(value)
                case .splitIntegration(let value): try Datadog.SplitIntegration.coder.json(value)
                case .statsigIntegration(let value): try Datadog.StatsigIntegration.coder.json(value)
                case .virusTotalIntegration(let value): try Datadog.VirusTotalIntegration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
