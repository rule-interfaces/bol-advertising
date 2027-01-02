# bol-advertising

An unofficial interface for the bol API. Not affiliated with or endorsed by bol.

bol's Advertising API as Swift contracts and types. Independent of bol.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/bol-advertising", branch: "main")`
- `.product(name: "Bol Advertising", package: "bol-advertising")`
- `.product(name: "Bol Advertising HTTP Client", package: "bol-advertising")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Bol Advertising Test Support", package: "bol-advertising")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

### Calls that can spend your money

These change what an advertiser's account at bol pays or may pay. A campaign, ad group, ad or target that is enabled can start to spend at once.

- Starting or changing campaigns and their daily and total budgets: `campaigns.create`, `campaigns.update`.
- Bids, and what is bid on: `adGroups.create`, `adGroups.update`, `ads.create`, `ads.update`, `keywords.create`, `keywords.update`, `targetCategories.create`, `targetCategories.update`, `targetProducts.create`, `targetProducts.update`, `expressions.create`.
- Account budgets and how budgets are applied: `accountBudgets.create`, `accountBudgets.update`, `budgetSettings.replace`.
- Removing an exclusion lets ads show where they did not: `negativeKeywords.delete`, `negativeTargetCategories.delete`, `expressions.delete`.

Adding an exclusion (`negativeKeywords.create`, `negativeTargetCategories.create`), every `list` call, `budgetSettings.get`, `performance`, `insights` and the bulk reports only read or narrow.

## Products

- `Bol Advertising` (library)
- `Bol Advertising HTTP Client` (library)
- `Bol Advertising Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Bol_Advertising

- `Bol.Advertising.API` (typealias)
- `Bol.Advertising.Path` (struct)
- `Bol.Advertising.Path.AccountBudgets` (struct)
- `Bol.Advertising.Path.AccountBudgets.List` (struct)
- `Bol.Advertising.Path.AdGroups` (struct)
- `Bol.Advertising.Path.AdGroups.List` (struct)
- `Bol.Advertising.Path.Ads` (struct)
- `Bol.Advertising.Path.Ads.List` (struct)
- `Bol.Advertising.Path.BillingAdvertiser` (struct)
- `Bol.Advertising.Path.BillingAdvertiser.List` (struct)
- `Bol.Advertising.Path.BudgetSettings` (struct)
- `Bol.Advertising.Path.BulkReport` (struct)
- `Bol.Advertising.Path.BulkReports` (struct)
- `Bol.Advertising.Path.CampaignBudgets` (struct)
- `Bol.Advertising.Path.CampaignBudgets.List` (struct)
- `Bol.Advertising.Path.Campaigns` (struct)
- `Bol.Advertising.Path.Campaigns.List` (struct)
- `Bol.Advertising.Path.Expressions` (struct)
- `Bol.Advertising.Path.Expressions.List` (struct)
- `Bol.Advertising.Path.FreeCredits` (struct)
- `Bol.Advertising.Path.FreeCredits.List` (struct)
- `Bol.Advertising.Path.Insights` (struct)
- `Bol.Advertising.Path.Insights.Categories` (struct)
- `Bol.Advertising.Path.Insights.Pdps` (struct)
- `Bol.Advertising.Path.Insights.SearchTerms` (struct)
- `Bol.Advertising.Path.Keywords` (struct)
- `Bol.Advertising.Path.Keywords.List` (struct)
- `Bol.Advertising.Path.NegativeKeywords` (struct)
- `Bol.Advertising.Path.NegativeKeywords.List` (struct)
- `Bol.Advertising.Path.NegativeTargetCategories` (struct)
- `Bol.Advertising.Path.NegativeTargetCategories.List` (struct)
- `Bol.Advertising.Path.Performance` (struct)
- `Bol.Advertising.Path.Performance.Advertiser` (struct)
- `Bol.Advertising.Path.Performance.Category` (struct)
- `Bol.Advertising.Path.Performance.SearchTerm` (struct)
- `Bol.Advertising.Path.Performance.TargetPage` (struct)
- `Bol.Advertising.Path.TargetCategories` (struct)
- `Bol.Advertising.Path.TargetCategories.List` (struct)
- `Bol.Advertising.Path.TargetProducts` (struct)
- `Bol.Advertising.Path.TargetProducts.List` (struct)
- `BolAdvertisingContracts` (enum)
- `BolAdvertisingContracts.API` (struct)
- `BolAdvertisingContracts.API.AccountBudgets` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.Interface` (protocol)
- `BolAdvertisingContracts.API.AccountBudgets.List` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.List.Interface` (protocol)
- `BolAdvertisingContracts.API.AccountBudgets.List.Reply` (enum)
- `BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Amount` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Amount.Currency` (enum)
- `BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Spend` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.Spend.Currency` (enum)
- `BolAdvertisingContracts.API.AccountBudgets.List.Reply.CallAsFunction.AccountBudgets.State` (enum)
- `BolAdvertisingContracts.API.AccountBudgets.List.RequestValues` (enum)
- `BolAdvertisingContracts.API.AccountBudgets.List.RequestValues.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.List.RequestValues.CallAsFunction.Filter` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.Reply` (enum)
- `BolAdvertisingContracts.API.AccountBudgets.Reply.Create` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.Reply.Create.AccountBudgets` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.Reply.Update` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.Reply.Update.AccountBudgets` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.Request` (enum)
- `BolAdvertisingContracts.API.AccountBudgets.Request.Create` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets.Amount` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.Request.Create.AccountBudgets.Amount.Currency` (enum)
- `BolAdvertisingContracts.API.AccountBudgets.Request.Update` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets.Amount` (struct)
- `BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets.Amount.Currency` (enum)
- `BolAdvertisingContracts.API.AccountBudgets.Request.Update.AccountBudgets.State` (enum)
- `BolAdvertisingContracts.API.AdGroups` (struct)
- `BolAdvertisingContracts.API.AdGroups.Interface` (protocol)
- `BolAdvertisingContracts.API.AdGroups.List` (struct)
- `BolAdvertisingContracts.API.AdGroups.List.Interface` (protocol)
- `BolAdvertisingContracts.API.AdGroups.List.Reply` (enum)
- `BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups` (struct)
- `BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups.State` (enum)
- `BolAdvertisingContracts.API.AdGroups.List.Reply.CallAsFunction.AdGroups.TargetPages` (enum)
- `BolAdvertisingContracts.API.AdGroups.List.RequestValues` (enum)
- `BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction.Filter` (struct)
- `BolAdvertisingContracts.API.AdGroups.List.RequestValues.CallAsFunction.Filter.States` (enum)
- `BolAdvertisingContracts.API.AdGroups.Reply` (enum)
- `BolAdvertisingContracts.API.AdGroups.Reply.Create` (struct)
- `BolAdvertisingContracts.API.AdGroups.Reply.Create.AdGroups` (struct)
- `BolAdvertisingContracts.API.AdGroups.Reply.Update` (struct)
- `BolAdvertisingContracts.API.AdGroups.Reply.Update.AdGroups` (struct)
- `BolAdvertisingContracts.API.AdGroups.Request` (enum)
- `BolAdvertisingContracts.API.AdGroups.Request.Create` (struct)
- `BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups` (struct)
- `BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups.State` (enum)
- `BolAdvertisingContracts.API.AdGroups.Request.Create.AdGroups.TargetPages` (enum)
- `BolAdvertisingContracts.API.AdGroups.Request.Update` (struct)
- `BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups` (struct)
- `BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups.State` (enum)
- `BolAdvertisingContracts.API.AdGroups.Request.Update.AdGroups.TargetPages` (enum)
- `BolAdvertisingContracts.API.Ads` (struct)
- `BolAdvertisingContracts.API.Ads.Interface` (protocol)
- `BolAdvertisingContracts.API.Ads.List` (struct)
- `BolAdvertisingContracts.API.Ads.List.Interface` (protocol)
- `BolAdvertisingContracts.API.Ads.List.Reply` (enum)
- `BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads` (struct)
- `BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints` (struct)
- `BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints.Country` (enum)
- `BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.AdConstraints.Reason` (enum)
- `BolAdvertisingContracts.API.Ads.List.Reply.CallAsFunction.Ads.State` (enum)
- `BolAdvertisingContracts.API.Ads.List.RequestValues` (enum)
- `BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction.Filter` (struct)
- `BolAdvertisingContracts.API.Ads.List.RequestValues.CallAsFunction.Filter.States` (enum)
- `BolAdvertisingContracts.API.Ads.Reply` (enum)
- `BolAdvertisingContracts.API.Ads.Reply.Create` (struct)
- `BolAdvertisingContracts.API.Ads.Reply.Create.Ads` (struct)
- `BolAdvertisingContracts.API.Ads.Reply.Update` (struct)
- `BolAdvertisingContracts.API.Ads.Reply.Update.Ads` (struct)
- `BolAdvertisingContracts.API.Ads.Request` (enum)
- `BolAdvertisingContracts.API.Ads.Request.Create` (struct)
- `BolAdvertisingContracts.API.Ads.Request.Create.Ads` (struct)
- `BolAdvertisingContracts.API.Ads.Request.Create.Ads.State` (enum)
- `BolAdvertisingContracts.API.Ads.Request.Update` (struct)
- `BolAdvertisingContracts.API.Ads.Request.Update.Ads` (struct)
- `BolAdvertisingContracts.API.Ads.Request.Update.Ads.State` (enum)
- `BolAdvertisingContracts.API.BillingAdvertiser` (struct)
- `BolAdvertisingContracts.API.BillingAdvertiser.Interface` (protocol)
- `BolAdvertisingContracts.API.BillingAdvertiser.List` (struct)
- `BolAdvertisingContracts.API.BillingAdvertiser.List.Interface` (protocol)
- `BolAdvertisingContracts.API.BillingAdvertiser.List.Reply` (enum)
- `BolAdvertisingContracts.API.BillingAdvertiser.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.BillingAdvertiser.List.Reply.CallAsFunction.BillingAdvertisers` (struct)
- `BolAdvertisingContracts.API.BudgetSettings` (struct)
- `BolAdvertisingContracts.API.BudgetSettings.Interface` (protocol)
- `BolAdvertisingContracts.API.BudgetSettings.Reply` (enum)
- `BolAdvertisingContracts.API.BudgetSettings.Reply.Get` (struct)
- `BolAdvertisingContracts.API.BudgetSettings.Reply.Get.Mode` (enum)
- `BolAdvertisingContracts.API.BudgetSettings.Reply.Replace` (struct)
- `BolAdvertisingContracts.API.BudgetSettings.Reply.Replace.Mode` (enum)
- `BolAdvertisingContracts.API.BudgetSettings.Request` (enum)
- `BolAdvertisingContracts.API.BudgetSettings.Request.Replace` (struct)
- `BolAdvertisingContracts.API.BudgetSettings.Request.Replace.Mode` (enum)
- `BolAdvertisingContracts.API.BulkReports` (struct)
- `BolAdvertisingContracts.API.BulkReports.Interface` (protocol)
- `BolAdvertisingContracts.API.BulkReports.Request` (enum)
- `BolAdvertisingContracts.API.BulkReports.Request.CreateQuery` (struct)
- `BolAdvertisingContracts.API.BulkReports.Request.CreateQuery.ReportType` (enum)
- `BolAdvertisingContracts.API.CampaignBudgets` (struct)
- `BolAdvertisingContracts.API.CampaignBudgets.Interface` (protocol)
- `BolAdvertisingContracts.API.CampaignBudgets.List` (struct)
- `BolAdvertisingContracts.API.CampaignBudgets.List.Interface` (protocol)
- `BolAdvertisingContracts.API.CampaignBudgets.List.Reply` (enum)
- `BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets` (struct)
- `BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailyBudget` (struct)
- `BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailyBudget.Currency` (enum)
- `BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailySpend` (struct)
- `BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.DailySpend.Currency` (enum)
- `BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalBudget` (struct)
- `BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalBudget.Currency` (enum)
- `BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalSpend` (struct)
- `BolAdvertisingContracts.API.CampaignBudgets.List.Reply.CallAsFunction.CampaignBudgets.TotalSpend.Currency` (enum)
- `BolAdvertisingContracts.API.CampaignBudgets.List.RequestValues` (enum)
- `BolAdvertisingContracts.API.CampaignBudgets.List.RequestValues.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.CampaignBudgets.List.RequestValues.CallAsFunction.Filter` (struct)
- `BolAdvertisingContracts.API.Campaigns` (struct)
- `BolAdvertisingContracts.API.Campaigns.Interface` (protocol)
- `BolAdvertisingContracts.API.Campaigns.List` (struct)
- `BolAdvertisingContracts.API.Campaigns.List.Interface` (protocol)
- `BolAdvertisingContracts.API.Campaigns.List.Reply` (enum)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns` (struct)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.CampaignConstraints` (struct)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.CampaignConstraints.Reason` (enum)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.CampaignType` (enum)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.Constraints` (enum)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.DailyBudget` (struct)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.DailyBudget.Currency` (enum)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.State` (enum)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TargetChannels` (enum)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TargetCountries` (enum)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TotalBudget` (struct)
- `BolAdvertisingContracts.API.Campaigns.List.Reply.CallAsFunction.Campaigns.TotalBudget.Currency` (enum)
- `BolAdvertisingContracts.API.Campaigns.List.RequestValues` (enum)
- `BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction.Filter` (struct)
- `BolAdvertisingContracts.API.Campaigns.List.RequestValues.CallAsFunction.Filter.States` (enum)
- `BolAdvertisingContracts.API.Campaigns.Reply` (enum)
- `BolAdvertisingContracts.API.Campaigns.Reply.Create` (struct)
- `BolAdvertisingContracts.API.Campaigns.Reply.Create.Campaigns` (struct)
- `BolAdvertisingContracts.API.Campaigns.Reply.Update` (struct)
- `BolAdvertisingContracts.API.Campaigns.Reply.Update.Campaigns` (struct)
- `BolAdvertisingContracts.API.Campaigns.Request` (enum)
- `BolAdvertisingContracts.API.Campaigns.Request.Create` (struct)
- `BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns` (struct)
- `BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.CampaignType` (enum)
- `BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.DailyBudget` (struct)
- `BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.DailyBudget.Currency` (enum)
- `BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.State` (enum)
- `BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TargetChannels` (enum)
- `BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TargetCountries` (enum)
- `BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TotalBudget` (struct)
- `BolAdvertisingContracts.API.Campaigns.Request.Create.Campaigns.TotalBudget.Currency` (enum)
- `BolAdvertisingContracts.API.Campaigns.Request.Update` (struct)
- `BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns` (struct)
- `BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.DailyBudget` (struct)
- `BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.DailyBudget.Currency` (enum)
- `BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.State` (enum)
- `BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TargetChannels` (enum)
- `BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TargetCountries` (enum)
- `BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TotalBudget` (struct)
- `BolAdvertisingContracts.API.Campaigns.Request.Update.Campaigns.TotalBudget.Currency` (enum)
- `BolAdvertisingContracts.API.Expressions` (struct)
- `BolAdvertisingContracts.API.Expressions.Interface` (protocol)
- `BolAdvertisingContracts.API.Expressions.List` (struct)
- `BolAdvertisingContracts.API.Expressions.List.Interface` (protocol)
- `BolAdvertisingContracts.API.Expressions.List.Reply` (enum)
- `BolAdvertisingContracts.API.Expressions.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.Expressions.List.Reply.CallAsFunction.Expressions` (struct)
- `BolAdvertisingContracts.API.Expressions.List.Reply.CallAsFunction.Expressions.TypeValue` (enum)
- `BolAdvertisingContracts.API.Expressions.List.RequestValues` (enum)
- `BolAdvertisingContracts.API.Expressions.List.RequestValues.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.Expressions.List.RequestValues.CallAsFunction.Filter` (struct)
- `BolAdvertisingContracts.API.Expressions.Reply` (enum)
- `BolAdvertisingContracts.API.Expressions.Reply.Create` (struct)
- `BolAdvertisingContracts.API.Expressions.Reply.Create.Expressions` (struct)
- `BolAdvertisingContracts.API.Expressions.Reply.Delete` (struct)
- `BolAdvertisingContracts.API.Expressions.Reply.Delete.Expressions` (struct)
- `BolAdvertisingContracts.API.Expressions.Request` (enum)
- `BolAdvertisingContracts.API.Expressions.Request.Create` (struct)
- `BolAdvertisingContracts.API.Expressions.Request.Create.Expressions` (struct)
- `BolAdvertisingContracts.API.Expressions.Request.Create.Expressions.TypeValue` (enum)
- `BolAdvertisingContracts.API.Expressions.Request.Delete` (struct)
- `BolAdvertisingContracts.API.FreeCredits` (struct)
- `BolAdvertisingContracts.API.FreeCredits.Interface` (protocol)
- `BolAdvertisingContracts.API.FreeCredits.List` (struct)
- `BolAdvertisingContracts.API.FreeCredits.List.Interface` (protocol)
- `BolAdvertisingContracts.API.FreeCredits.List.Reply` (enum)
- `BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits` (struct)
- `BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Amount` (struct)
- `BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Amount.Currency` (enum)
- `BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Spend` (struct)
- `BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.Spend.Currency` (enum)
- `BolAdvertisingContracts.API.FreeCredits.List.Reply.CallAsFunction.FreeCredits.State` (enum)
- `BolAdvertisingContracts.API.FreeCredits.List.RequestValues` (enum)
- `BolAdvertisingContracts.API.FreeCredits.List.RequestValues.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.Insights` (struct)
- `BolAdvertisingContracts.API.Insights.Categories` (struct)
- `BolAdvertisingContracts.API.Insights.Categories.Interface` (protocol)
- `BolAdvertisingContracts.API.Insights.Categories.Reply` (enum)
- `BolAdvertisingContracts.API.Insights.Categories.Reply.Get` (struct)
- `BolAdvertisingContracts.API.Insights.Categories.Reply.Get.CategoryInsights` (struct)
- `BolAdvertisingContracts.API.Insights.Categories.Request` (enum)
- `BolAdvertisingContracts.API.Insights.Categories.Request.Get` (struct)
- `BolAdvertisingContracts.API.Insights.Interface` (protocol)
- `BolAdvertisingContracts.API.Insights.Pdps` (struct)
- `BolAdvertisingContracts.API.Insights.Pdps.Interface` (protocol)
- `BolAdvertisingContracts.API.Insights.Pdps.Reply` (enum)
- `BolAdvertisingContracts.API.Insights.Pdps.Reply.Get` (struct)
- `BolAdvertisingContracts.API.Insights.Pdps.Reply.Get.PdpInsights` (struct)
- `BolAdvertisingContracts.API.Insights.Pdps.Request` (enum)
- `BolAdvertisingContracts.API.Insights.Pdps.Request.Get` (struct)
- `BolAdvertisingContracts.API.Insights.SearchTerms` (struct)
- `BolAdvertisingContracts.API.Insights.SearchTerms.Interface` (protocol)
- `BolAdvertisingContracts.API.Insights.SearchTerms.Reply` (enum)
- `BolAdvertisingContracts.API.Insights.SearchTerms.Reply.Get` (struct)
- `BolAdvertisingContracts.API.Insights.SearchTerms.Reply.Get.SearchTermInsights` (struct)
- `BolAdvertisingContracts.API.Insights.SearchTerms.Request` (enum)
- `BolAdvertisingContracts.API.Insights.SearchTerms.Request.Get` (struct)
- `BolAdvertisingContracts.API.Interface` (protocol)
- `BolAdvertisingContracts.API.Keywords` (struct)
- `BolAdvertisingContracts.API.Keywords.Interface` (protocol)
- `BolAdvertisingContracts.API.Keywords.List` (struct)
- `BolAdvertisingContracts.API.Keywords.List.Interface` (protocol)
- `BolAdvertisingContracts.API.Keywords.List.Reply` (enum)
- `BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords` (struct)
- `BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords.MatchType` (enum)
- `BolAdvertisingContracts.API.Keywords.List.Reply.CallAsFunction.Keywords.State` (enum)
- `BolAdvertisingContracts.API.Keywords.List.RequestValues` (enum)
- `BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter` (struct)
- `BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter.State` (enum)
- `BolAdvertisingContracts.API.Keywords.List.RequestValues.CallAsFunction.Filter.States` (enum)
- `BolAdvertisingContracts.API.Keywords.Reply` (enum)
- `BolAdvertisingContracts.API.Keywords.Reply.Create` (struct)
- `BolAdvertisingContracts.API.Keywords.Reply.Create.Keywords` (struct)
- `BolAdvertisingContracts.API.Keywords.Reply.Update` (struct)
- `BolAdvertisingContracts.API.Keywords.Reply.Update.Keywords` (struct)
- `BolAdvertisingContracts.API.Keywords.Request` (enum)
- `BolAdvertisingContracts.API.Keywords.Request.Create` (struct)
- `BolAdvertisingContracts.API.Keywords.Request.Update` (struct)
- `BolAdvertisingContracts.API.Keywords.Request.Update.Keywords` (struct)
- `BolAdvertisingContracts.API.Keywords.Request.Update.Keywords.State` (enum)
- `BolAdvertisingContracts.API.NegativeKeywords` (struct)
- `BolAdvertisingContracts.API.NegativeKeywords.Interface` (protocol)
- `BolAdvertisingContracts.API.NegativeKeywords.List` (struct)
- `BolAdvertisingContracts.API.NegativeKeywords.List.Interface` (protocol)
- `BolAdvertisingContracts.API.NegativeKeywords.List.Reply` (enum)
- `BolAdvertisingContracts.API.NegativeKeywords.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.NegativeKeywords.List.Reply.CallAsFunction.NegativeKeywords` (struct)
- `BolAdvertisingContracts.API.NegativeKeywords.List.Reply.CallAsFunction.NegativeKeywords.MatchType` (enum)
- `BolAdvertisingContracts.API.NegativeKeywords.List.RequestValues` (enum)
- `BolAdvertisingContracts.API.NegativeKeywords.List.RequestValues.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.NegativeKeywords.List.RequestValues.CallAsFunction.Filter` (struct)
- `BolAdvertisingContracts.API.NegativeKeywords.Reply` (enum)
- `BolAdvertisingContracts.API.NegativeKeywords.Reply.Create` (struct)
- `BolAdvertisingContracts.API.NegativeKeywords.Reply.Create.NegativeKeywords` (struct)
- `BolAdvertisingContracts.API.NegativeKeywords.Reply.Delete` (struct)
- `BolAdvertisingContracts.API.NegativeKeywords.Reply.Delete.NegativeKeywords` (struct)
- `BolAdvertisingContracts.API.NegativeKeywords.Request` (enum)
- `BolAdvertisingContracts.API.NegativeKeywords.Request.Create` (struct)
- `BolAdvertisingContracts.API.NegativeKeywords.Request.Delete` (struct)
- `BolAdvertisingContracts.API.NegativeTargetCategories` (struct)
- `BolAdvertisingContracts.API.NegativeTargetCategories.Interface` (protocol)
- `BolAdvertisingContracts.API.NegativeTargetCategories.List` (struct)
- `BolAdvertisingContracts.API.NegativeTargetCategories.List.Interface` (protocol)
- `BolAdvertisingContracts.API.NegativeTargetCategories.List.Reply` (enum)
- `BolAdvertisingContracts.API.NegativeTargetCategories.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.NegativeTargetCategories.List.Reply.CallAsFunction.NegativeTargetCategories` (struct)
- `BolAdvertisingContracts.API.NegativeTargetCategories.List.RequestValues` (enum)
- `BolAdvertisingContracts.API.NegativeTargetCategories.List.RequestValues.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.NegativeTargetCategories.List.RequestValues.CallAsFunction.Filter` (struct)
- `BolAdvertisingContracts.API.NegativeTargetCategories.Reply` (enum)
- `BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Create` (struct)
- `BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Create.NegativeTargetCategories` (struct)
- `BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Delete` (struct)
- `BolAdvertisingContracts.API.NegativeTargetCategories.Reply.Delete.NegativeTargetCategories` (struct)
- `BolAdvertisingContracts.API.NegativeTargetCategories.Request` (enum)
- `BolAdvertisingContracts.API.NegativeTargetCategories.Request.Create` (struct)
- `BolAdvertisingContracts.API.NegativeTargetCategories.Request.Delete` (struct)
- `BolAdvertisingContracts.API.Performance` (struct)
- `BolAdvertisingContracts.API.Performance.Advertiser` (struct)
- `BolAdvertisingContracts.API.Performance.Advertiser.Interface` (protocol)
- `BolAdvertisingContracts.API.Performance.Advertiser.Request` (enum)
- `BolAdvertisingContracts.API.Performance.Advertiser.Request.GetQuery` (struct)
- `BolAdvertisingContracts.API.Performance.Category` (struct)
- `BolAdvertisingContracts.API.Performance.Category.Interface` (protocol)
- `BolAdvertisingContracts.API.Performance.Category.Reply` (enum)
- `BolAdvertisingContracts.API.Performance.Category.Reply.Get` (struct)
- `BolAdvertisingContracts.API.Performance.Category.Reply.Get.Total` (struct)
- `BolAdvertisingContracts.API.Performance.Category.Request` (enum)
- `BolAdvertisingContracts.API.Performance.Category.Request.GetQuery` (struct)
- `BolAdvertisingContracts.API.Performance.Interface` (protocol)
- `BolAdvertisingContracts.API.Performance.Reply` (enum)
- `BolAdvertisingContracts.API.Performance.Reply.Get` (struct)
- `BolAdvertisingContracts.API.Performance.Reply.Get.Total` (struct)
- `BolAdvertisingContracts.API.Performance.Request` (enum)
- `BolAdvertisingContracts.API.Performance.Request.GetQuery` (struct)
- `BolAdvertisingContracts.API.Performance.Request.GetQuery.EntityType` (enum)
- `BolAdvertisingContracts.API.Performance.SearchTerm` (struct)
- `BolAdvertisingContracts.API.Performance.SearchTerm.Interface` (protocol)
- `BolAdvertisingContracts.API.Performance.SearchTerm.Reply` (enum)
- `BolAdvertisingContracts.API.Performance.SearchTerm.Reply.Get` (struct)
- `BolAdvertisingContracts.API.Performance.SearchTerm.Reply.Get.Total` (struct)
- `BolAdvertisingContracts.API.Performance.SearchTerm.Request` (enum)
- `BolAdvertisingContracts.API.Performance.SearchTerm.Request.GetQuery` (struct)
- `BolAdvertisingContracts.API.Performance.TargetPage` (struct)
- `BolAdvertisingContracts.API.Performance.TargetPage.Interface` (protocol)
- `BolAdvertisingContracts.API.Performance.TargetPage.Reply` (enum)
- `BolAdvertisingContracts.API.Performance.TargetPage.Reply.Get` (struct)
- `BolAdvertisingContracts.API.Performance.TargetPage.Reply.Get.Total` (struct)
- `BolAdvertisingContracts.API.Performance.TargetPage.Request` (enum)
- `BolAdvertisingContracts.API.Performance.TargetPage.Request.GetQuery` (struct)
- `BolAdvertisingContracts.API.TargetCategories` (struct)
- `BolAdvertisingContracts.API.TargetCategories.Interface` (protocol)
- `BolAdvertisingContracts.API.TargetCategories.List` (struct)
- `BolAdvertisingContracts.API.TargetCategories.List.Interface` (protocol)
- `BolAdvertisingContracts.API.TargetCategories.List.Reply` (enum)
- `BolAdvertisingContracts.API.TargetCategories.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.TargetCategories.List.Reply.CallAsFunction.TargetCategories` (struct)
- `BolAdvertisingContracts.API.TargetCategories.List.Reply.CallAsFunction.TargetCategories.State` (enum)
- `BolAdvertisingContracts.API.TargetCategories.List.RequestValues` (enum)
- `BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction.Filter` (struct)
- `BolAdvertisingContracts.API.TargetCategories.List.RequestValues.CallAsFunction.Filter.States` (enum)
- `BolAdvertisingContracts.API.TargetCategories.Reply` (enum)
- `BolAdvertisingContracts.API.TargetCategories.Reply.Create` (struct)
- `BolAdvertisingContracts.API.TargetCategories.Reply.Create.TargetCategories` (struct)
- `BolAdvertisingContracts.API.TargetCategories.Reply.Update` (struct)
- `BolAdvertisingContracts.API.TargetCategories.Reply.Update.TargetCategories` (struct)
- `BolAdvertisingContracts.API.TargetCategories.Request` (enum)
- `BolAdvertisingContracts.API.TargetCategories.Request.Create` (struct)
- `BolAdvertisingContracts.API.TargetCategories.Request.Update` (struct)
- `BolAdvertisingContracts.API.TargetCategories.Request.Update.TargetCategories` (struct)
- `BolAdvertisingContracts.API.TargetCategories.Request.Update.TargetCategories.State` (enum)
- `BolAdvertisingContracts.API.TargetProducts` (struct)
- `BolAdvertisingContracts.API.TargetProducts.Interface` (protocol)
- `BolAdvertisingContracts.API.TargetProducts.List` (struct)
- `BolAdvertisingContracts.API.TargetProducts.List.Interface` (protocol)
- `BolAdvertisingContracts.API.TargetProducts.List.Reply` (enum)
- `BolAdvertisingContracts.API.TargetProducts.List.Reply.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.TargetProducts.List.Reply.CallAsFunction.TargetProducts` (struct)
- `BolAdvertisingContracts.API.TargetProducts.List.Reply.CallAsFunction.TargetProducts.State` (enum)
- `BolAdvertisingContracts.API.TargetProducts.List.RequestValues` (enum)
- `BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction` (struct)
- `BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction.Filter` (struct)
- `BolAdvertisingContracts.API.TargetProducts.List.RequestValues.CallAsFunction.Filter.States` (enum)
- `BolAdvertisingContracts.API.TargetProducts.Reply` (enum)
- `BolAdvertisingContracts.API.TargetProducts.Reply.Create` (struct)
- `BolAdvertisingContracts.API.TargetProducts.Reply.Create.TargetProducts` (struct)
- `BolAdvertisingContracts.API.TargetProducts.Reply.Update` (struct)
- `BolAdvertisingContracts.API.TargetProducts.Reply.Update.TargetProducts` (struct)
- `BolAdvertisingContracts.API.TargetProducts.Request` (enum)
- `BolAdvertisingContracts.API.TargetProducts.Request.Create` (struct)
- `BolAdvertisingContracts.API.TargetProducts.Request.Create.TargetProducts` (struct)
- `BolAdvertisingContracts.API.TargetProducts.Request.Create.TargetProducts.State` (enum)
- `BolAdvertisingContracts.API.TargetProducts.Request.Update` (struct)
- `BolAdvertisingContracts.API.TargetProducts.Request.Update.TargetProducts` (struct)
- `BolAdvertisingContracts.API.TargetProducts.Request.Update.TargetProducts.State` (enum)

### Bol_Advertising_Test_Support

- `BolAdvertisingContracts.API.Laws` (enum)

### Bol_Advertising_Types

- `Bol.Advertising` (enum)
- `Bol.Advertising.AccountBudgetResponse` (struct)
- `Bol.Advertising.AccountBudgetResponse.Amount` (struct)
- `Bol.Advertising.AccountBudgetResponse.Amount.Currency` (enum)
- `Bol.Advertising.AccountBudgetResponse.Spend` (struct)
- `Bol.Advertising.AccountBudgetResponse.Spend.Currency` (enum)
- `Bol.Advertising.AccountBudgetResponse.State` (enum)
- `Bol.Advertising.AccountBudgetSuccess` (struct)
- `Bol.Advertising.AdGroupResponse` (struct)
- `Bol.Advertising.AdGroupResponse.State` (enum)
- `Bol.Advertising.AdGroupResponse.TargetPages` (enum)
- `Bol.Advertising.AdGroupSuccess` (struct)
- `Bol.Advertising.AdResponse` (struct)
- `Bol.Advertising.AdResponse.AdConstraints` (struct)
- `Bol.Advertising.AdResponse.AdConstraints.Country` (enum)
- `Bol.Advertising.AdResponse.AdConstraints.Reason` (enum)
- `Bol.Advertising.AdResponse.State` (enum)
- `Bol.Advertising.AdSuccess` (struct)
- `Bol.Advertising.Bid` (struct)
- `Bol.Advertising.Bid.Currency` (enum)
- `Bol.Advertising.BulkReportResult` (struct)
- `Bol.Advertising.CampaignResponse` (struct)
- `Bol.Advertising.CampaignResponse.CampaignConstraints` (struct)
- `Bol.Advertising.CampaignResponse.CampaignConstraints.Reason` (enum)
- `Bol.Advertising.CampaignResponse.CampaignType` (enum)
- `Bol.Advertising.CampaignResponse.Constraints` (enum)
- `Bol.Advertising.CampaignResponse.DailyBudget` (struct)
- `Bol.Advertising.CampaignResponse.DailyBudget.Currency` (enum)
- `Bol.Advertising.CampaignResponse.State` (enum)
- `Bol.Advertising.CampaignResponse.TargetChannels` (enum)
- `Bol.Advertising.CampaignResponse.TargetCountries` (enum)
- `Bol.Advertising.CampaignResponse.TotalBudget` (struct)
- `Bol.Advertising.CampaignResponse.TotalBudget.Currency` (enum)
- `Bol.Advertising.CampaignSuccess` (struct)
- `Bol.Advertising.CreateKeywordSchema` (struct)
- `Bol.Advertising.CreateKeywordSchema.MatchType` (enum)
- `Bol.Advertising.CreateKeywordSchema.State` (enum)
- `Bol.Advertising.CreateNegativeKeywordSchema` (struct)
- `Bol.Advertising.CreateNegativeKeywordSchema.MatchType` (enum)
- `Bol.Advertising.CreateNegativeTargetCategorySchema` (struct)
- `Bol.Advertising.CreateTargetCategorySchema` (struct)
- `Bol.Advertising.CreateTargetCategorySchema.State` (enum)
- `Bol.Advertising.Error` (struct)
- `Bol.Advertising.ExpressionResponse` (struct)
- `Bol.Advertising.ExpressionResponse.TypeValue` (enum)
- `Bol.Advertising.ExpressionSuccess` (struct)
- `Bol.Advertising.Failure` (enum)
- `Bol.Advertising.Failure.Explanation` (struct)
- `Bol.Advertising.Failure.Refusal` (struct)
- `Bol.Advertising.Failure.Refusal.Body` (typealias)
- `Bol.Advertising.Failure.Refusal.Buffer` (typealias)
- `Bol.Advertising.Failure.Refusal.Failure` (typealias)
- `Bol.Advertising.Failure.Refusal.Input` (typealias)
- `Bol.Advertising.Failure.Refusal.Output` (typealias)
- `Bol.Advertising.Failure.Violation` (struct)
- `Bol.Advertising.KeywordResponse` (struct)
- `Bol.Advertising.KeywordResponse.MatchType` (enum)
- `Bol.Advertising.KeywordResponse.State` (enum)
- `Bol.Advertising.KeywordSuccess` (struct)
- `Bol.Advertising.Link` (struct)
- `Bol.Advertising.NegativeKeywordResponse` (struct)
- `Bol.Advertising.NegativeKeywordResponse.MatchType` (enum)
- `Bol.Advertising.NegativeKeywordSuccess` (struct)
- `Bol.Advertising.NegativeTargetCategoryResponse` (struct)
- `Bol.Advertising.NegativeTargetCategorySuccess` (struct)
- `Bol.Advertising.PerformanceMetrics` (struct)
- `Bol.Advertising.PerformanceMetricsWithCategory` (struct)
- `Bol.Advertising.PerformanceMetricsWithIds` (struct)
- `Bol.Advertising.PerformanceMetricsWithIds.EntityType` (enum)
- `Bol.Advertising.PerformanceMetricsWithSearchTerm` (struct)
- `Bol.Advertising.PerformanceMetricsWithSearchTerm.KeywordMatchType` (enum)
- `Bol.Advertising.PerformanceMetricsWithTargetPage` (struct)
- `Bol.Advertising.PerformanceMetricsWithTargetPage.TargetPage` (enum)
- `Bol.Advertising.ProcessStatus` (struct)
- `Bol.Advertising.ProcessStatus.Status` (enum)
- `Bol.Advertising.TargetCategoryResponse` (struct)
- `Bol.Advertising.TargetCategoryResponse.State` (enum)
- `Bol.Advertising.TargetCategorySuccess` (struct)
- `Bol.Advertising.TargetProductResponse` (struct)
- `Bol.Advertising.TargetProductResponse.State` (enum)
- `Bol.Advertising.TargetProductSuccess` (struct)
- `Bol.Advertising.Violation` (struct)

## Operations

### `BolAdvertisingContracts.API.AccountBudgets`

- `create(_:)`: `POST /advertiser/sponsored-products/budget-management/account-budgets`
- `update(_:)`: `PUT /advertiser/sponsored-products/budget-management/account-budgets`

### `BolAdvertisingContracts.API.AccountBudgets.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/budget-management/account-budgets/list`

### `BolAdvertisingContracts.API.AdGroups`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/ad-groups`
- `update(_:)`: `PUT /advertiser/sponsored-products/campaign-management/ad-groups`

### `BolAdvertisingContracts.API.AdGroups.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/ad-groups/list`

### `BolAdvertisingContracts.API.Ads`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/ads`
- `update(_:)`: `PUT /advertiser/sponsored-products/campaign-management/ads`

### `BolAdvertisingContracts.API.Ads.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/ads/list`

### `BolAdvertisingContracts.API.BillingAdvertiser.List`

- `callAsFunction()`: `POST /advertiser/sponsored-products/budget-management/billing-advertiser/list`

### `BolAdvertisingContracts.API.BudgetSettings`

- `get()`: `GET /advertiser/sponsored-products/budget-management/budget-settings`
- `replace(_:)`: `PUT /advertiser/sponsored-products/budget-management/budget-settings`

### `BolAdvertisingContracts.API.BulkReports`

- `create(_:)`: `POST /advertiser/reporting/bulk-reports`
- `get(reportId:)`: `GET /advertiser/reporting/bulk-reports/{reportId}`

### `BolAdvertisingContracts.API.CampaignBudgets.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/budget-management/campaign-budgets/list`

### `BolAdvertisingContracts.API.Campaigns`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/campaigns`
- `update(_:)`: `PUT /advertiser/sponsored-products/campaign-management/campaigns`

### `BolAdvertisingContracts.API.Campaigns.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/campaigns/list`

### `BolAdvertisingContracts.API.Expressions`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/expressions`
- `delete(_:)`: `DELETE /advertiser/sponsored-products/campaign-management/expressions`

### `BolAdvertisingContracts.API.Expressions.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/expressions/list`

### `BolAdvertisingContracts.API.FreeCredits.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/budget-management/free-credits/list`

### `BolAdvertisingContracts.API.Insights.Categories`

- `get(_:)`: `POST /advertiser/sponsored-products/insights/categories`

### `BolAdvertisingContracts.API.Insights.Pdps`

- `get(_:)`: `POST /advertiser/sponsored-products/insights/pdps`

### `BolAdvertisingContracts.API.Insights.SearchTerms`

- `get(_:)`: `POST /advertiser/sponsored-products/insights/search-terms`

### `BolAdvertisingContracts.API.Keywords`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/keywords`
- `update(_:)`: `PUT /advertiser/sponsored-products/campaign-management/keywords`

### `BolAdvertisingContracts.API.Keywords.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/keywords/list`

### `BolAdvertisingContracts.API.NegativeKeywords`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/negative-keywords`
- `delete(_:)`: `DELETE /advertiser/sponsored-products/campaign-management/negative-keywords`

### `BolAdvertisingContracts.API.NegativeKeywords.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/negative-keywords/list`

### `BolAdvertisingContracts.API.NegativeTargetCategories`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/negative-target-categories`
- `delete(_:)`: `DELETE /advertiser/sponsored-products/campaign-management/negative-target-categories`

### `BolAdvertisingContracts.API.NegativeTargetCategories.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/negative-target-categories/list`

### `BolAdvertisingContracts.API.Performance`

- `get(_:)`: `GET /advertiser/sponsored-products/reporting/performance`

### `BolAdvertisingContracts.API.Performance.Advertiser`

- `get(_:)`: `GET /advertiser/sponsored-products/reporting/performance/advertiser`

### `BolAdvertisingContracts.API.Performance.Category`

- `get(_:)`: `GET /advertiser/sponsored-products/reporting/performance/category`

### `BolAdvertisingContracts.API.Performance.SearchTerm`

- `get(_:)`: `GET /advertiser/sponsored-products/reporting/performance/search-term`

### `BolAdvertisingContracts.API.Performance.TargetPage`

- `get(_:)`: `GET /advertiser/sponsored-products/reporting/performance/target-page`

### `BolAdvertisingContracts.API.TargetCategories`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/target-categories`
- `update(_:)`: `PUT /advertiser/sponsored-products/campaign-management/target-categories`

### `BolAdvertisingContracts.API.TargetCategories.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/target-categories/list`

### `BolAdvertisingContracts.API.TargetProducts`

- `create(_:)`: `POST /advertiser/sponsored-products/campaign-management/target-products`
- `update(_:)`: `PUT /advertiser/sponsored-products/campaign-management/target-products`

### `BolAdvertisingContracts.API.TargetProducts.List`

- `callAsFunction(_:)`: `POST /advertiser/sponsored-products/campaign-management/target-products/list`

## Laws

- `Bol.Advertising.API.Laws.reads(_:)`

## Left out

- Amounts of money (bids, budgets, spend, costs, sales) are `Double`: the descriptions state them as JSON numbers. The only currency they name is the euro.
- The process status that a bulk report is followed with (`/shared/process-status`) belongs to bol's Retailer API, so this package has no call for it.
- The downloads of bulk reports are not fetched: a call gives the download address.
- bol's demo environment documents no advertising endpoint, and the advertising pages describe no signed notifications, so the package has neither.
- The rate limits are not enforced, and the `X-RateLimit-*` headers are not read: bol's descriptions do not state them.
- The token is asked for as OAuth 2.0 says (RFC 6749, section 4.4): `grant_type=client_credentials` in the body of the request. No call was made to bol, so this is not tried against it.
- A token that bol refuses to give is not told apart from a missing one: the call goes out without a token, and bol's answer is the failure.
- Some calls answer with status 207, a list of what succeeded and what failed: read both, as a call that does not throw may have changed only part of what was asked.

## Notice

### Calls that can spend your money

These change what an advertiser's account at bol pays or may pay. A campaign, ad group, ad or target that is enabled can start to spend at once.

- Starting or changing campaigns and their daily and total budgets: `campaigns.create`, `campaigns.update`.
- Bids, and what is bid on: `adGroups.create`, `adGroups.update`, `ads.create`, `ads.update`, `keywords.create`, `keywords.update`, `targetCategories.create`, `targetCategories.update`, `targetProducts.create`, `targetProducts.update`, `expressions.create`.
- Account budgets and how budgets are applied: `accountBudgets.create`, `accountBudgets.update`, `budgetSettings.replace`.
- Removing an exclusion lets ads show where they did not: `negativeKeywords.delete`, `negativeTargetCategories.delete`, `expressions.delete`.

Adding an exclusion (`negativeKeywords.create`, `negativeTargetCategories.create`), every `list` call, `budgetSettings.get`, `performance`, `insights` and the bulk reports only read or narrow.

### Where it comes from

The package is made from the API descriptions that bol publishes at https://api.bol.com, which `Tests/Fixtures` holds unchanged: campaign management (27 operations), budget management (8), reporting (5), insights (3) and bulk reporting (2), all of version 11; `Tests/Fixtures/NOTICE.md` gives their addresses and checksums. Those files are bol's and stand under bol's terms; they state no open licence. They are published here by a decision of the maintainer and not by a permission of bol. Our licences cover only what we add. This package is independent of bol.

The generated code differs from the descriptions where `Tests/Fixtures/profile.json` says so: an EAN is a GTIN, and a number that is no valid GTIN stays readable as the text bol sent; the ids in the three delete calls are plain texts, as bol's examples show; the insights calls read `insights`, and the bulk reports `bulkReports` and `bulkReport(id)`, without the word `advertiser`; the bulk report calls ask for bol's version 11 media type. `swift run --traits Generator "Bol Advertising Generator" generate --description Tests/Fixtures/bulk-reporting.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.
