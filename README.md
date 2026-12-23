<a id="capacitor-google-tag-manager-plugin"></a>

# Capacitor Google Tag Manager Plugin (GTM)

Use Google Tag Manager in your Capacitor app with the official GTM SDKs on iOS and Android. Push events and user properties to your container without app updates for every tag change. Install `@capgo/capacitor-gtm` on iOS, Android, and Web: the web adapter loads `gtm.js` and queues calls in `window.dataLayer`; it ignores `timeout`. Works in Ionic and plain Capacitor apps.

<a href="https://capgo.app/?ref=plugin_gtm"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-gtm" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_gtm">➡️ Get started for free</a></h2>
  <p>14-day free trial</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_gtm) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-gtm` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-gtm to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_gtm) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_gtm)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-gtm/main/assets/github-social-preview.png" alt="@capgo/capacitor-gtm for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Container**: `initialize()` loads your GTM container ID, with an optional timeout on native.
- **Events**: `push()` sends events with parameters to the dataLayer.
- **User properties**: `setUserProperty()` sets values for tags and triggers.
- **Read values**: `getValue()` reads a value from the container.
- **Reset**: `reset()` clears the instance and its data.
- **Platforms**: iOS, Android and Web. The web adapter ignores `timeout`.

A Capacitor plugin for integrating Google Tag Manager into your mobile applications.

> **Note**: This plugin uses the official Google Tag Manager SDK directly for both iOS and Android platforms.

> **App Store warning (guideline 2.5.2)**: on iOS, Google's Tag Manager SDK calls methods by name at runtime. Apple's scanner can flag this and reject your app with a "dynamic code" message under guideline 2.5.2. If your submission is rejected for this reason, remove this plugin from the iOS build and use Firebase Analytics instead. We are not shipping a replacement because Firebase cannot read on-device Tag Manager containers.

## Documentation

Read the [Capacitor Google Tag Manager plugin guide](https://capgo.app/docs/plugins/gtm/) for setup, platform notes, and examples.

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

On Capacitor 8? See [Migrating from v8 to v9](#migrating-from-v8-to-v9) before installing.

<a id="installation"></a>

## Install the Capacitor Google Tag Manager plugin

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-gtm` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-gtm
npx cap sync
```

## Platform Setup

### iOS Setup

1. **Add GTM container file**
   - Download your container from Google Tag Manager console (GTM-XXXXXX.json)
   - In Xcode, add the file to your project
   - Make sure to add it to your app target

### Android Setup

1. **Add GTM container file**
   - Download the Android default container from Google Tag Manager
   - Add it as a raw resource in `android/app/src/main/res/raw/`
   - Rename the file if needed so it uses only lowercase letters, digits, and underscores
   - The plugin resolves the resource name from your container ID, for example `GTM-ABCD12` becomes `res/raw/gtm_abcd12`
   - If you use JSON instead of the downloaded binary, it must be a simple default-container JSON. Full GTM export JSON files are not supported by the Android SDK

<a id="migrating-from-v8-to-v9"></a>

## Migrating from v8 to v9

v9 of `@capgo/capacitor-gtm` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-gtm@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## API

<docgen-index>

* [`initialize(...)`](#initialize)
* [`push(...)`](#push)
* [`setUserProperty(...)`](#setuserproperty)
* [`getValue(...)`](#getvalue)
* [`reset()`](#reset)
* [`getPluginVersion()`](#getpluginversion)
* [Type Aliases](#type-aliases)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

The main interface for the Google Tag Manager plugin.

### initialize(...)

```typescript
initialize(options: { containerId: string; timeout?: number; }) => Promise<void>
```

Initializes Google Tag Manager with the specified container ID.

| Param         | Type                                                    | Description                   |
| ------------- | ------------------------------------------------------- | ----------------------------- |
| **`options`** | <code>{ containerId: string; timeout?: number; }</code> | - The initialization options. |

**Since:** 1.0.0

--------------------


### push(...)

```typescript
push(options: { event: string; parameters?: Record<string, any>; }) => Promise<void>
```

Pushes an event to the Google Tag Manager dataLayer.

| Param         | Type                                                                                          | Description          |
| ------------- | --------------------------------------------------------------------------------------------- | -------------------- |
| **`options`** | <code>{ event: string; parameters?: <a href="#record">Record</a>&lt;string, any&gt;; }</code> | - The event options. |

**Since:** 1.0.0

--------------------


### setUserProperty(...)

```typescript
setUserProperty(options: { key: string; value: string | number | boolean; }) => Promise<void>
```

Sets a user property in the Google Tag Manager dataLayer.

| Param         | Type                                                              | Description                  |
| ------------- | ----------------------------------------------------------------- | ---------------------------- |
| **`options`** | <code>{ key: string; value: string \| number \| boolean; }</code> | - The user property options. |

**Since:** 1.0.0

--------------------


### getValue(...)

```typescript
getValue(options: { key: string; }) => Promise<{ value: any; }>
```

Gets a value from the Google Tag Manager dataLayer.
Searches through the dataLayer for the most recent value of the specified key.

| Param         | Type                          | Description                           |
| ------------- | ----------------------------- | ------------------------------------- |
| **`options`** | <code>{ key: string; }</code> | - The options for retrieving a value. |

**Returns:** <code>Promise&lt;{ value: any; }&gt;</code>

**Since:** 1.0.0

--------------------


### reset()

```typescript
reset() => Promise<void>
```

Resets the Google Tag Manager instance and clears all data.
This will remove all data from the dataLayer and require re-initialization.

**Since:** 1.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

--------------------


### Type Aliases


#### Record

Construct a type with a set of properties K of type T

<code>{ [P in K]: T; }</code>

</docgen-api>

## Usage Example

```typescript
import { GoogleTagManager } from '@capgo/capacitor-gtm';

// Initialize GTM
await GoogleTagManager.initialize({ 
  containerId: 'GTM-XXXXXX',
  timeout: 2000 // optional, defaults to 2000ms
});

// Track an event
await GoogleTagManager.push({
  event: 'purchase',
  parameters: {
    value: 29.99,
    currency: 'USD',
    items: ['item1', 'item2']
  }
});

// Set user property
await GoogleTagManager.setUserProperty({
  key: 'user_type',
  value: 'premium'
});

// Get a value from container
const result = await GoogleTagManager.getValue({ key: 'api_key' });
console.log('API Key:', result.value);

// Reset data layer
await GoogleTagManager.reset();
```

## Common Use Cases

### E-commerce Tracking

```typescript
// Track product view
await GoogleTagManager.push({
  event: 'view_item',
  parameters: {
    currency: 'USD',
    value: 15.99,
    items: [{
      item_id: 'SKU123',
      item_name: 'Product Name',
      price: 15.99,
      quantity: 1
    }]
  }
});

// Track purchase
await GoogleTagManager.push({
  event: 'purchase',
  parameters: {
    transaction_id: '12345',
    value: 45.99,
    currency: 'USD',
    items: [{
      item_id: 'SKU123',
      item_name: 'Product Name',
      price: 15.99,
      quantity: 2
    }]
  }
});
```

### User Engagement

```typescript
// Track screen view
await GoogleTagManager.push({
  event: 'screen_view',
  parameters: {
    screen_name: 'Home',
    screen_class: 'HomeViewController'
  }
});

// Track custom event
await GoogleTagManager.push({
  event: 'level_complete',
  parameters: {
    level: 5,
    score: 1000,
    time_spent: 300
  }
});
```

## Troubleshooting

### iOS Issues

1. **Container not loading**: Ensure the GTM container JSON file is properly added to your Xcode project and included in the app bundle.

2. **Build errors**: Make sure you've run `npx cap sync` after installation.

### Android Issues

1. **Container not found**: Verify the default container is available under `android/app/src/main/res/raw/` with a filename like `gtm_xxxxxx.json` or `gtm_xxxxxx.bin`. The resource name (filename without the extension) must match your container ID after lowercasing and replacing `-` with `_`.

2. **Initialization failures**: Check that the container ID matches your GTM container exactly.

### General Issues

1. **Events not appearing in GTM**: Remember that GTM has a delay in showing real-time events. Also ensure your GTM container is published.

2. **Values returning null**: Make sure the keys exist in your GTM container configuration.

## License

MIT
