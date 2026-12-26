# Assemblies of God Ghana Media Team Portal

National membership and member-support portal starter for all 16 regions of Ghana.

**Head Office:** Emmanuel Assemblies of God, Nkoranza, Bono East Region, Ghana.

## Included in this upgrade

- National membership application form, including region, district, church and media area.
- Sign-in and member dashboard using Supabase Auth.
- Digital membership card display and National Administrator card issuance.
- National Administrator application review and executive access assignment.
- Regional, district and church records.
- Member Support Centre with ticket status and conversation replies.
- Media Training Centre for published resources.
- National and region-targeted announcements.
- Executive directory.
- Netlify-ready static site and security headers.

## Important: protect the existing Supabase project

This ZIP is an upgrade to the portal you already have. It contains an **additive migration**; it does not require you to delete your existing database.

- If your original `schema.sql` has already been run, **do not run it again**.
- Apply only `supabase/migrations/20261225_portal_upgrade.sql` once in Supabase SQL Editor.
- The migration removes existing `UPDATE` / `ALL` policies on `applications` and replaces them with a National-Administrator-only review policy. This is deliberate: PostgreSQL combines permissive policies with OR, so leaving an old executive update policy would allow executives to approve applications.
- The migration does not change Netlify deployment settings or publish the site.

## 1. Set up on Windows 10

1. Extract this ZIP file.
2. Open the extracted `AG_Ghana_Media_Team_Portal_Upgrade` folder.
3. Double-click `index.html` to preview the public page.
4. The live features require the Supabase setup below.

## 2. Connect the existing Supabase project

1. Sign in to Supabase and open your existing **AG Ghana Media Team** project.
2. Open **Project Settings → API**.
3. Copy the **Project URL** and the **anon / publishable public key**.
4. Open `app.js` in Notepad or Visual Studio Code.
5. Replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_PUBLIC_KEY` with those two values.
6. Save `app.js`.

Never place a `service_role` key or secret key in `app.js`, HTML, CSS or any file deployed to Netlify.

## 3. Apply the upgrade migration

Only do this after confirming that the original `supabase/schema.sql` has already been applied to this same project.

1. In Supabase, open **SQL Editor → New query**.
2. Open `supabase/migrations/20261225_portal_upgrade.sql` from this extracted folder.
3. Copy the complete contents into the SQL Editor.
4. Review that the selected project is **AG Ghana Media Team**.
5. Run the migration once.
6. If Supabase reports an error, stop and share the exact error. Do not repeatedly run the migration or delete policies/tables to try to fix it.

The migration creates the new card, organization, training and announcement tables, adds profile fields and a profile-creation trigger, protects role/scope changes, and makes application approval National-Administrator-only.

## 4. Set up the National Administrator account

1. In Supabase **Authentication → Users**, create or invite your own account.
2. Open that user and copy the user UUID.
3. In Supabase **SQL Editor → New query**, run the statement below after replacing the placeholder with your own UUID:

```sql
update public.profiles
set role = 'national_admin'
where id = 'PASTE-YOUR-AUTH-USER-UUID-HERE';
```

4. Confirm exactly one profile row was updated.
5. Sign in to the portal with that account.

Keep this account private. Do not share its password or administrator access.

## 5. Approve members and assign executives

- Applications arrive with `pending` status.
- Only the National Administrator account can approve or reject them.
- An approved applicant must first have a member Auth account before a digital card can be issued.
- The National Administrator can issue the card from the approved application after the member account exists.
- Assign executive role only after you personally approve the person's application and confirm their official email.
- Select the person's existing account and assign only the correct region, church and district scope.
- Executive accounts cannot approve/reject applications or assign roles.
- The first account is not automatically made an administrator. The trusted one-time SQL bootstrap above is required.

For an invited member or executive, Supabase Auth can send the invitation. Do not create shared passwords.

## 6. Regional and district management

The National Administrator can add region / district / church records and optionally link an existing account as the responsible executive. Executive access scope is set separately in the account assignment form. Check the assigned scope carefully before saving.

## 7. Publish training and announcements

Sign in as National Administrator and use the dashboard forms to publish:
- National or region-targeted announcements.
- Media training resources with an optional HTTPS link.

Only published items appear to visitors/members. Check every external resource link before publishing it.

## 8. Deploy to your existing Netlify site

1. Keep a backup copy of your current project folder.
2. Sign in to Netlify and open the existing `ag-media-team-membership` site.
3. Deploy the extracted upgraded folder using your normal deploy workflow.
4. Check the deploy preview or deployed page before making it the production version.
5. Confirm the public page loads and test with separate member, executive and National Administrator accounts.

Do not change site-wide SSO / access controls unless you have checked how they affect public membership applications. The public landing page must be reachable by applicants.

## 9. Recommended test sequence

- Visitor: submit a test application; confirm it appears as pending.
- Member: sign in; confirm only their own ticket and card are visible.
- Executive: sign in; confirm assigned scope is correct and application approval controls are unavailable.
- National Administrator: approve a test application, create/invite the applicant's member account, issue a card, assign an executive account, add a church unit, publish a training resource and publish an announcement.
- Test support replies using one member account and one executive account.
- Remove test records/accounts before real use if appropriate.

## Security and launch notes

This is a functional starter, not an independently audited production system. Before collecting real member data, arrange a review of Supabase RLS policies and test every role with separate accounts. Add a privacy notice, data-retention rules, backup/restore procedures, email verification, password recovery, rate limits and audit logging. Keep personal information private and never put service-role credentials in browser code.

The application form accepts public submissions. The executive workspace and member data rely on Supabase authentication and Row Level Security; hiding a button in the browser is not a security boundary.
