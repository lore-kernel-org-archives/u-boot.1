Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64108606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kQZW0qfj;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=e7KSTlOJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D3EF410D6;
	Thu, 17 Dec 2026 13:32:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B2AUUbAJ5lT0; Thu, 17 Dec 2026 13:32:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6718A41113
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514371;
	b=P4TvpUs+bexnW7VVm2BWBP27XA46/yw2CdiBXcMcCrlJp7EY9Gl3fyjOqUKUkhzA2HXy
	 KrASvICpIIM+6WPMPjYjDVopNNtzBkxYeQTxNZq/J7TXsh7e/rMhk5xTig0JThM2DNuKU
	 mDUDRuDLQnhI+QGJjecMtrC5kbAMV5jl4IJ6h5+y4SZPuAYEeKM2joGmGetiBX+f+ldMp
	 zuZeqIy+Rsx4CI/fGhvVloaVA0PI56R57Hk3wQR8Yn8FkMH3HsJW8Pl7ipegNUq8VvPjJ
	 5R4eMttqd8o+L60PVLlzA7ejLjlzkR2UZtpxDjVQ+ODyeLj4xH+0DuP22wrQGVowSXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514371;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Message-ID:
	 DKIM-Signature:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 From:Content-Language:In-Reply-To:Content-Type:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=TFE4VgVfOduwhoLmzXWPA8l7xA+EoviU4wVwOSQ+HMo=;
	b=MweYWoEWv+fQ5MJlOT5RwPkj7Eo60+Y+S29Cif3YdAs2KlqQgN3OrZBbhCWlUkXOzhV4
	 Po2JT1YMKzzx/nL9eiDc1kwkI+XVXAReImY7U+RXF/GwklTteE2As8PxrlxFjWgEq/sxw
	 goGQMFbb1pmYr/n7GNECSYFsnYSDwlSDtxFKxyrYaStz/541EE8/NvzpgEfFp6kIFuWJ4
	 1BoGbzNF9YSzwnlJH0cYBiuiB45GID/hgsCpiW7QktBxokUgazoKmVlepg/BrN/WJ3d+o
	 a1UOWHIS4S7A9EvAT79CrwxDfVX7a4iNQh+Yh4dtvaGIsO8xSc/pTAK+UfUmMOeJAzw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514371;
	bh=TFE4VgVfOduwhoLmzXWPA8l7xA+EoviU4wVwOSQ+HMo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kQZW0qfjyt4XtrHwf+Aqj6DtSi/L8vhV8T7WHvSq2TPvZwVdvsKJQR0U6gkfG0+ch
	 6fiu27tIXDj2W5yCOEsPQilH8Hs8o7iLibT0bF0O14GoTHaSZLeypWDXvQyjUzglah
	 WCBcZIoYQD6kC499tvJfT/hmpdbbscrV3eeIk2P1d0wYYN47gkxoW/5zx44xJeLjDF
	 1E5kw0OgrReV+P0VsxGhFiGRvCaSE8ZkjutOTdMOKd+UIVIRbxhRCNALEQ0iV/Ld5x
	 eu6Z0+9B1aEnRAvnlJiGTNw2zYZEGz/JG/aBCjtN9E2WF4aUfBzF8TSPpxUl6r4byZ
	 g2TcwZkFNvN1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6718A41113;
	Thu, 17 Dec 2026 13:32:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D34091A6
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:01:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B8C93401C9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:01:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pQREWF0rMJY7 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:01:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C6E3D400BA
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256
 header.s=20240131 header.b=e7KSTlOJ
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C6E3D400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:01:28 +0000 (UTC)
Message-ID: <6a8dd971-c2aa-4a04-a090-b3b349a61622@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797494488;
 bh=TFE4VgVfOduwhoLmzXWPA8l7xA+EoviU4wVwOSQ+HMo=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=e7KSTlOJ8K5e5Iau+tcbr2sSm6xkAPXY01PoD71NQtYtaYYi8cqy7c1YtvqL8RJKE
 cFNAS8GYTIhJyphbH0hgySgbRXgQ+4KvW9Zt0ZpEzqv6fCIGbmIIJgv25CQVBVR2zr
 0X8VcBTq3jOkbA54HHkFC23O39Np8Fb9h5CqM8P8=
Date: Thu, 17 Dec 2026 09:01:19 +0100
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
From: Behzat Erte <berte@netbsd.org>
Content-Language: en-US
In-Reply-To: <20261216165722.GA3263933@bill-the-cat>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------QYTCHj7ThqmYPUR7x1X1d0Z2"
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------QYTCHj7ThqmYPUR7x1X1d0Z2
Content-Type: multipart/mixed; boundary="------------fpJcOJunKR0YAb8PbanglM9X";
 protected-headers="v1"; hp="clear"
Message-ID: <6a8dd971-c2aa-4a04-a090-b3b349a61622@netbsd.org>
Date: Thu, 17 Dec 2026 09:01:19 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 3/6] test: Exercise FFS reads on sandbox
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
References: <20261213-bsd-ffs-v1-0-13c5c8d1240c@netbsd.org>
 <20261213-bsd-ffs-v1-3-13c5c8d1240c@netbsd.org>
 <D5OpLtiriPLpRxzM9MYotjNHxvgPAlOacnrX2dpofh7A4O8VcTpI6wWRzzzTn0nsywKx0UK0j6BZ9UT8PtQlBA==@protonmail.internalid>
 <20261216165722.GA3263933@bill-the-cat>
From: Behzat Erte <berte@netbsd.org>
Content-Language: en-US
In-Reply-To: <20261216165722.GA3263933@bill-the-cat>

--------------fpJcOJunKR0YAb8PbanglM9X
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTIvMTYvMjYgMTc6NTcsIFRvbSBSaW5pIHdyb3RlOg0KPiBPbiBTdW4sIERlYyAxMywg
MjAyNiBhdCAxMDoyMzozOFBNICswMTAwLCBCZWh6YXQgRXJ0ZSB3cm90ZToNCj4gDQo+PiBV
c2UgYSBub24temVybyBwYXJ0aXRpb24gb2Zmc2V0IHRvIGNhdGNoIGRpc2stcmVsYXRpdmUg
cmVhZHMuDQo+PiBDaGVjayBib3RoIGJ5dGUgb3JkZXJzIGFuZCBhIHJlYWQgY3Jvc3Npbmcg
dGhlIGRpcmVjdCBibG9jayBib3VuZGFyeS4NCj4+DQo+PiBFbmFibGUgQ01EX0ZGUyBpbiBz
YW5kYm94IGFuZCBpbnN0YWxsIG1ha2VmcyBpbiB0aGUgQ0kgaW1hZ2Ugc28NCj4+IHB5dGVz
dCBjYW4gYnVpbGQgdGhlIHRlc3Qgdm9sdW1lcyBpbnN0ZWFkIG9mIHNraXBwaW5nIHRoZSB0
ZXN0cy4NCj4+DQo+PiBTaWduZWQtb2ZmLWJ5OiBCZWh6YXQgRXJ0ZSA8YmVydGVAbmV0YnNk
Lm9yZz4NCj4+IC0tLQ0KPj4gICBNQUlOVEFJTkVSUyAgICAgICAgICAgICAgIHwgIDEgKw0K
Pj4gICBjb25maWdzL3NhbmRib3hfZGVmY29uZmlnIHwgIDEgKw0KPj4gICB0ZXN0L3B5L3Rl
c3RzL3Rlc3RfZmZzLnB5IHwgODMgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysNCj4+ICAgdG9vbHMvZG9ja2VyL0RvY2tlcmZpbGUgICB8ICAxICsN
Cj4+ICAgNCBmaWxlcyBjaGFuZ2VkLCA4NiBpbnNlcnRpb25zKCspDQo+IA0KPiBDYW4gd2Ug
aW50ZWdyYXRlIHdpdGggdGVzdC9weS90ZXN0cy9mc19oZWxwZXIucHkgYW5kIHRoZW4NCj4g
dGVzdC9weS90ZXN0cy90ZXN0X2ZzLyBhcyB3ZWxsIHBsZWFzZT8NCj4gDQoNClN1cmUsIEkn
bGwgYWRkIEZGUyBpbWFnZSBjcmVhdGlvbiB0byBmc19oZWxwZXIucHkgYW5kIG1vdmUgdGhl
DQpyZWFkIGFuZCB3cml0ZSB0ZXN0cyB1bmRlciB0ZXN0X2ZzLyBmb3IgdjIuDQoNClRoYW5r
cywNCkJlaHphdA0KDQotLSANCkNoZWVycyAvIFZpZWxlIEdyw7zDn2UgLyBFc2VubGlrbGVy
DQpCZWh6YXQNCkFkdW4gVG9yaWRhcw0K

--------------fpJcOJunKR0YAb8PbanglM9X--

--------------QYTCHj7ThqmYPUR7x1X1d0Z2
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJPBAEBCAA5FiEECp6Ufbvv2bvn+8e2UZVYIrvCSM4FAmsjls8bFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEFGVWCK7wkjO0J4P+gOJLWwXKkFWoWDPVJQo
5KZaK1oSXgIcEWnc1hL2+vJIowjUbHIfL54UAR5s4W1Hy6FE9rK3I0VhY/yDNBcs
ZADp5F5PjGEEbkpXHUJuRynwND57t6MYn7FMPDShdXA6OYiz2NNJRbxvGW6op3Ol
VwENJ4PkULIuu5npB2JNisFtdfmMVyix1TcGasV2OzsrhQJJwvGfgqmXrAekabUg
BAHq9bk6qsA8G7OPMNib+sRki7wzzJoSmyWdrWY/a0NUYNz7QT9fbwxCq7OZfWXq
EI/HBnqCfgo2uOzfv1WxFYt3CX8DK9JrfK7og4rntdIpeC6XMJyZmOiEG9reTZic
DuoYeAMSmn+lvrFUb98iBosM3QgansPT2bR8UxUSwKn0/MXhMoZQ43cxwShTGFjT
j6Agjwe9bU6LbVZZDmGikwnudncuFzkz/M/tZY/YjFZ7KrDi5Ew3YQ1IcV4WIiFM
/JcOWCTLcTlJoYGZfv3j8LdnmMy/nY9x3Mh15wFcH+2b1PAjG50O9IjMa07C5hIy
oBNfYEdZo1AsztQB+jAeZpsW8Z+LRca7kp6MG9MsG1L84GD6UdtksZ/+rz3aEE83
GuA1Z3yY9zTTEUBcSjD+99i0xGOrDbf3xC2yMiQqR+hZOj2SGvH5NQBD+iEYrNgs
Wmb4ubgaDs04EEEK6CcDRMsz
=RKk+
-----END PGP SIGNATURE-----

--------------QYTCHj7ThqmYPUR7x1X1d0Z2--
