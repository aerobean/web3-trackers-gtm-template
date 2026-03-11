# Web3 Trackers — Google Tag Manager Template

A custom GTM template that installs the Web3 Trackers tracking pixel on your site. It connects off-chain marketing campaigns (UTMs, referral codes, tracking links) to on-chain wallet activity across Ethereum, Base, Solana, and TON.

## What This Template Does

- Injects the Web3 Trackers pixel (`pixel.js`) onto every page of your site
- Captures UTM parameters, referral sources, and campaign identifiers
- Tracks wallet connection events and attributes them to the originating campaign
- Sends attribution data to your Web3 Trackers dashboard for on-chain conversion reporting

No SDK integration required — works as a lightweight script tag.

## Prerequisites

1. **Google Tag Manager account** — with a container installed on your website
2. **Web3 Trackers account** — sign up at [web3trackers.com](https://www.web3trackers.com) (free tier available, paid plans from $99/mo)
3. **Project ID** — found in your Web3 Trackers dashboard under **Settings → Project**

## Installation

### Step 1: Download the template

Download `template.tpl` from this directory.

### Step 2: Open GTM Templates

In your GTM workspace, navigate to **Templates → Tag Templates** and click **New**.

<!-- Screenshot: GTM sidebar → Templates → Tag Templates → New -->

### Step 3: Import the template

Click the **three-dot menu (⋮)** in the top-right corner of the template editor, then select **Import**.

<!-- Screenshot: Template editor → ⋮ menu → Import -->

### Step 4: Select the file

Choose the `template.tpl` file you downloaded in Step 1.

### Step 5: Save the template

Review the template details and click **Save**. The template is now available in your workspace.

### Step 6: Create a new tag

Go to **Tags → New**. Under tag type, find **Web3 Trackers — Wallet Attribution** in the custom section.

<!-- Screenshot: New tag → Choose tag type → Web3 Trackers -->

### Step 7: Enter your Project ID

Paste your Project ID from the Web3 Trackers dashboard into the **Project ID** field.

### Step 8: Set trigger to All Pages

Add the **All Pages** trigger so the pixel fires on every page load.

### Step 9: Preview and test

Use GTM's **Preview** mode to verify the tag fires correctly. Check the browser Network tab for a request to `web3trackers.com/pixel.js`.

### Step 10: Publish

Once confirmed, click **Submit** to publish the container version with the new tag.

## How It Works

The template uses GTM's Sandboxed JavaScript API to:

1. Build the pixel URL using your Project ID: `https://www.web3trackers.com/pixel.js?id=YOUR_PROJECT_ID`
2. Check that script injection is permitted via `queryPermission('inject_script', url)`
3. Inject the script using `injectScript()`, which loads the pixel asynchronously
4. Call `data.gtmOnSuccess()` when the script loads, or `data.gtmOnFailure()` if it fails

The pixel script then handles UTM capture, session tracking, and wallet event attribution automatically.

## Troubleshooting

| Issue | Solution |
|---|---|
| Tag shows as "fired" but no data in dashboard | Verify your Project ID is correct. Check Settings → Project in your dashboard. |
| Tag fails to fire | Open GTM Preview and check for permission errors in the console. Ensure your site's CSP allows scripts from `web3trackers.com`. |
| "Permission denied" in console | The GTM template permissions may have been modified. Re-import the template from the original `template.tpl` file. |
| Data appears in dashboard but no wallet events | The pixel only tracks wallet connections when users interact with a Web3 wallet on your site. Verify your dApp's wallet connect flow is working. |
| UTM parameters not captured | Ensure your campaign URLs include proper UTM tags (e.g., `?utm_source=twitter&utm_medium=kol&utm_campaign=launch`). |
| Duplicate page views | Check that you don't have both the GTM template AND a manual script tag installed. Use one or the other. |

## Resources

- **Documentation**: [web3trackers.com/docs](https://www.web3trackers.com/docs)
- **Dashboard**: [web3trackers.com/dashboard](https://www.web3trackers.com/dashboard)
- **Support**: info@web3trackers.com
- **Status page**: [status.web3trackers.com](https://status.web3trackers.com)
