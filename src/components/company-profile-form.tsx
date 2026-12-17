"use client";

import { useActionState } from "react";
import { INDIAN_STATES, MAKING_GST_MODES } from "@/lib/constants";
import { saveCompanyProfileAction } from "@/lib/company-actions";
import { Button, ErrorBanner, Field, Input, Select, SuccessBanner, Textarea } from "@/components/ui";

type Profile = {
  id: string; name: string; legalName: string; logoUrl: string; address: string; city: string; state: string; stateCode: string;
  pincode: string; phone: string; email: string; gstin: string; pan: string; bankName: string; bankAccount: string; ifsc: string;
  invoicePrefix: string; billOfSupplyPrefix: string; makingGstMode: string; terms: string;
};

export function CompanyProfileForm({ profile }: { profile: Profile }) {
  const [state, action, pending] = useActionState(saveCompanyProfileAction, null);
  return <form action={action} className="rounded-xl border border-sand bg-white p-5 shadow-sm">
    <input type="hidden" name="id" value={profile.id} />
    <div className="mb-4 flex flex-wrap items-start justify-between gap-3 border-b border-sand pb-3"><div><h2 className="font-display text-xl font-semibold text-ink">{profile.name}</h2><p className="mt-1 text-xs text-stone">Company details are stored in the shared database and copied onto each new invoice.</p></div><span className="rounded bg-cream px-2 py-1 font-mono text-xs">{profile.id}</span></div>
    <div className="grid gap-3 md:grid-cols-3">
      <Field label="Legal name"><Input name="legalName" defaultValue={profile.legalName} /></Field>
      <Field label="GSTIN"><Input name="gstin" defaultValue={profile.gstin} placeholder="Enter registered GSTIN" /></Field>
      <Field label="PAN"><Input name="pan" defaultValue={profile.pan} /></Field>
      <Field label="Address" className="md:col-span-2"><Input name="address" defaultValue={profile.address} /></Field>
      <Field label="City"><Input name="city" defaultValue={profile.city} /></Field>
      <Field label="State"><Select name="state" defaultValue={profile.state}><option value="">Select state</option>{INDIAN_STATES.map((row) => <option key={row.code} value={row.name}>{row.name}</option>)}</Select></Field>
      <Field label="State code"><Input name="stateCode" defaultValue={profile.stateCode} /></Field>
      <Field label="PIN code"><Input name="pincode" defaultValue={profile.pincode} /></Field>
      <Field label="Phone"><Input name="phone" defaultValue={profile.phone} /></Field>
      <Field label="Email"><Input name="email" type="email" defaultValue={profile.email} /></Field>
      <Field label="Invoice prefix"><Input name="invoicePrefix" maxLength={3} defaultValue={profile.invoicePrefix} required /></Field>
      <Field label="Bill of Supply prefix"><Input name="billOfSupplyPrefix" maxLength={3} defaultValue={profile.billOfSupplyPrefix} required /></Field>
      <Field label="GST on making"><Select name="makingGstMode" defaultValue={profile.makingGstMode}>{MAKING_GST_MODES.map((mode) => <option key={mode.value} value={mode.value}>{mode.label}</option>)}</Select></Field>
      <Field label="Bank name"><Input name="bankName" defaultValue={profile.bankName} /></Field>
      <Field label="Bank account"><Input name="bankAccount" defaultValue={profile.bankAccount} /></Field>
      <Field label="IFSC"><Input name="ifsc" defaultValue={profile.ifsc} /></Field>
      <Field label="Logo URL" className="md:col-span-3"><Input name="logoUrl" defaultValue={profile.logoUrl} /></Field>
      <Field label="Invoice terms" className="md:col-span-3"><Textarea name="terms" rows={3} defaultValue={profile.terms} /></Field>
    </div>
    {state?.ok === false && <div className="mt-3"><ErrorBanner message={state.error} /></div>}
    {state?.ok && <div className="mt-3"><SuccessBanner message="Company profile saved." /></div>}
    <Button type="submit" disabled={pending} className="mt-4">{pending ? "Saving…" : "Save company details"}</Button>
  </form>;
}
