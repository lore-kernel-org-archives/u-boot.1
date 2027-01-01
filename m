Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C577606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 14:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dtyEPB70;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=XfsTGmtC
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4049B40A22;
	Fri,  1 Jan 2027 14:12:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UlHAsnplxjyb; Fri,  1 Jan 2027 14:12:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 33C24408E3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798812770;
	b=spcAVIn9Nn67OXppYTXGFHg6SixOCvKzubm81npdZKy5K+Ng0oKXH65l0ZqwkVdNA47F
	 FhxMEOxrY2IE9hjqoWzWnnygyIzv2SKBL0ysvcERoQTz4mjhCaTNI07pjM79Hi58ei4UR
	 /wPxjtchzhwNJKaKj748YRzBeM8r2INtYdpSFPEf2oJck3tR5FxLRdgyc8S8CkuAihQMO
	 HForEPYsX4F+6KfKTmQT2oU1LHQFu1CzYXNSNty/DebjBWjpkGfjOj/9i6uSezsrBy8k6
	 SR2xpsJTwRO+JXlLZJ+KybGvD7aYYIsaTdQygwyMbHloGV7el8mgCiK4tuOSF4KAuJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798812770;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:Feedback-ID:
	 X-Pm-Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=L0lk+9R3vp2+HhMMqCFQCW6+swSeuRemvQKZ9z3jJHM=;
	b=a2jCZiLxG6Br3Ym/MjLk/GAupTPDls2vL91yUgTtyjo4pjW2pwYLsaLflLtK8hdXzmJY
	 9mhjZ0Al71qo0Or8sfV+miwUbO9vtRtLnKcSViwkpBYYGuzpvCpjlV5wIoxFEs1gFGhCg
	 oCeYsD1KvKrx200iOQ4gQYoNsSTzdmkJwvpo9KWmGsvsYV4Gpj4EiR//m6ozh9lt4F+N1
	 +qpYpJfwFD7WfGpvYVG3uPBQNL/KOhbHepjVxGRcVR7HspLnSqNfOsWdo6nNgcVtZt3FU
	 9KdHquLugjxVRDY1AeAtSMHd6G1A6uSEiVmZ9RWdeLOEahjSQGzJ3mubdYUtOJjpKHA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798812770;
	bh=L0lk+9R3vp2+HhMMqCFQCW6+swSeuRemvQKZ9z3jJHM=;
	h=Date:To:From:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dtyEPB70DJoAlM8R6gdm/cYrrye6rkyGFZoWA34wXPi+Di9fGKq7eYAknK8hSXPop
	 3foen6J3wpqBiSide4HbI6WEqCy5winlxSukh0jmIFkcrH51ib4a71lutvTIcAMjI8
	 P/eTZ5gWgXMwQ8VKjq9l92TglY2m/s5rk8GlCOosv8FmdtDYzjgJqXArBXKWvtm6ki
	 3y8QYV4aZO7rBJYP9XFJSCv5Bgn1grQZFEwmKigKImxz80C+JT2TuWhbFhPyS5Ynoe
	 V5TxznyptSOiPvlEQdC3+Rhe6fQdM5vaKDI9fvyNhWq+0gqpPWMg6WNbZMarQMRYcs
	 yzE5LJGoByFRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33C24408E3;
	Fri,  1 Jan 2027 14:12:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AD8843C4
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 11:57:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9198A8083A
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 11:57:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FmrJ_wSQMU6H for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 11:56:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CDB7C80827
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=109.224.244.102
X-Greylist: delayed 339 seconds by postgrey-1.37 at util1.osuosl.org;
 Fri, 01 Jan 2027 11:56:57 UTC
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=proton.me
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256
 header.s=protonmail2 header.b=XfsTGmtC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=109.224.244.102;
 helo=mail-244102.protonmail.ch; envelope-from=dcunial@proton.me;
 receiver=<UNKNOWN> 
Received: from mail-244102.protonmail.ch (mail-244102.protonmail.ch
 [109.224.244.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CDB7C80827
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 11:56:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1798804260; x=1799063460;
 bh=L0lk+9R3vp2+HhMMqCFQCW6+swSeuRemvQKZ9z3jJHM=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=XfsTGmtCkU0MmCnbm72+bY88sNzEXA/NWUtw1K6rPfi67pCobT8n3Vszitp6oGzfW
 m2RTxcOWFMFBX4r31tJWNXH3fJg1Tu1HifOYtie0Xvr4SKq0EGvpWAJZJqyRn0wOeK
 CCMOBJpj4z480r00GwSQ1tvLB0rsdEE5nh9kzdu+AlrCW8bWu+L4LqTA2wpPk2kjGJ
 xlbjeU2WOMVspgjV1MHPPaNSFmbHzSQKwxe2tbyzeO4br8IkcXh/QvdUmPkFRC34Pw
 cCv6FRjfgWsdSgi3zaCkyu33KgTWKHpIOp2CFIMvHmuK7BhZfrD2qU6VN9tHxswSXD
 kzHVdXZVRmF6A==
Date: Fri, 01 Jan 2027 11:50:53 +0000
To: u-boot@lists.u-boot-project.org
From: Davide Cunial <dcunial@proton.me>
Cc: xypron.glpk@gmx.de, ilias.apalodimas@linaro.org, trini@konsulko.com,
 Davide Cunial <dcunial@proton.me>
Subject: [PATCH] doc: uefi: iscsi: use the current name of iPXE's CPU nap
 setting
Message-ID: <20270101114941.699700-1-dcunial@proton.me>
Feedback-ID: 65838076:user:proton
X-Pm-Message-ID: 76b76d31d7bfd22daf1f9ae96620c3cc1d33055e
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 01 Jan 2027 14:12:49 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since iPXE commit c85ad1246890 ("[efi] Centralise definition of
efi_cpu_nap()") NAP_EFIX86 and NAP_EFIARM are one setting, NAP_EFI.

Signed-off-by: Davide Cunial <dcunial@proton.me>
---
 doc/develop/uefi/iscsi.rst | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/doc/develop/uefi/iscsi.rst b/doc/develop/uefi/iscsi.rst
index 104ef877..eeec7c38 100644
--- a/doc/develop/uefi/iscsi.rst
+++ b/doc/develop/uefi/iscsi.rst
@@ -144,8 +144,7 @@ file src/config/local/nap.h:
 .. code-block:: c
=20
     /* nap.h */
-    #undef NAP_EFIX86
-    #undef NAP_EFIARM
+    #undef NAP_EFI
     #define NAP_NULL
=20
 The supported commands in iPXE are controlled by an include, too. Putting =
the
--=20
2.98.0


