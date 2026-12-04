Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD50606A68C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 23:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vQjuRSwt;
	dkim=pass (2048-bit key, unprotected) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=C7eAJPBX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 879C0608AE;
	Fri,  4 Dec 2026 23:54:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oXl5oHZ85xen; Fri,  4 Dec 2026 23:54:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A6B1460791
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796428496;
	b=tGe9UueLcJPo0nzlgwyZwzq6jAxIc7IvTRGapY00jk9gmTiq4Qc8Y7THfDQpanqMVlXV
	 sJMEicLHwvMS6BcPR0V0WN3shsnF1a/IU++m1bagU4qr/pwOIgTf51sv1som/CjWDLtWG
	 mcgXVBnEeavQaL7qsbrGstC8oWDtLfimHeIxZjeot6bLCd262qf/epYhuayaT4aA+c/AE
	 yA33s7wUlCXGqQVjO9ZH8sLgRolZ1SOOeaDs1fGl3aLTR4Cmqz7BX0u5IkwqcplApzDy/
	 +0lLAxedO8adbB9wNPjkEaMhrkH+Ck7/7amPn1o3tU3KK2YUXIT9RZ2KMQo2zn4ELmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796428496;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=T0msECx77nlA2/2sEUx6NmDA0I1aWPgcxB4Tuqj7eNw=;
	b=oPcZxjhk/08z2Kqqhp4jxttb5WcedVkaiBdbCmlJSxQezuKCJJowz8rSGq39JZKDERR+
	 A8X8gx6T08N3K0w1NAnM/CHCToVguAuc2RlDfpOgG25Qq1Fzbj3rQC0a/0l0sDqHi3DDY
	 p4YZq2hK2/Co9gPm1oZxqvr3iWfxoST51o1q9+rUFESwF0j3IvHsG5rUvIk75yBvz20lc
	 QxT1+KNap1KLTwZPlv8LsY8ewOrFrNcTuFX7GRhyQWtf0gQ/HifiMeYy7mOBgY3dT4uZT
	 fndIQ439/MNlElqBHpGhgeidBVZEw4A05oKTbJu3KpJsFztPTmyU5bmABitWA8qNJFA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796428496;
	bh=T0msECx77nlA2/2sEUx6NmDA0I1aWPgcxB4Tuqj7eNw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vQjuRSwtegQKl9uF/Rf2sk3sW43z9YBESBf7NAUTQZZiVm8M1fdMtwnwmLfYhOWZ4
	 ECSXFP/NUPM28D0NpahEJq/7oVLRs/TJNYAGVg3ku1KUiZY/lclfMnKDMrm0FPHi5+
	 MDoRsHmCvGjjkMz8XUsG+82W5Toa5O9h2LPCpFlhFdSH9HKZIXhRmJ8pMDxFFpSpyJ
	 KqDS5y+2plhDRzXN7tDPs7F1csrFAg3XPdXiZwqeMpFANrpgPHr1c+E7Hy6mLhkgLT
	 Ug8XzvLG1X71/I0xFoXifRegLFsKzp/di99IaP77HyMFvxIXe76ukdO02bDjaRr2co
	 UldqIDvc6LHpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A6B1460791;
	Fri,  4 Dec 2026 23:54:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2D4722C7
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 23:54:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1307840C7D
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 23:54:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5rcXaQJ8KJRs for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 23:54:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E6F5140C79
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a01:e0c:1:1599::14"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=vjardin@free.fr; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr
 header.a=rsa-sha256 header.s=smtp-20201208 header.b=C7eAJPBX
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E6F5140C79
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 23:54:53 +0000 (UTC)
Received: from L30177.local (unknown
 [IPv6:2a01:e0a:ac2:22b0:45d0:cbe:76fb:c4f4])
 (Authenticated sender: vjardin@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPSA id 07F335FFB4;
 Sat,  5 Dec 2026 00:54:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
 s=smtp-20201208; t=1796428490;
 bh=qQj8sTobDpX/9BelnzfTQ4A/HirGTj8eue1b85Ig6qk=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=C7eAJPBXOrhnE1zuWM/+IX7pVOel763ozgbE8vdHAGH3PVmlSIKFQh/Tuhxqseij7
 F9LP5Nc8H9v5z9QpMtU6EmJsXUy+wab9SIc/Vh73apRy8JNxJ/T42UlnsbG4y9EQi1
 XkxwPNVDjeSAwIIiZD4emjo+PzuFJZ/7BhRuFDKVWwBgPQBTD21JBWZxFytN6ZgdZj
 ghZJ+frKZlc9TwnV2VboPE/5ul8JWrLFC+zTM+3Grqe53nflrw2tFr09iVK9+5ufM9
 ckvY92h/U+kt83OUxGvVHfZpMhV4KrDB2iE07efkibvu/TljU0wV6y10YleWPFGifb
 wL/st0bkvXYtw==
Date: Sat, 5 Dec 2026 00:54:36 +0100
From: Vincent Jardin <vjardin@free.fr>
To: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org,
 Suraj Kakade <suraj.hanumantkakade@amd.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Denis Mukhin <dmukhin@ford.com>, E Shattow <e@freeshell.de>,
 Rasmus Villemoes <rv@rasmusvillemoes.dk>, Simon Glass <sjg@chromium.org>,
 Markus Schneider-Pargmann <msp@baylibre.com>,
 Daniel Schwierzeck <daniel.schwierzeck@gmail.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?utf-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Sumit Garg <sumit.garg@kernel.org>
Subject: Re: [PATCH v3 0/4] dts: build the DTS from a directory outside the
 tree
Message-ID: <axNSvFeJRRhztNAx@L30177.local>
References: <20261121120445.3795725-1-vjardin@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261121120445.3795725-1-vjardin@free.fr>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

A gentle ping on this series: it does still apply on next and main.

Thank you,
  Vincent
