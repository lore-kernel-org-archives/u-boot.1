Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE44E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LYNkwt2C;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=LhEXOUX/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AC8FF82231;
	Thu, 17 Dec 2026 13:32:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bE9Ba4eCshrb; Thu, 17 Dec 2026 13:32:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E89EE8223B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514370;
	b=BzjRoKKvXcJOXp2hxl3ENJiVmpk2KjhUeqGlOGlvME7fw1vDhjvVSKK7x/a80S2ntkEd
	 9vKcJXP/x3Lh+xzZQlElPPKQS68WlcqXmo8T091yINpFfAJ3I3/+9Ef8E4WdHcYtDQeuW
	 Zma11dVA8pEweQIpqAndVH1LlnAEXmbYDPiDS82JLc8n9gy2RwJUu0o14gKFPW5/G73yt
	 dWpj7M7IfTzlFXdKlMh7zosp3dS5QnyW5o3QoJoMCeY3dX40X7bAe1mNgS44Jip+tdHuM
	 0NYZBz1dIuLsIJ49e0fMzEEKxNphpRAY21auPKleA9tm9FnhfxKOfLf9WrKU2wiXx5g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514370;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Message-ID:
	 DKIM-Signature:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 From:Content-Language:In-Reply-To:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=V5+mdh1pMs7Ht80kCIqFXi7TTLSq+asA26mV/LWadOY=;
	b=frPjUl7I7P/et4VdqYgDhQtkz7xcxn99FfqFVpahWeLuv4RxYckpDkNPzGIQtp8tHfGc
	 EY9WtRMaHMrnFNI5NG3qg9AQuKyckAqXbYcvo01K6zlTCmc7r0APRTrnsTRxRjvnu3bIg
	 JpNzI6C5ASIOj3nHzsIPNpRdrwwJgC4KZ8x9dAmfz028I2YajVV5qcav+RyCVQH+bWDch
	 KN4QksKQXAkstmxxwPMZMP4vnoLsez1Y9P+pnJfrqr00d14+xDibvmEFntPk9DFeya3oI
	 003BidRa1NVyo41eVZNE/JST/KBeszl2SspBVpwTZS8IqzdUsD4SdpWDai/RXIBAARw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=netbsd.org;
	dkim=pass header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b="LhEXOUX/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514370;
	bh=V5+mdh1pMs7Ht80kCIqFXi7TTLSq+asA26mV/LWadOY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LYNkwt2CKaRFkUKnfPp6YtzygrpOhIAJao7dXli4PccB3MCvys8PdTRsFKcLwFk6H
	 CsR0fUbftGB0nLCIgIxdZjGcevZ/5Z4VNlgKiZJiuQ2/Qx01wtnP0avN8o2jvXixer
	 XsDCZHag0v3dStSi/RxS8P+RJK8RDq4lHVwtZVoqBMoqg/0MY/Qo7jIoPb0hbZp2Ki
	 a53Rn6RJdQ4+6Kb24fOEnEjIS8lFzXiA/AP5A3VgtnxOlx7TNZ5bOsb1DTf5bf2rdI
	 l2hsu/eaXlTmkZBvMZsMIHuWQhnQDaLdSlKflxYO+kPyNAvvQOJWH3ncAymecG8Zel
	 SZtX3J6xOzZdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E89EE8223B;
	Thu, 17 Dec 2026 13:32:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 730C0F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:00:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6532F820C3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:00:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id clLgiDQ4SvJy for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:00:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0414681FD2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=LhEXOUX/
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0414681FD2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:00:36 +0000 (UTC)
Message-ID: <318df02e-f50e-4e42-960e-66480d9fb81e@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797494436;
 bh=V5+mdh1pMs7Ht80kCIqFXi7TTLSq+asA26mV/LWadOY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=LhEXOUX/1SITMkxfaNikmqL8Gd/lsaPxN1tplvHDV7emMxeHYyIzGTcpAI1T6rIyo
 lk3MG073JckFMho8CiO0Y9HIbC1EMPOg7F+QkZ0gFWjnXi6ihM4jhSlcYUHvLnpIaJ
 lv4K/It2HwXzqU8Mgm6u6N9nGPKwI9fB79KU8Z2w=
Date: Thu, 17 Dec 2026 09:00:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 1/6] fs: ffs: Add read support for BSD FFS
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
References: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
 <20261213-bsd-ffs-v1-1-13c5c8d1240c@netbsd.org>
 <t8tiHgVD1vMbSoJjGdNK3rcphqDAd10u5ZopFFvn9gO2gMlogXM_GtXtPiWicY7Gpd_1dFgYKhOAsv3z9ssfbQ==@protonmail.internalid>
 <20261216165717.GZ3263933@bill-the-cat>
From: Behzat Erte <berte@netbsd.org>
Content-Language: en-US
In-Reply-To: <20261216165717.GZ3263933@bill-the-cat>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------RDyrJhb0rZOLLPFhniZY7obM"
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------RDyrJhb0rZOLLPFhniZY7obM
Content-Type: multipart/mixed; boundary="------------Hl9AEed65X5Lkl6ICnvw368L";
 protected-headers="v1"; hp="clear"
Message-ID: <318df02e-f50e-4e42-960e-66480d9fb81e@netbsd.org>
Date: Thu, 17 Dec 2026 09:00:30 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 1/6] fs: ffs: Add read support for BSD FFS
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
References: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
 <20261213-bsd-ffs-v1-1-13c5c8d1240c@netbsd.org>
 <t8tiHgVD1vMbSoJjGdNK3rcphqDAd10u5ZopFFvn9gO2gMlogXM_GtXtPiWicY7Gpd_1dFgYKhOAsv3z9ssfbQ==@protonmail.internalid>
 <20261216165717.GZ3263933@bill-the-cat>
From: Behzat Erte <berte@netbsd.org>
Content-Language: en-US
In-Reply-To: <20261216165717.GZ3263933@bill-the-cat>

--------------Hl9AEed65X5Lkl6ICnvw368L
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTIvMTYvMjYgMTc6NTcsIFRvbSBSaW5pIHdyb3RlOg0KPiBPbiBTdW4sIERlYyAxMywg
MjAyNiBhdCAxMDoyMzozNlBNICswMTAwLCBCZWh6YXQgRXJ0ZSB3cm90ZToNCj4gDQo+PiBM
b2FkIGtlcm5lbHMgYW5kIEVGSSBsb2FkZXJzIGRpcmVjdGx5IGZyb20gTmV0QlNEIEZGUyBh
bmQgRnJlZUJTRA0KPj4gVUZTIHBhcnRpdGlvbnMgc28gYm9vdCBmaWxlcyBuZWVkIG5vdCBi
ZSBjb3BpZWQgdG8gYSBzZXBhcmF0ZSB2b2x1bWUuDQo+PiBVc2UgdGhlIHN1cGVyYmxvY2sg
bWFnaWMgdG8gc2VsZWN0IHRoZSBpbm9kZSBsYXlvdXQgYW5kIGJ5dGUgb3JkZXIuDQo+Pg0K
Pj4gVGhpcyByZXZpc2l0cyB0aGUgTmV0QlNEIHUtYm9vdC1mZnMgcHJvamVjdCBkaXNjdXNz
ZWQgb24gcG9ydC1hcm0NCj4+IG9uIDIzIEZlYnJ1YXJ5IDIwMTggKG1zZzAwNDY1MCkuDQo+
Pg0KPj4gU2lnbmVkLW9mZi1ieTogQmVoemF0IEVydGUgPGJlcnRlQG5ldGJzZC5vcmc+DQo+
IFtzbmlwXQ0KPj4gKyNkZWZpbmUgVUZTMV9NQUdJQwkweDAxMTk1NA0KPj4gKyNkZWZpbmUg
VUZTMl9NQUdJQwkweDE5NTQwMTE5DQo+PiArI2RlZmluZSBVRlMyRUFfTUFHSUMJMHgxOTAx
MjAzOA0KPj4gKyNkZWZpbmUgVUZTX1JPT1RfSU5PCTINCj4+ICsjZGVmaW5lIFVGU19ORElS
RUNUCTEyDQo+PiArI2RlZmluZSBVRlNfTklORElSRUNUCTMNCj4+ICsjZGVmaW5lIFVGU19E
SVJCTEtTSVoJNTEyDQo+PiArI2RlZmluZSBVRlNfUEFUSF9NQVgJMTAyNA0KPj4gKyNkZWZp
bmUgVUZTX01BWFNZTUxJTktTCTgNCj4+ICsjZGVmaW5lIFVGU19JT19CVUZTSVpFCTY1NTM2
DQo+PiArI2RlZmluZSBVRlNfRkxBR1NfVVBEQVRFRCAweDgwDQo+IA0KPiBJdCdzIGdvb2Qg
dG8gZG9jdW1lbnQgbWFnaWMgbnVtYmVycywgYW5kIHNvOg0KPiANCj4gW3NuaXBdDQo+PiAr
CQltb3VudC5pbm9kZV9zaXplID0gbW91bnQudjIgPyAyNTYgOiAxMjg7DQo+PiArCQltb3Vu
dC5wdHJfc2l6ZSA9IG1vdW50LnYyID8gOCA6IDQ7DQo+IA0KPiBUaGVyZSdzIGEgZmV3IG1v
cmUgcGxhY2VzIGluIHRoZSBjb2RlIHdoZXJlIHRoZXJlJ3MgbnVtYmVycyB0aGF0IHNob3Vs
ZA0KPiBiZSBkZWZpbmVkLCBvciBpZiB0aGV5J3JlIGEgc2l6ZSwgU1pfLi4uIHVzZWQgaW5z
dGVhZC4NCj4gDQoNCg0KSSdsbCBnbyB0aHJvdWdoIGJvdGggdGhlIHJlYWQgYW5kIHdyaXRl
IHBhdGhzIGFuZCB1c2UgbmFtZWQNCmNvbnN0YW50cyBmb3Igb24tZGlzayBvZmZzZXRzLCBT
Wl8qIGZvciBzaXplcyBhbmQgc2l6ZW9mKCkgZm9yDQp0aGUgYmxvY2sgcG9pbnRlciB3aWR0
aHMuDQoNClRoYW5rcywNCkJlaHphdA0KDQotLSANCkNoZWVycyAvIFZpZWxlIEdyw7zDn2Ug
LyBFc2VubGlrbGVyDQpCZWh6YXQNCkFkdW4gVG9yaWRhcw0K

--------------Hl9AEed65X5Lkl6ICnvw368L--

--------------RDyrJhb0rZOLLPFhniZY7obM
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJPBAEBCAA5FiEECp6Ufbvv2bvn+8e2UZVYIrvCSM4FAmsjlp4bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEFGVWCK7wkjOJxIQAMdz5hRMMyIoeLOED8dN
YWATHTU+jWs8GXsNQwDvwUdK+yNGpYxmZMcRr4Rf2BkB96LIbuAn6iW8W3yDzbED
Eqbdxy0zCwrml3sqEuqlSug/u2oDpX2oJ/zikbGeN6TjHg5AEiYZGhyHYs20VDTN
QVcFTT/ha9uozPRF+w58Se3p4xSHEoM5v3kkiOi/DZhso0t73/EbecX6/iCRjerY
dauuNjDyDIDzbwT4BskPiYPAYlQixv9H111bv70BBosp0GqcDqdfshJmrGRCXVOZ
rWLf9WNWi8TflgYK7cOZYL9HL2I4gP9MDZ1VskCactgn/xRR49XXstymYzn/Twtl
q2i3t7bPUDy8m5NbsmvaNZbc1e+OoKOno39JOaSLr5Qlx8SE3Uh0r915tGyoAQ5Y
yQmKWW0lljejB7NwcC3nADST4H64c+33+JTHMabc3aMvj3/dHeQLFgYHHn8AMItQ
+NXuK0dCzGEVGjeaT3pnNMqa/us7Pht4GmswOhP4BOIH670WD0SDNFSzRPM6KoRS
BxpXEqigRiZUNA9bNwJAIH0O8ul9vgoe+UNGBAgn0Ga6li8U+eQAv5zTKBi81Dee
LKbX9Sty4AmxaI8nnjtwehxvmqBycGnTujwG7y+yKJW/s25u8/XkNvLhILyFAKKj
3V5OPL4DavPH9WzF883zoVzW
=Ls/u
-----END PGP SIGNATURE-----

--------------RDyrJhb0rZOLLPFhniZY7obM--
