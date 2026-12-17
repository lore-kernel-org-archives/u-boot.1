Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F398606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 15:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=myUsOlZD;
	dkim=pass (1024-bit key, unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=Y5dXS8JW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5A7F54111A;
	Thu, 17 Dec 2026 15:50:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pjbvX35dcFqh; Thu, 17 Dec 2026 15:50:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A882E41131
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797522653;
	b=c/nYnV8sS5JbjUsHq8Z3ujN141J7JXqVVE36LIUppBsJ7XmM/FFhT7VS9QPv4ToX1e+B
	 5OXxp5hacW6Rt/vU13BH9Pjun8ddyPBCZ2hPE1e+l3eJUfQwSgqQy0NhShyGWQYa3USC1
	 Ip7ToI/aYDdpefH7q8C4jSiq4Zf8Ia+w7gT/d5WRqwas/sIzwKjfe/zdZHDxTnwmWEjmw
	 MI9DHxne7kS8gp9xumqlp4iWmaFguPaCdzqqdqsfnDB1pjZGRq7nRG8JT25HD2ndmmhLK
	 GG474uU6v0jeTYuQqilIlMeu9kp0Ct9mHjzUymIYOxDtr88bb02wikSW2YR8Bg8caew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797522653;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Message-ID:
	 DKIM-Signature:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=r7TXf6/f7K6ldysbbEbxB6CO6tAYKicUL4FCCYgKJBo=;
	b=OybcR3thVOKpu1qIwdV3sdGQcOHDvV5z39olx4n7x0Prb8SKL8dWKjtiOVPS1Ybfw4W+
	 xTGvrDZEaRYrgTqdNbnHGJvoNpbRZVoUCueywol9unG0FGHiJHwOvOT7p7Q7uTSuNgu71
	 kczyMFjAwUxb4Lz7iMk5dTJtdTLbESm8Ph6JYoUA6D0CjnZswhSWnJWXvv9wJwkgY3V2l
	 I5XWLBVHhZ9Aym2MBtHrWp6/4px1YdSUbn52N33m94cwZt9InLbWFkdcIHY21tcxDoyvr
	 z3aJ2fPEaKQWOgzq0D5gFhJuBeo9BCBtjRT9ytrEKRi96NYauUaCd1/1Qtr+oScZObQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797522653;
	bh=r7TXf6/f7K6ldysbbEbxB6CO6tAYKicUL4FCCYgKJBo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=myUsOlZDVY2lbwTGqvp1rumKSBP08i1QEe7PDux8AaPmF/6qXiKxk8itaspjrsJTf
	 61MHoGO0XrLJi1yK+q5Wof5O1ILkvXzttJXKCu/teGfESz4C6q8l63fiKRuPrQXBCC
	 yjfRgUOhpsO/biYFcwx4jfCFp92SjZPlpktTzxxIy4XRj0JRVFVCsEmzHibEs2HkRb
	 Ugvk4GVQmS6jOBUhdM8LRcWdggzkL6bxUeNgP6YdT8dU7Ggss0R+4xlrGmuv+nelt8
	 +c2NUnfvnzjpIXKOdp2jaFaJstDtweEbpklhOalbVbqR6Aa1IQdrYu6IZF/VCagHcl
	 xMA4MWeyT23Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A882E41131;
	Thu, 17 Dec 2026 15:50:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 530F5E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:46:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 38AF740149
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:46:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rLC_E4cAazn7 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 15:46:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C9B0640098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=Y5dXS8JW
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C9B0640098
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 15:46:30 +0000 (UTC)
Message-ID: <dbc3fe5a-163c-4735-a0b1-847624e99951@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797522390;
 bh=r7TXf6/f7K6ldysbbEbxB6CO6tAYKicUL4FCCYgKJBo=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=Y5dXS8JW/Cl2OeoPVAo1TeMa5vhBESuy0j9OhezIwnAn57ARPyKsUWnlQ5WzTT9A/
 ugRRzEVSopcAGjsSYvhjjTTd24i5rx6/FaHi9WEa5/O0Z+6EEf+nGCVs9pMZQKsvod
 ZvW0gzyEb6YCnODTdpUVr+XgoYpPKjMkIeqkgVjI=
Date: Thu, 17 Dec 2026 16:46:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 3/6] test: Exercise FFS reads on sandbox
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
References: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
 <20261213-bsd-ffs-v1-3-13c5c8d1240c@netbsd.org>
 <D5OpLtiriPLpRxzM9MYotjNHxvgPAlOacnrX2dpofh7A4O8VcTpI6wWRzzzTn0nsywKx0UK0j6BZ9UT8PtQlBA==@protonmail.internalid>
 <20261216165722.GA3263933@bill-the-cat>
 <6a8dd971-c2aa-4a04-a090-b3b349a61622@netbsd.org>
 <KR0BCpK5kdrL4Rvlrjd-HR3Y522dpMlD3Vir6JCZ9LnRGetUCP5Km2hHcFylEVH4hfrQ2KgOV3cwXYY6uhGduQ==@protonmail.internalid>
 <20261217152015.GE3263933@bill-the-cat>
Content-Language: en-US
From: Behzat Erte <berte@netbsd.org>
In-Reply-To: <20261217152015.GE3263933@bill-the-cat>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------ETWwkcZ7AFbZEzPxRxOPm8dJ"
X-Mailman-Approved-At: Thu, 17 Dec 2026 15:50:52 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------ETWwkcZ7AFbZEzPxRxOPm8dJ
Content-Type: multipart/mixed; boundary="------------WVh6OAfFB5QkABR2z0bI884u";
 protected-headers="v1"; hp="clear"
Message-ID: <dbc3fe5a-163c-4735-a0b1-847624e99951@netbsd.org>
Date: Thu, 17 Dec 2026 16:46:22 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 3/6] test: Exercise FFS reads on sandbox
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
References: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
 <20261213-bsd-ffs-v1-3-13c5c8d1240c@netbsd.org>
 <D5OpLtiriPLpRxzM9MYotjNHxvgPAlOacnrX2dpofh7A4O8VcTpI6wWRzzzTn0nsywKx0UK0j6BZ9UT8PtQlBA==@protonmail.internalid>
 <20261216165722.GA3263933@bill-the-cat>
 <6a8dd971-c2aa-4a04-a090-b3b349a61622@netbsd.org>
 <KR0BCpK5kdrL4Rvlrjd-HR3Y522dpMlD3Vir6JCZ9LnRGetUCP5Km2hHcFylEVH4hfrQ2KgOV3cwXYY6uhGduQ==@protonmail.internalid>
 <20261217152015.GE3263933@bill-the-cat>
Content-Language: en-US
From: Behzat Erte <berte@netbsd.org>
In-Reply-To: <20261217152015.GE3263933@bill-the-cat>

--------------WVh6OAfFB5QkABR2z0bI884u
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTIvMTcvMjYgMTY6MjAsIFRvbSBSaW5pIHdyb3RlOg0KPiBPbiBUaHUsIERlYyAxNywg
MjAyNiBhdCAwOTowMToxOUFNICswMTAwLCBCZWh6YXQgRXJ0ZSB3cm90ZToNCj4+IE9uIDEy
LzE2LzI2IDE3OjU3LCBUb20gUmluaSB3cm90ZToNCj4+PiBPbiBTdW4sIERlYyAxMywgMjAy
NiBhdCAxMDoyMzozOFBNICswMTAwLCBCZWh6YXQgRXJ0ZSB3cm90ZToNCj4+Pg0KPj4+PiBV
c2UgYSBub24temVybyBwYXJ0aXRpb24gb2Zmc2V0IHRvIGNhdGNoIGRpc2stcmVsYXRpdmUg
cmVhZHMuDQo+Pj4+IENoZWNrIGJvdGggYnl0ZSBvcmRlcnMgYW5kIGEgcmVhZCBjcm9zc2lu
ZyB0aGUgZGlyZWN0IGJsb2NrIGJvdW5kYXJ5Lg0KPj4+Pg0KPj4+PiBFbmFibGUgQ01EX0ZG
UyBpbiBzYW5kYm94IGFuZCBpbnN0YWxsIG1ha2VmcyBpbiB0aGUgQ0kgaW1hZ2Ugc28NCj4+
Pj4gcHl0ZXN0IGNhbiBidWlsZCB0aGUgdGVzdCB2b2x1bWVzIGluc3RlYWQgb2Ygc2tpcHBp
bmcgdGhlIHRlc3RzLg0KPj4+Pg0KPj4+PiBTaWduZWQtb2ZmLWJ5OiBCZWh6YXQgRXJ0ZSA8
YmVydGVAbmV0YnNkLm9yZz4NCj4+Pj4gLS0tDQo+Pj4+ICAgIE1BSU5UQUlORVJTICAgICAg
ICAgICAgICAgfCAgMSArDQo+Pj4+ICAgIGNvbmZpZ3Mvc2FuZGJveF9kZWZjb25maWcgfCAg
MSArDQo+Pj4+ICAgIHRlc3QvcHkvdGVzdHMvdGVzdF9mZnMucHkgfCA4MyArKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKw0KPj4+PiAgICB0b29scy9k
b2NrZXIvRG9ja2VyZmlsZSAgIHwgIDEgKw0KPj4+PiAgICA0IGZpbGVzIGNoYW5nZWQsIDg2
IGluc2VydGlvbnMoKykNCj4+Pg0KPj4+IENhbiB3ZSBpbnRlZ3JhdGUgd2l0aCB0ZXN0L3B5
L3Rlc3RzL2ZzX2hlbHBlci5weSBhbmQgdGhlbg0KPj4+IHRlc3QvcHkvdGVzdHMvdGVzdF9m
cy8gYXMgd2VsbCBwbGVhc2U/DQo+Pj4NCj4+DQo+PiBTdXJlLCBJJ2xsIGFkZCBGRlMgaW1h
Z2UgY3JlYXRpb24gdG8gZnNfaGVscGVyLnB5IGFuZCBtb3ZlIHRoZQ0KPj4gcmVhZCBhbmQg
d3JpdGUgdGVzdHMgdW5kZXIgdGVzdF9mcy8gZm9yIHYyLg0KPiANCj4gVGhhbmtzLiBUaGF0
IHNob3VsZCBhbHNvIGxldCB1cyBtYWtlIHVzZSBvZiBhIGJ1bmNoIG9mIGV4aXN0aW5nDQo+
IGZpbGVzeXN0ZW0gdGVzdHMgZm9yIGNvbW1vbiBmZWF0dXJlcy4NCj4gDQpIaSBUb20sDQoN
Ckdvb2QgcG9pbnQuIEknbGwgbG9vayBpbnRvIHJldXNpbmcgdGhlIGV4aXN0aW5nIGJhc2lj
IGFuZA0Kc3ltbGluayB0ZXN0cyBmb3IgRkZTIGFzIHdlbGwuDQoNClRoYW5rcywNCkJlaHph
dA0KDQotLSANCkNoZWVycyAvIFZpZWxlIEdyw7zDn2UgLyBFc2VubGlrbGVyDQpCZWh6YXQN
CkFkdW4gVG9yaWRhcw0K

--------------WVh6OAfFB5QkABR2z0bI884u--

--------------ETWwkcZ7AFbZEzPxRxOPm8dJ
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJPBAEBCAA5FiEECp6Ufbvv2bvn+8e2UZVYIrvCSM4FAmskA84bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEFGVWCK7wkjO0isP/RmEc3R+B1UyF5VYjqj2
SEmEdt0XBWue/i5c4q05tBR225mUUG+OZ9QuTuxBleRN6+RacOt16ku2CzE2cucV
NCNRtMAFn9j4aLaHoVeHFykm6DSVmQByYuJosbmWzOjHlLnQAywcb9woUUHyxg3+
fvDKTxMgPpTctaftKqO2b80agO4FXDOdiL4/kNFn0mzwHOKIAExnZBSinzkHHaMW
1OtvcaIvGKAtGGZ7/yWzrigVEStfDtWfGD24pT73yKoM1t4eVf6s3ADqEgoW4aDT
lkxoLv2vk83PuS+trU7WCw0y0+A6Mr6zHad3JpPWXgBtD0mtQ8i10HfhIsJcmRZh
s5Sn5VUDlotlEC3JWtcD6LL2jcKBU2datigD92ZzArz2bA4J5RfdUpfAmcz6g6xU
5R//Dl1iDk6ArAypzmSYGqUpmUt/a1sDDXqhvuvz/rGYcSSBLI0WUlywBvTzoc1v
KL/OXtgpSPaAqlL18Qp/frWhHAohH6UVxeJRYjeMd6CRsSHxndWmlIYxghNdOFS2
Lx+0dMpUqc/be/IuyccnBbJgkg5JPYS88POlLFigJqHLxYbJ2Ocj6qNXOrMwzwLK
jL4cMfnO5EqozMK+lHcTTFuBZNB2gC55gFUYFyU6Jjb2FZenWskFcWx9TpZ1/SQp
Qt5WHN8RKoOlVfC6jwbJ01U6
=fwzK
-----END PGP SIGNATURE-----

--------------ETWwkcZ7AFbZEzPxRxOPm8dJ--
