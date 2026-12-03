Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6517606A32D
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 11:14:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jU4nrjV9;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=pGKZTBwK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9EACB616B8;
	Thu,  3 Dec 2026 11:14:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SZa9VP6dL4CV; Thu,  3 Dec 2026 11:14:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7DECF610AC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796296452;
	b=tEkijoghJfIHen0iYOb8dPFbYM/04c9ZpzS6eDZ9C+/KcpMuGTxMjd7G8Y8bJKH/TkCR
	 mUFAlVErmR/n565800kz2d4iHs7mtoR5ARY8nYbBEp/khX7C+DvpjGipI91/AeRFVL8eU
	 4s6r5TC8/fbhkdx+FqEordfNK2TDHf12kzIcyMF5hcetcJK6UyCNVyQSp1x7RdSRs3gCb
	 BKyS1mFC/zHIFzFQMO/3wzOVfqDJ9otXtY89AZ4ZTK+pWpFG79tLLfMqYHFZ7wUM+n0/Q
	 sXW+12oaSo6a2z9DM1M8lZXKDR6vLjtBbzxwVGnF3hKhKLVsWBrnZgxW261zXXaNThQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796296452;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:UI-OutboundReport:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4FHm5DKkhVCLjq96MzDg197/94SQ1MvTi1R7i6i4+6Q=;
	b=p4WSuZiRRwjdsIw26wZ4eGHVbK3S6xHqOpUzn7sNB2lRCq13gpo6GVlHLi8Snybn6PxU
	 b7+lYsI9uj3SPOLxW4i8U+62JqHtirDQuqvAgWdrDJ28+c39OFZ9A45WQDFopVGtQR6K7
	 9djAeZR3d+UdVJ6AN0sZi2mwdtKMOO/8lvKSTGVugqN3BGSz4m5Fb2g/GIb4TD/xJkSgq
	 r8MWvrIg3DbNFREO04UdiYuU8XvbMUr9dOuOS66jwa61TliSt2Js09nnkMxPoVQtoNKEW
	 +eJEn2YaG8PSp3Jv2qx3w9LfhNi82y3JAw21+3J8HdFfaxLESgEL+1Cr+JNRqSKBU8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796296452;
	bh=4FHm5DKkhVCLjq96MzDg197/94SQ1MvTi1R7i6i4+6Q=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jU4nrjV92pv1MlhiArc0JSWLvBWedc5BuI1W1RFfC/V1IwO9/5HlVDLdP1QVpKE/n
	 QrpSYQOzMTNKwKAN/EzQ0prDvKgiekKMgqJs2qNzd5C1UOHEFi424bIfbON8QjMPuG
	 1EIOoEe4Ch+4ATaXzyHXHS2uDp7EyOUKvPPPIXtTzZcJrP0k1z/lrYLeFTMx1PRriY
	 l4egpQsV5+YA68TsuiSWAc3K9iPIELg4dyiXw6sSFMIXdEwsm0TmbbJ1iGozcElW6E
	 JcHocGr/0sGQ9ef+Ru9GkfzbwiF39DZkHLiYivd2/xVFV+Xsd8yp6DxtRuyrcqJncQ
	 gXannE0B4bvQg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7DECF610AC;
	Thu,  3 Dec 2026 11:14:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8F8572FF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:14:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 811CE400C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:14:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X1YA63UxITFJ for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 11:14:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 74FFB4008C
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=212.227.15.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.15.15;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256
 header.s=s31663417 header.b=pGKZTBwK
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 74FFB4008C
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 11:14:07 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796296445; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:j91cbM7U5TfOfiZBM81w7rLyuF6W
 2L9sP2qwoer0Vmk6mtaMDmBaFqTAOqVenokt1uFZzPPInHeqzFeIMukrgFHZxBZHn9x6b3WIuPz
 Ev6tiDFc665QLeaRmlzrFELdSi/4edFj2U4SwbZYnw/GWzP9WBrLQNr63woOj5dyB887KA1TRsz
 LN+Synua17YxQIMYq6vSydo2NNPJGx08znOjYS+buOhHOI22miBSY6/Q4537DOoxveQp4rn1S7b
 rKamDZPZr5vNZBLyix5IH1ACBI8/d7cI5Cp6IX1RNnvxQUG7BdMZoKEMLLOWoCQMYLo7VSkaTr4
 ctgUIzGoX/3rYw==;
Message-Instance: m=1; h=sha256: BzLzfPqkc9di7GHR7ujhMGcKgOlJDxgrngAgKDUkofo=:
 Elz+iQMCs1XdRPDen5X6n4IuNWGwAsw3UYxfP1u5R4M=, sha512:
 ngK9vc/nMCxL2jkIHZmRZl+LXodd5gcqi3vK3PoEWEQ5eaU8kFK+Js8xvI2/EfNOw4OMbyhUM+DsnKi4iAuCdw==:
 cz3yxJGjexdA5/DmwR/dk6dtouKRUXv8JEI2KDm2Th6S2acjFqLXVweXSEYhsVxO0vq8Tv6vl3GkRh9VvM5ijA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1796296430; x=1796901230; i=xypron.glpk@gmx.de;
 bh=4FHm5DKkhVCLjq96MzDg197/94SQ1MvTi1R7i6i4+6Q=;
 h=X-UI-Sender-Class:Date:From:To:CC:Subject:In-Reply-To:References:
 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=pGKZTBwK7UYE18o3SuuYclNMrlsURDzoS/hp42stcDzEc9uIrO3XytabWsU7uS6J
 12kH9nijFs1aG6FvZ8JHidI3VngH0TVqAeGeEkdaYkyoSaK9R0XeUkkxYxDr/Ki1r
 s3gUScyIuX+P6NhLH3ID+o/NittkUYpAOZ1faIQ48PNN7y9qecQ7ToXM30bXraNQf
 QNR9baDCGzsFMumWZGiwoJiTSbA095+r27BTVb86Na1kHQ98YsKT3VLNeOCrq/KsG
 z8TChmsZ+roPQOdy1d+N7X/MQiG3ImOp1e9STXMcXxQ8htVCI7VB8UCRNjnfrDojC
 3zCC8udQqxBUiuamcQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MRmfo-1y2B7M0MGo-00JKmu; Thu, 03
 Dec 2026 12:13:50 +0100
Date: Thu, 03 Dec 2026 12:13:43 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Quentin Schulz <foss+uboot@0leil.net>,
 Philippe Reynes <philippe.reynes@softathome.com>,
 u-boot@lists.u-boot-project.org
CC: Eddie Kovsky <ekovsky@redhat.com>,
 Sebastian Andrzej Siewior <sebastian@breakpoint.cc>,
 Enric Balletbo i Serra <eballetb@redhat.com>,
 Mark Kettenis <mark.kettenis@xs4all.nl>, Tom Rini <trini@konsulko.com>,
 Aristo Chen <aristo.chen@canonical.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 Marek Vasut <marex@nabladev.com>,
 =?ISO-8859-1?Q?J=E9r=E9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_2/4=5D_lib=3A_rsa=3A_drop_support_for?=
 =?US-ASCII?Q?_engines_when_OpenSSL_doesn=27t_support_them?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261203-openssl-no-engine-v1-2-bf7928ad90ac@cherry.de>
References: <20261203-openssl-no-engine-v1-0-bf7928ad90ac@cherry.de>
 <20261203-openssl-no-engine-v1-2-bf7928ad90ac@cherry.de>
Message-ID: <1F099C0B-6009-4097-A619-372F5B8ABF63@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:H3VdnINgo5qiRUK98BWY4yQCoYKqYDF5LO+FqlWz1PUQc0yNuMr
 kpLHNWMvzhCr2yin0yqwodKvgggin/7uwmzav++dRG4m0WiNbnj4wIceP/lG5+I2F9xItWl
 yCEk7FRXsnqBgykH9wVpm8/NXuwEWOAsWn4qn3iKNacNPq+aPmJo/qBpnHhJP5Rz3PX9vPP
 /SyTzckS++lFw4QrngDcg==
UI-OutboundReport: notjunk:1;M01:P0:1vQ1uNOjXEw=;Cg8P7ruCb2MAZb3LMZMTBtL1+bz
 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
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 3=2E Dezember 2026 10:56:50 MEZ schrieb Quentin Schulz <foss+uboot@0leil=
=2Enet>:
>From: Quentin Schulz <quentin=2Eschulz@cherry=2Ede>
>
>OpenSSL 4=2Ex has dropped support for OpenSSL engines in favour of
>providers=2E
>
>Fedora 41 through 44, still on OpenSSL 3=2Ex, have "broken" OpenSSL engin=
e
>support on purpose[1], by removing /usr/include/openssl/engine=2Eh
>entirely from the openssl-devel package and moving it into a separate
>package openssl-devel-engine[2]=2E The trick though is that OpenSSL
>libcrypto=2Eso is still built with engine support=2E So the breakage is o=
nly
>intended for users in the default configuration, when they want to
>compile an application that uses an engine, or an engine itself=2E Such i=
s
>the case of U-Boot (an application (the host signing part) using
>engines)=2E
>However, OpenSSL engine packages, such as openssl-pkcs11[3], can still
>be built on the Fedora infra and made available in the package feed,
>even when openssl-devel-engine is not installed on the user machine (it
>is only a build dependency after all)=2E This adds to the confusion when
>we talk about "OpenSSL without engine support" in general=2E
>When the openssl-devel package is installed (but not
>openssl-devel-engine), /usr/include/openssl/configuration-<arch>=2Eh
>defines OPENSSL_NO_ENGINE[4] so checking for that constant should be
>enough on Fedora 41 through 44 to cover the default case, removing
>support for building anything related to OpenSSL engines=2E Once
>openssl-devel-engine is installed, the condition[5] on the absence of
>the openssl/engine=2Eh header file is unmet, thus OPENSSL_NO_ENGINE is no=
t
>set by OpenSSL itself and thus it becomes possible to build code with
>engines on Fedora again (unless you define the constant in your code of
>course)=2E
>
>Now, the user may still want to disable building against deprecated API,
>which they can do by defining OPENSSL_NO_DEPRECATED_3_0 constant which
>removes all ENGINE API from the header[6] so we need to handle that case
>as well=2E
>
>OpenSSL 1=2Ex-based and OpenSSL 3=2Ex-based (without the trick from Fedor=
a,
>and without OPENSSL_NO_DEPRECATED_3_0/OPENSSL_NO_ENGINE set) distros
>should not change in behavior (or at best, simply build again, without
>engine support)=2E
>
>When rsa-sign=2Ec is compiled without engine support, requesting an engin=
e
>from its API will hard fail=2E This is to avoid silently signing with a
>local key if one somehow matches the internal name used in the engine
>(via -k)=2E Using -N when no engine is supported is expected to fail in
>all cases=2E

Is the longterm target to have provider based support for hardware keys?

Best regards

Heinrich

>
>[1] https://fedoraproject=2Eorg/wiki/Changes/OpensslDeprecateEngine
>[2] https://src=2Efedoraproject=2Eorg/rpms/openssl/c/e67e9d9c40cd2cb9547e=
539c658e2b63f2736762
>[3] https://src=2Efedoraproject=2Eorg/rpms/openssl-pkcs11/blob/f41/f/open=
ssl-pkcs11=2Espec#_28
>[4] https://src=2Efedoraproject=2Eorg/rpms/openssl/blob/f41/f/openssl=2Es=
pec#_456 lines 456 through 469
>[5] https://src=2Efedoraproject=2Eorg/rpms/openssl/blob/f41/f/openssl=2Es=
pec#_458
>[6] https://github=2Ecom/openssl/openssl/commit/d43788bd207dd7e9ff0feb9dc=
981496b217809bb
>Reported-by: Eddie Kovsky <ekovsky@redhat=2Ecom>
>Reported-by: Heinrich Schuchardt <heinrich=2Eschuchardt@canonical=2Ecom>
>Signed-off-by: Quentin Schulz <quentin=2Eschulz@cherry=2Ede>
>---
> lib/rsa/rsa-sign=2Ec | 24 +++++++++++++++++++++++-
> 1 file changed, 23 insertions(+), 1 deletion(-)
>
>diff --git a/lib/rsa/rsa-sign=2Ec b/lib/rsa/rsa-sign=2Ec
>index 0e38c9e802fd=2E=2E82dd161155ee 100644
>--- a/lib/rsa/rsa-sign=2Ec
>+++ b/lib/rsa/rsa-sign=2Ec
>@@ -19,7 +19,10 @@
> #include <openssl/err=2Eh>
> #include <openssl/ssl=2Eh>
> #include <openssl/evp=2Eh>
>-#include <openssl/engine=2Eh>
>+#if OPENSSL_VERSION_NUMBER < 0x40000000L && !defined(OPENSSL_NO_ENGINE) =
&& !defined(OPENSSL_NO_DEPRECATED_3_0)
>+# define OSSL_ENGINE_SUPPORTED
>+# include <openssl/engine=2Eh>
>+#endif
>=20
> static int rsa_err(const char *msg)
> {
>@@ -101,6 +104,7 @@ err_cert:
> static int rsa_engine_get_pub_key(const char *keydir, const char *name,
> 				  ENGINE *engine, EVP_PKEY **evpp)
> {
>+#ifdef OSSL_ENGINE_SUPPORTED
> 	const char *engine_id;
> 	char key_id[1024];
> 	EVP_PKEY *key =3D NULL;
>@@ -156,6 +160,10 @@ static int rsa_engine_get_pub_key(const char *keydir=
, const char *name,
> 	*evpp =3D key;
>=20
> 	return 0;
>+#else
>+	fprintf(stderr, "rsa-sign compiled without engine support\n");
>+	return -ENOTSUP;
>+#endif
> }
>=20
> /**
>@@ -230,6 +238,7 @@ static int rsa_engine_get_priv_key(const char *keydir=
, const char *name,
> 				   const char *keyfile,
> 				   ENGINE *engine, EVP_PKEY **evpp)
> {
>+#ifdef OSSL_ENGINE_SUPPORTED
> 	const char *engine_id;
> 	char key_id[1024];
> 	EVP_PKEY *key =3D NULL;
>@@ -292,6 +301,10 @@ static int rsa_engine_get_priv_key(const char *keydi=
r, const char *name,
> 	*evpp =3D key;
>=20
> 	return 0;
>+#else
>+	fprintf(stderr, "rsa-sign compiled without engine support\n");
>+	return -ENOTSUP;
>+#endif
> }
>=20
> /**
>@@ -327,6 +340,7 @@ static int rsa_init(void)
>=20
> static int rsa_engine_init(const char *engine_id, ENGINE **pe)
> {
>+#ifdef OSSL_ENGINE_SUPPORTED
> 	const char *key_pass;
> 	ENGINE *e;
> 	int ret;
>@@ -371,14 +385,22 @@ err_set_rsa:
> err_engine_init:
> 	ENGINE_free(e);
> 	return ret;
>+#else
>+	fprintf(stderr, "rsa-sign compiled without engine support\n");
>+	return -ENOTSUP;
>+#endif
> }
>=20
> static void rsa_engine_remove(ENGINE *e)
> {
>+#ifdef OSSL_ENGINE_SUPPORTED
> 	if (e) {
> 		ENGINE_finish(e);
> 		ENGINE_free(e);
> 	}
>+#else
>+	fprintf(stderr, "rsa-sign compiled without engine support\n");
>+#endif
> }
>=20
> static int rsa_sign_with_key(EVP_PKEY *pkey, struct padding_algo *paddin=
g_algo,
>

