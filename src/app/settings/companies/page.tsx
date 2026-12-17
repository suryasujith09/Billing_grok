import { redirect } from "next/navigation";
import { connection } from "next/server";
import { CompanyProfileForm } from "@/components/company-profile-form";
import { PageHeader } from "@/components/ui";
import { getCompanyProfiles } from "@/lib/queries";
import { getSession } from "@/lib/session";

export default async function CompanyProfilesPage() {
  await connection();
  const session = await getSession();
  if (session?.role !== "admin") redirect("/dashboard");
  const profiles = await getCompanyProfiles();
  return <div className="space-y-5"><PageHeader eyebrow="Invoice setup" title="Invoice company profiles" subtitle="Save the business identity, GSTIN, address, and separate invoice sequences for each company." />
    <div className="rounded-lg border border-amber-300 bg-amber-50 p-4 text-sm text-amber-950">Enter and save each company&apos;s registered details before issuing its invoices. Company information is saved permanently in Supabase and recorded on each invoice.</div>
    {profiles.map((profile) => <CompanyProfileForm key={profile.id} profile={profile} />)}
  </div>;
}
