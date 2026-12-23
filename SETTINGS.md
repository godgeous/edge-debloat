# What every setting does

Plain-language notes on each value in the registry files. The **Note** column matters:

- **Retired**: Microsoft marks it obsolete or deprecated, so it may do nothing.
- **Not listed**: not in [Microsoft's policy list](https://learn.microsoft.com/en-us/deployedge/microsoft-edge-policies) when checked in December 2026, so it probably does nothing.
- **Work PCs only**: Microsoft says it applies only to domain-joined or managed computers, so it has no effect on a typical home PC.

These descriptions have not been tested setting by setting on a PC. To see what Edge accepted, open `edge://policy`.

## Edge_Debloat.reg

### Application Guard Settings

| Setting | What it does | Note |
|---|---|---|
| `ApplicationGuardFavoritesSyncEnabled` | Stops favourites syncing into Application Guard, an isolated browsing mode used by businesses |  |
| `ApplicationGuardPassiveModeEnabled` | Keeps Application Guard's company site list in effect (passive mode off) |  |
| `ApplicationGuardTrafficIdentificationEnabled` | Stops Edge labelling Application Guard traffic |  |
| `ApplicationGuardUploadBlockingEnabled` | Set to off, so it does NOT block file uploads inside Application Guard |  |

### Safe Browsing Reporting

| Setting | What it does | Note |
|---|---|---|
| `SafeBrowsingExtendedReportingEnabled` | No extra browsing reports for safety checking | Not listed |
| `SafeBrowsingSurveysEnabled` | No safety surveys | Not listed |

### Extensions Management

| Setting | What it does | Note |
|---|---|---|
| `ControlDefaultStateOfAllowExtensionFromOtherStoresSettingEnabled` | Does not switch on "Allow extensions from other stores" for you |  |
| `BlockExternalExtensions` | Set to off, so extensions added by other programs are NOT blocked |  |
| `ExtensionsPerformanceDetectorEnabled` | No warnings about extensions slowing the browser |  |

### Workspaces & Productivity Features

| Setting | What it does | Note |
|---|---|---|
| `EdgeWorkspacesEnabled` | Turns off Workspaces (shared groups of tabs) |  |
| `GamerModeEnabled` | Turns off gamer mode | Retired |
| `GenAILocalFoundationalModelSettings` | Stops Edge downloading its on-device AI model |  |

### Sign-In & Account Management

| Setting | What it does | Note |
|---|---|---|
| `ImplicitSignInEnabled` | No automatic sign-in to Edge |  |
| `LinkedAccountEnabled` | No linked personal and work accounts | Retired |
| `ProactiveAuthWorkflowEnabled` | No automatic background sign-in to Microsoft services |  |
| `SeamlessWebToBrowserSignInEnabled` | Signing in on a website does not silently sign in Edge |  |
| `WebToBrowserSignInEnabled` | Signing in on a website does not sign in Edge |  |
| `AADWebSiteSSOUsingThisProfileEnabled` | No automatic sign-in to work or school websites |  |
| `BrowserSignin` | You cannot sign in to Edge itself |  |
| `BrowserGuestModeEnabled` | Removes guest mode |  |
| `ProactiveAuthEnabled` | Older switch for automatic sign-in: off | Retired |
| `AmbientAuthenticationInPrivateModesEnabled` | No automatic sign-in inside InPrivate or guest windows |  |

### Immersive Reader & Accessibility

| Setting | What it does | Note |
|---|---|---|
| `ImmersiveReaderGrammarToolsEnabled` | No grammar tools in Immersive Reader | Retired |
| `ImmersiveReaderPictureDictionaryEnabled` | No picture dictionary in Immersive Reader | Retired |
| `AccessibilityImageLabelsEnabled` | No image descriptions from Microsoft for screen readers. Leave on if you use a screen reader |  |
| `LiveCaptionsAllowed` | No live captions. Leave on if you rely on captions |  |
| `LiveTranslationAllowed` | No live translation | Not listed |
| `ReadAloudEnabled` | No Read Aloud. Leave on if you use it |  |

### Edge Management & Enterprise

| Setting | What it does | Note |
|---|---|---|
| `EdgeManagementEnabled` | No business cloud management of Edge |  |
| `EdgeManagementExtensionsFeedbackEnabled` | No extension data sent to business management |  |
| `MAMEnabled` | No business mobile app management |  |
| `NonRemovableProfileEnabled` | No automatically signed-in work profile that you cannot remove | Work PCs only |

### Performance & Optimization

| Setting | What it does | Note |
|---|---|---|
| `PerformanceDetectorEnabled` | No performance warnings | Retired |
| `StartupBoostEnabled` | Edge does not preload when Windows starts |  |
| `BackgroundModeEnabled` | Edge stops running after you close it |  |
| `RelatedWebsiteSetsEnabled` | Related sites cannot share cookies as a group | Retired |

### New Tab Page Customization

| Setting | What it does | Note |
|---|---|---|
| `NewTabPageAllowedBackgroundTypes` | Turns off all new tab background images |  |
| `NewTabPageAppLauncherEnabled` | No app launcher on the new tab page |  |
| `NewTabPageBingChatEnabled` | No Bing chat button on the new tab page |  |
| `NewTabPageContentEnabled` | No Microsoft news feed on the new tab page |  |
| `NewTabPageHideDefaultTopSites` | Hides Microsoft's preset site tiles |  |
| `NewTabPagePrerenderEnabled` | The new tab page is not loaded in advance |  |
| `NewTabPageQuickLinksEnabled` | No quick links on the new tab page |  |
| `NewTabPageLocation` | New tabs open a blank page | Work PCs only |

### Ai & Search Features

| Setting | What it does | Note |
|---|---|---|
| `AddressBarMicrosoftSearchInBingProviderEnabled` | No work search suggestions in the address bar | Retired |
| `AIGenThemesEnabled` | No AI-made themes |  |
| `SearchSuggestEnabled` | No suggestions from the search engine while you type |  |
| `MathSolverEnabled` | No maths solver | Retired |
| `EdgeHistoryAISearchEnabled` | No AI search of your history |  |
| `QuickAnswersEnabled` | No quick answer pop-ups | Not listed |
| `LocalProvidersEnabled` | No address bar suggestions from your history and favourites |  |

### Microsoft Services Integration

| Setting | What it does | Note |
|---|---|---|
| `AllowGamesMenu` | Removes the games menu | Retired |
| `AlternateErrorPagesEnabled` | No "similar page" suggestions when a page is missing |  |
| `AutomaticHttpsDefault` | Tries the secure (HTTPS) version of sites that are likely to support it | Retired |
| `BingAdsSuppression` | Asks to hide ads on Bing results |  |
| `ComposeInlineEnabled` | No AI writing help in text boxes |  |
| `ConfigureDoNotTrack` | Sends "Do Not Track". Sites may ignore it |  |
| `CryptoWalletEnabled` | No crypto wallet | Retired |
| `HttpsUpgradesEnabled` | Tries a secure connection first |  |

### Edge Specific Features

| Setting | What it does | Note |
|---|---|---|
| `Edge3PSerpTelemetryEnabled` | No usage data about other companies' search pages |  |
| `EdgeAssetDeliveryServiceEnabled` | Edge features cannot download extra files |  |
| `EdgeCollectionsEnabled` | No Collections | Retired |
| `EdgeDiscoverEnabled` | No Discover panel | Retired |
| `EdgeEDropEnabled` | No Drop (sending files between your devices) |  |
| `EdgeEnhanceImagesEnabled` | No image enhancement | Retired |
| `EdgeFollowEnabled` | No Follow button for creators | Retired |
| `EdgeShoppingAssistantEnabled` | No shopping pop-ups, coupons or price tracking |  |
| `EdgeWalletCheckoutEnabled` | No Wallet checkout | Retired |
| `EdgeWalletEtreeEnabled` | No Wallet tree-planting feature | Retired |

### Experimentation & Configuration

| Setting | What it does | Note |
|---|---|---|
| `ExperimentationAndConfigurationServiceControl` | Edge does not fetch Microsoft's experiments and settings updates |  |
| `ForceSync` | Does not force sync on |  |

### Sidebar & Ui Features

| Setting | What it does | Note |
|---|---|---|
| `HubsSidebarEnabled` | Hides the sidebar |  |
| `StandaloneHubsSidebarEnabled` | No separate desktop sidebar |  |
| `ImageEditorServiceEnabled` | No image editor service | Not listed |
| `InAppSupportEnabled` | No in-browser support chat |  |

### Internet Explorer Integration

| Setting | What it does | Note |
|---|---|---|
| `InternetExplorerIntegrationLevel` | No Internet Explorer mode. Some old work sites need it |  |

### Microsoft Editor & Writing Tools

| Setting | What it does | Note |
|---|---|---|
| `MicrosoftEditorProofingEnabled` | No Microsoft Editor spell checking |  |
| `MicrosoftEditorSynonymsEnabled` | No synonym suggestions |  |
| `SpellcheckEnabled` | Turns spell checking off completely |  |
| `TextPredictionEnabled` | No predictive typing |  |

### Office & Productivity Integration

| Setting | What it does | Note |
|---|---|---|
| `MicrosoftOfficeMenuEnabled` | Removes the Office menu | Retired |
| `OutlookHubMenuEnabled` | Removes the Outlook menu | Retired |
| `ShowOfficeShortcutInFavoritesBar` | No Office shortcut on the favourites bar | Retired |

### Payments & Shopping

| Setting | What it does | Note |
|---|---|---|
| `PaymentMethodQueryEnabled` | Sites cannot ask whether you have saved payment methods |  |
| `AutofillCreditCardEnabled` | No card autofill | Retired |
| `ShoppingListEnabled` | No shopping list | Not listed |
| `ParcelTrackingEnabled` | No parcel tracking | Not listed |

### Personalization & Recommendations

| Setting | What it does | Note |
|---|---|---|
| `PersonalizationReportingEnabled` | Browsing data is not sent to Microsoft to personalise ads and news |  |
| `PersonalizeTopSitesInCustomizeSidebarEnabled` | No personalised sidebar sites |  |
| `PictureInPictureOverlayEnabled` | No floating picture-in-picture button on videos |  |
| `PromotionalTabsEnabled` | No promotional tabs | Retired |
| `PromptForDownloadLocation` | Downloads save to the default folder without asking |  |
| `ShowMicrosoftRewards` | No Microsoft Rewards |  |
| `ShowRecommendationsEnabled` | No feature suggestion pop-ups |  |

### Error Handling & Web Services

| Setting | What it does | Note |
|---|---|---|
| `ResolveNavigationErrorsUseWebService` | No web service lookup when a page fails to load |  |

### Sharing & Collaboration

| Setting | What it does | Note |
|---|---|---|
| `SharedLinksEnabled` | No Microsoft 365 shared links in History |  |
| `ShowAcrobatSubscriptionButton` | No Acrobat subscription button in the PDF viewer |  |

### Speech & Voice

| Setting | What it does | Note |
|---|---|---|
| `SpeechRecognitionEnabled` | Websites cannot use speech recognition |  |

### Tab Management

| Setting | What it does | Note |
|---|---|---|
| `TabServiceEnabled` | No cloud tab service | Not listed |

### Translation

| Setting | What it does | Note |
|---|---|---|
| `TranslateEnabled` | Keeps page translation ON |  |

### Travel & Location

| Setting | What it does | Note |
|---|---|---|
| `TravelAssistanceEnabled` | No travel suggestions | Retired |

### Mobile Integration

| Setting | What it does | Note |
|---|---|---|
| `UploadFromPhoneEnabled` | No upload from phone |  |

### Url & Diagnostic Data

| Setting | What it does | Note |
|---|---|---|
| `UrlDiagnosticDataEnabled` | Web addresses are not included in diagnostic data |  |
| `UserFeedbackAllowed` | Turns off the feedback button |  |

### Visual Search & Widgets

| Setting | What it does | Note |
|---|---|---|
| `VisualSearchEnabled` | No image search when you hover on pictures |  |
| `WebWidgetAllowed` | No desktop search bar | Retired |

### Wallet & Donations

| Setting | What it does | Note |
|---|---|---|
| `WalletDonationEnabled` | No Wallet donations | Retired |

### Default Permission Settings

| Setting | What it does | Note |
|---|---|---|
| `DefaultGeolocationSetting` | Websites are blocked from seeing your location |  |
| `DefaultNotificationsSetting` | Websites cannot send notifications |  |
| `DefaultLocalFontsSetting` | Websites cannot list your installed fonts |  |
| `DefaultSensorsSetting` | Websites cannot read motion or light sensors |  |
| `DefaultSerialGuardSetting` | Websites cannot talk to serial port devices |  |

### Telemetry & Reporting

| Setting | What it does | Note |
|---|---|---|
| `CloudReportingEnabled` | No browser reports to a business cloud console | Not listed |
| `DiagnosticData` | No browser diagnostic data sent to Microsoft |  |
| `DeviceActivityHeartbeatEnabled` | No activity signals | Not listed |
| `DeviceMetricsReportingEnabled` | No device statistics | Not listed |
| `HeartbeatEnabled` | No "still online" signals | Not listed |
| `LogUploadEnabled` | No log uploads | Not listed |
| `MetricsReportingEnabled` | No usage and crash reports (older switch) | Retired, Work PCs only |
| `ReportAppInventory` | No list of apps reported | Not listed |
| `ReportDeviceActivityTimes` | No activity times reported | Not listed |
| `ReportDeviceAppInfo` | No app details reported | Not listed |
| `ReportDeviceSystemInfo` | No system details reported | Not listed |
| `ReportDeviceUsers` | No user list reported | Not listed |
| `ReportWebsiteTelemetry` | No website data reported | Not listed |

### Cloud Storage

| Setting | What it does | Note |
|---|---|---|
| `DriveDisabled` | Turns off the Drive feature | Not listed |

### Browser Settings

| Setting | What it does | Note |
|---|---|---|
| `BuiltInDnsClientEnabled` | Edge looks up addresses through Windows, so the hosts blocklist applies |  |
| `DefaultBrowserSettingEnabled` | Stops Edge trying to make itself your default browser |  |

### Sync Settings

| Setting | What it does | Note |
|---|---|---|
| `SyncDisabled` | Turns off sync of favourites, passwords and settings |  |

### Insider & Promotional Content

| Setting | What it does | Note |
|---|---|---|
| `MicrosoftEdgeInsiderPromotionEnabled` | No adverts for Edge test versions |  |

## Optional_Disable_Security.reg

| Setting | What it does | Note |
|---|---|---|
| `TyposquattingCheckerEnabled` | RISK: no warning for mistyped look-alike sites |  |
| `ScarewareBlockerProtectionEnabled` | RISK: no protection from fake "your PC is infected" pages |  |
| `SmartScreenEnabled` | RISK: turns off SmartScreen protection from scam and malware sites | Work PCs only |
| `SmartScreenPuaEnabled` | RISK: unwanted programs are not blocked | Work PCs only |
| `SmartScreenForTrustedDownloadsEnabled` | RISK: downloads from trusted sources are not checked | Work PCs only |
| `SmartScreenDnsRequestsEnabled` | SmartScreen makes no extra address lookups | Work PCs only |
| `SafeBrowsingDeepScanningEnabled` | RISK: no extra scanning of downloads | Not listed |
| `PasswordManagerEnabled` | RISK: Edge stops offering to save passwords |  |
| `PasswordMonitorAllowed` | RISK: no alert when a saved password has leaked |  |
| `PasswordExportEnabled` | You cannot export passwords already saved in Edge. Export them BEFORE applying |  |
| `PasswordGeneratorEnabled` | No strong password suggestions |  |
| `PasswordRevealEnabled` | No "show password" button |  |
| `PasswordSharingEnabled` | No password sharing | Not listed |
| `PasswordLeakDetectionEnabled` | RISK: no leaked-password check | Not listed |

## Optional_Strict_SignIn_Block.reg

| Setting | What it does | Note |
|---|---|---|
| `RestrictSigninToPattern` | Refuses any account that does not match a pattern no real account matches, and signs out profiles already signed in |  |
| `BrowserAddProfileEnabled` | Stops people adding new profiles from the profile menu or Settings |  |
| `MSAWebSiteSSOUsingThisProfileAllowed` | Stops profiles using a Microsoft account found on the PC to sign in to Microsoft websites |  |
