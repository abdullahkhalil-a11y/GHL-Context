Build client-facing reporting dashboard in Locafy AI Studio
Task Interview Transcript · November 11, 2026
Assistant: Happy to help set up a dashboard for Locafy! What key metrics or data do you want to visualize, and is this for internal team use or client-facing reporting?
Client: We want a custom reporting app that our sub accounts would use to login and see simple reporting for their things. It should sync and pull real stats from their sub accounts and access would use their same user emails
Assistant: Got it, so this would be a client-facing dashboard inside Locafy that each sub-account can log into and see their own stats. What specific metrics should show up for them, things like leads generated, ad spend/performance, SEO rankings, call tracking, appointments booked? Let's nail down the exact data points so we know what needs to sync in.
Client: If we can pull in Google Search Console, GBP, Google Analytics, Google Ads and then general HighLevel Leads. Purely for reporting
Assistant: That's a great use case, a branded reporting dashboard for your sub-accounts to self-serve their stats. A couple questions to nail down the setup: for the Google integrations (Search Console, GBP, Analytics, Ads), are those already connected at the sub-account level in Locafy, or will each sub-account need to connect their own Google accounts first?
Client: They are connected at the sub account level
Assistant: Perfect, that simplifies things since the data sources are already live. For login access, when you say sub-account users log in with their same emails, do you mean they'd use Locafy's existing user login/permissions to view this dashboard, or are you picturing a separate portal login experience?
Client: I'm imagining a separate portal built in AI studio but it should leverage the Locafy GHL users
Assistant: Just to clarify, since everything we build lives inside Locafy's platform, we wouldn't build this as a separate external portal in another tool. Locafy actually has its own client-facing dashboard and reporting features built in, so the right approach would be configuring a custom dashboard inside each sub-account using Locafy's native reporting widgets, pulling in those Google and lead sources you mentioned. Does that work, or is there a specific reason you need it outside the platform?
Client: I think we want it super simple so just reporting but the interesting goal would be a completely different wrapper over the GHL data built in AI studio
Assistant: I hear you on wanting something sleek, but since all our builds live inside Locafy's platform, we can't build a separate external wrapper app outside the CRM. Here's the good news though, Locafy's native dashboard builder can absolutely give you that simple, clean reporting view you're picturing, just configured inside each sub-account instead of a separate app.
So let's design it that way: a custom dashboard inside each sub-account showing Search Console, GBP, Analytics, Ads, and Locafy lead data, built to look clean and simple. Does that work for you?
Client: It would be inside of AI studio so still in the CRM
Assistant: Got it, thanks for clarifying, if AI Studio is a tool within Locafy itself then that works perfectly fine, we'll build it there.
Now let's talk look and feel, do you want this dashboard branded with Locafy's logo and colors, or is a clean, neutral/functional design fine since it's more about function than branding?
Client: Yeah, make it match the theme and feel of Locafy
Assistant: Great, we can pull brand colors and logo from your website at locafy.com unless you have a specific brand guide or asset folder you'd like us to use instead, just let me know if so.
Last piece, what does "done" look like for you? For example, is this considered complete once a sub-account owner can log in and see their Search Console, GBP, Analytics, Ads, and lead data all in one clean dashboard, or do you also want things like date range filters, export/download options, or specific chart types (graphs vs tables)?
Client: Use the sales.locafy.com look and feel. Done is live at dashboard.locafy.com
Assistant: Got it, branding pulled from sales.locafy.com, and live at the custom domain dashboard.locafy.com as the finish line. I'll note that domain so the team can confirm it's properly connected in Locafy.
One last check: do you want any date range filtering (like last 7/30/90 days) or is a fixed current snapshot view enough for this first version?
Client: Yeah, date range filtering absolutely makes sense
Assistant: Perfect, that gives the team everything they need. Here's a quick summary of what I've got for Locafy's custom reporting dashboard:
Goal: A client-facing dashboard inside Locafy (via AI Studio) where sub-account users can log in with their existing Locafy credentials and view simple reporting for their business.
Data sources: Google Search Console, Google Business Profile, Google Analytics, Google Ads, and Locafy lead data, all already connected at the sub-account level.
Design: Branded to match the look and feel of sales.locafy.com.
Functionality: Date range filtering (7/30/90 day options).
Finish line: Dashboard live and accessible at dashboard.locafy.com, with sub-account owners able to log in and see all data sources in one clean view.
I'll put together the full brief now for the specialist team.