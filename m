Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E18B606A32D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=X08rFsIX;
	dkim=pass (1024-bit key, unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=n6iMNjsK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 470F3410A4;
	Thu, 17 Dec 2026 13:32:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aOO6cVUKdVbo; Thu, 17 Dec 2026 13:32:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DC7BD410AE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514362;
	b=q1sqLBvG8H5EH6qFUzMmA6VatowSizpBzbun6t5bUKgltOzstEc7cwjE445P8uQrxQ+3
	 xHpYGtG2uoKNN/Cw8eFNIZ4bYbxKtDqM2/3wWmEdlpqDMpZnPLZfubswY3Cg0Wr76/848
	 adS3jB8Fi0LdctBX1nV9NwBYu3Wbyj84OXdx1FPOIfOb4dt1nTuKGRCAONXagScHHpm+o
	 VwMlqasmo0OOpbc/B4QsPeNzX5DgvzBgQTYMXCvSEguLu1/XNhThKIlT7VjIccCkoaz2R
	 lXHkx2PMD0mrZePE6C7F8aDnGq4q7n4Y8LoC1z2ks+yKRNDDoXiTHZR9cTUNvgW4DEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514362;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Message-ID:
	 DKIM-Signature:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3XqhfVEwN3ESYsmyVTbvyRO4oh/Qw1XoxsABdqf5y2w=;
	b=H29ChoWjs7VKM1oOI1l98JJA8iahKFcBLPvCLOduG6yv65E5y+FjiXCOnFvbtplojU6/
	 DnaPeAqU6yyxHhyPOkzYCxJVfXaXKU+0z8IiYPY5iNhVg18N8d4VVzH02jrlFr3iJVQzX
	 pR72y/7SU7vEx5VoOxyJ5vdZse0y0DyWEqywFhP4F+UQV431uNpGqcS6eACuF1PTgrVN+
	 m3pMoLGIFh1hHgaprJIq7IeAzEK59kPL22qimbT/ipowrG9NBoRfx3v1EfboCQksGZLZm
	 W+IGOJjK9611U7RzXiJrj1puYMIJ4NRAMU5QmnjIQyJkzWwVUPU08/zv2/qaIMtko/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514362;
	bh=3XqhfVEwN3ESYsmyVTbvyRO4oh/Qw1XoxsABdqf5y2w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=X08rFsIX2L48SI/zrqmX7YoOD1i0icIbE3A6JWybpZdDFO0z+3QVtYj2zRy5FV2WC
	 vPyetzK2nXOVHncXoueW+Z8P2airxB6cs7Ch2MCD7QqHwzuiMoIsJiMD9YrHAWDE2t
	 jaZ7Gt0Kc0tlz4AUpuWsfUpu5BRnkcDSdQDkz0ODx2LjKPjpHCnozgninawQKsolBH
	 JiFIOhYNCQb3rXNFZMYrJKpmOINzrCZWUHay41cf4mzBLLnnWLuqjMKbzWGF0C0Fmm
	 TJKvWa4IK2qmYwJQ/rJZkBn7zK8XcupKdbCFtyQpk3pqHRHxx3fDWdI5zU5B/ve7WJ
	 NVv1JdJ1ByWug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC7BD410AE;
	Thu, 17 Dec 2026 13:32:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D3E91A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:59:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F2EDB40231
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:59:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LU1H7Aaf1Fxg for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:59:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0890A40208
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=n6iMNjsK
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0890A40208
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:59:24 +0000 (UTC)
Message-ID: <8e4f14fb-c856-41ce-945e-b25e9149c95c@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797494363;
 bh=3XqhfVEwN3ESYsmyVTbvyRO4oh/Qw1XoxsABdqf5y2w=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=n6iMNjsKuXjcA2JysFvsjlcB9NmFXy9ZGGpHNzG0ZasSU7S7ev5ZwY0mgBezRhCZh
 /yXeL4b8Z2VCH3LrFl/UyE6sovUDLqHNSspO6aHbMk2VLLWWPsN8GOt7aJdXPj7qQH
 HgnLsSeE4Z9Uyijw4501h3IK2AinB9ieSZHmuK2M=
Date: Thu, 17 Dec 2026 08:59:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/6] Read and write BSD FFS filesystems
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
References: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
 <Hg7klQt4YjRk6ckH_3hPFEuNbxadoXOu-WRUUcsBVrUDcx8lxQKVcTMHL3i6lskn73wvcS72U4EE-8tDFR-6ww==@protonmail.internalid>
 <20261216165710.GY3263933@bill-the-cat>
Content-Language: en-US
From: Behzat Erte <berte@netbsd.org>
In-Reply-To: <20261216165710.GY3263933@bill-the-cat>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------tzpyk8QUqFoC0OtD40mnS99n"
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:36 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------tzpyk8QUqFoC0OtD40mnS99n
Content-Type: multipart/mixed; boundary="------------XpHhiVnFs667jqD7e8GwyRdD";
 protected-headers="v1"; hp="clear"
Message-ID: <8e4f14fb-c856-41ce-945e-b25e9149c95c@netbsd.org>
Date: Thu, 17 Dec 2026 08:59:20 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/6] Read and write BSD FFS filesystems
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
References: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
 <Hg7klQt4YjRk6ckH_3hPFEuNbxadoXOu-WRUUcsBVrUDcx8lxQKVcTMHL3i6lskn73wvcS72U4EE-8tDFR-6ww==@protonmail.internalid>
 <20261216165710.GY3263933@bill-the-cat>
Content-Language: en-US
From: Behzat Erte <berte@netbsd.org>
In-Reply-To: <20261216165710.GY3263933@bill-the-cat>

--------------XpHhiVnFs667jqD7e8GwyRdD
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTIvMTYvMjYgMTc6NTcsIFRvbSBSaW5pIHdyb3RlOg0KPiBPbiBTdW4sIERlYyAxMywg
MjAyNiBhdCAxMDoyMzozNVBNICswMTAwLCBCZWh6YXQgRXJ0ZSB3cm90ZToNCj4+DQo+PiBI
aSBldmVyeW9uZSwNCj4+DQo+PiBJIGZpcnN0IHBvc3RlZCBhbiBGRlMgcGF0Y2ggdG8gTmV0
QlNEIHBvcnQtYXJtIGluIEZlYnJ1YXJ5IDIwMTguDQo+PiBFaWdodCB5ZWFycyBsYXRlciwg
SSBmaW5hbGx5IGZvdW5kIHRpbWUgdG8gcmV2aXNpdCBpdCBhbmQgYWRkIHdyaXRlDQo+PiBz
dXBwb3J0Lg0KPiANCj4gSSdtIGdsYWQgdG8gc2VlIHRoaXMga2luZCBvZiBjb250cmlidXRp
b24sIHRoYW5rcyBmb3IgcG9zdGluZyBpdC4NCj4gDQo+PiBQYXRjaGVzIDEtMyBsZXQgVS1C
b290IGxvYWQgZmlsZXMgZGlyZWN0bHkgZnJvbSBOZXRCU0QgRkZTIGFuZA0KPj4gRnJlZUJT
RCBVRlMgcGFydGl0aW9ucy4gUGF0Y2hlcyA0LTYgYWRkIG9wdGlvbmFsIHN1cHBvcnQgZm9y
IGNyZWF0aW5nDQo+PiBhbmQgdXBkYXRpbmcgcmVndWxhciBmaWxlcy4gVGhlIHNlcmllcyBh
cHBsaWVzIHRvIG5leHQuIFRvIHRlc3QgZmlsZQ0KPj4gcG9zaXRpb25zIGFib3ZlIDQgR2lC
IG9uIEFSTXY3LCBwbGVhc2UgYWxzbyBhcHBseSB0aGUgc2VwYXJhdGUgcGF0Y2gNCj4+ICJm
czogS2VlcCA2NC1iaXQgZmlsZSBwb3NpdGlvbnMgYW5kIHNpemVzIG9uIDMyLWJpdCB0YXJn
ZXRzIi4NCj4+DQo+PiBUaGUgc2FuZGJveCB0ZXN0cyB1c2UgbWFrZWZzIGZvciBib3RoIGJ5
dGUgb3JkZXJzLiBUaGUgQ0kgaW1hZ2UNCj4+IG5lZWRzIGEgcmVidWlsZCB0byBwaWNrIHVw
IG1ha2VmcyBmcm9tIHRoZSBEb2NrZXJmaWxlIGNoYW5nZS4NCj4+DQo+PiBJIHRlc3RlZCBh
biBlYXJsaWVyIHZlcnNpb24gb24gYW4gT3JhbmdlIFBpIFplcm8uIEkgbG9hZGVkIEJPT1RB
Uk0uRUZJDQo+PiBmcm9tIHRoZSBOZXRCU0Qgcm9vdCBwYXJ0aXRpb24gYW5kIHJhbiAzMDcg
d3JpdGVzIG9uIGVhY2ggb2YgdGhyZWUNCj4+IHZvbHVtZXMgKEZGU3YxLCBGRlN2MiBhbmQg
RnJlZUJTRCBVRlMyIHdpdGggU1VKKS4gSSBhbHNvIGN1dCBwb3dlcg0KPj4gb25jZSBkdXJp
bmcgYSAzMiBNaUIgd3JpdGUgdG8gdGhlIFNVSiB2b2x1bWUuIE9uIGEgY29weSBvZiB0aGUg
Y2FyZCwNCj4+IEZyZWVCU0QgMTQuNCByZWNvdmVyZWQgdGhlIGZpcnN0IDIsMjI4LDIyNCBi
eXRlcyBvZiB0aGUgZmlsZS4gVGhlDQo+PiBleGlzdGluZyB0ZXN0IGZpbGVzIHJldGFpbmVk
IHRoZWlyIGhhc2hlcy4NCj4+DQo+PiBXb3VsZCB5b3Uga2VlcCB0aGUgRkZTIGNvbW1hbmRz
IGFsb25nc2lkZSB0aGUgZ2VuZXJpYyBjb21tYW5kcz8NCj4gDQo+IFllcywgdGhpcyBpcyBy
ZWFzb25hYmxlLg0KPiANCj4+IEknZCBhbHNvIGFwcHJlY2lhdGUgZmVlZGJhY2sgb24gdGhl
IFNVSiBoYW5kbGluZyBhbmQgdGhlIG9yZGVyIGluDQo+PiB3aGljaCB0aGUgZHJpdmVyIHJl
bGVhc2VzIGZyYWdtZW50cyB3aGVuIGEgZmlsZSBncm93cy4NCj4gDQo+IEknbSBub3Qgc3Vy
ZSBhbnlvbmUgZWxzZSBpcyByZWFsbHkgaW4gYSBwb3NpdGlvbiB0byBwcm92aWRlIGZlZWRi
YWNrDQo+IGhlcmUgaW4gdGhlIHByb2plY3QsIGFzIHRoYXQgc291bmRzIGxpa2UgYSBGRlMg
c3BlY2lmaWMga2luZCBvZg0KPiBxdWVzdGlvbi4gSWYgeW91J3ZlIGNvdmVyZWQgaXQgaW4g
dGVzdHMsIGFuZCB0aGUgdGVzdHMgcmVsaWFibHkgd29yaw0KPiB0aGF0J3MgYSBnb29kIHN0
YXJ0aW5nIHBvaW50Lg0KPiANCkhpIFRvbSwNCg0KVGhhbmtzIGZvciB0aGUgZmVlZGJhY2su
IEknbGwga2VlcCB0aGUgRkZTIGNvbW1hbmRzLg0KDQpUaGUgc2FuZGJveCB0ZXN0cyBjaGVj
ayBmaWxlIGNvbnRlbnRzIGFuZCBhbGxvY2F0aW9uIG1hcHMgYWZ0ZXINCmZyYWdtZW50IGdy
b3d0aC4gVGhleSBhbHNvIGNoZWNrIHRoYXQgd3JpdGVzIGFyZSByZWZ1c2VkIHdoZW4NCnVu
bGlua2VkIGlub2RlcyBhcmUgcGVuZGluZyBvbiBhIHZvbHVtZSB3aXRoIFNVSiBmbGFncyBz
ZXQuDQoNCkknbGwgaW5jbHVkZSBhIHNob3J0IHN1bW1hcnkgb2YgdGhlIHNlcGFyYXRlIEZy
ZWVCU0QgcmVjb3ZlcnkNCnRlc3RzIGluIHYyLCBpbmNsdWRpbmcgd2hpY2ggcmV2aXNpb24g
SSB0ZXN0ZWQgb24gdGhlIGJvYXJkLg0KDQpUaGFua3MsDQpCZWh6YXQNCg0KLS0gDQpDaGVl
cnMgLyBWaWVsZSBHcsO8w59lIC8gRXNlbmxpa2xlcg0KQmVoemF0DQpBZHVuIFRvcmlkYXMN
Cg==

--------------XpHhiVnFs667jqD7e8GwyRdD--

--------------tzpyk8QUqFoC0OtD40mnS99n
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJPBAEBCAA5FiEECp6Ufbvv2bvn+8e2UZVYIrvCSM4FAmsjllgbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEFGVWCK7wkjO8ggQAMbvHfeVcJX8+MQqWJqB
HcuonpuV+3JxIIrzqO9Oe+BGJMPmmjzZL3HmhTrBEpdd7d28gxz3VAjGviQLDDXb
pN6DHkKn4Xb8bCVb1dUDsQntpElsXeaPSs5kFO5geGecYbyB2l8TMOeccsg3s82c
IF5BTdRde6mRf5nNEw9lGCMl5Q+vq5gV3J4MaTtcph3crnW6f9K2KbXigTsYSEnT
TA77YINWbD6JjbgUL/dSnVhl7K8VwtRPClTaU6zI3wlBVGhzXZ00mVMIDzqpPSte
NHRVH7jkdBoENMuLgaIEvdyhQfyjnPSW8WxjztFissD5QlPQp8E3MEmu71eWbmi0
c0pAHdN8ZAjNW8j6S6/LFvbSXB/wf77GgySYU3kzBfsr1rVywXnyPLQBsmIB7vEX
ST1i4cJET2af14s9664rkCfdglAKLju42bG7kr4QwDg+xqETzZK/gi0XI9amvflo
D3MDT3QIyk0mKuU8SnMxRhKzmyV8RHUR2SA2RI4At4X+mJ3l5otOpAvJPzLCD6ae
6fAKADnUaF9xleONCRbvTLnX6D2AZ43ZCqQ5N1RTfCAZp0iH7IvYUlRXt6VFezth
o1uhrzw+M9nBGfMz3PeH5bGhYOIs5D2CGX40JmHAxi2qrIIPQdhj+OeMIiocoDBR
vp9TTNfJinbw1T7zrd8QMCgM
=PlIX
-----END PGP SIGNATURE-----

--------------tzpyk8QUqFoC0OtD40mnS99n--
