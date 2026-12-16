Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D932606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WBIzQ7Ci;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=BiMEus0v
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E7FF440EC5;
	Wed, 16 Dec 2026 09:11:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mrCDDwNUa4fP; Wed, 16 Dec 2026 09:11:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2824140EC7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797412274;
	b=RO+eAB06XA+2AGNOj+75WjTfGkCapR7ZaZOYrLy3iuahTF+jrqUyBd8HC2j2dVNmaJDC
	 hzzijS72eWNUF+We5vLs7XGTps/+w12OGpdjGu1ZYuJ+FJrQ7vfWY7h6rUNfGjfcn8jrU
	 nLFvbjtmUhSoie2FDAbCzre1eNuCe/aavyv65AgcmZw9XIL2XFZiZ8+h33fAlr3RcpBQe
	 Np2LYpmQSXVYeRKWm/eFWnqXGgnCGNlMFZxVOw8g0Lm8GJFlzy8zOGnF65KZ891kvlKOP
	 3Z0PTbvdXyH1+SAa3FEmkBu9fyjNb6RcZXZNrxnSI1IYzib571/LqLRgaGSEJTb+cCg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797412274;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:Cc:References:From:Subject:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=v60BsFN5Q0GX3HAS/ZQz4Tk6Rni0MIBLd3mSq0JhCRw=;
	b=AzhA2Mgj/iEwMJT8sZ4czaZQHYoaOyXbZlrd6tlSzfK2J6UYvrxpcIPSKktNmiCuo1lD
	 RsCoBMjGv/QtcsNHsk/Yphwm0SRqj4ItUO2Q+Vmqc1WDk5eaM4/06MGAAkFsW5rR4ri3I
	 RaYybER1Ps1DJ9ojl8A0H7YcfmpZmaV3G11wKKp7QRtCDygZmjrq075K0mHT8AKdHyMFu
	 lJ/x9kGtsu6LhcioZwCWFhP7H/CGqZGlTI3REctUUDx4AW062+hfWs38yOriDPFCLYCkt
	 rp4gyZIaakn9TXWsO4srIMGhrKWGYT3NJs0amYznmA9jrnnl+x/A/BqgkwMCM4w6Pxw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797412274;
	bh=v60BsFN5Q0GX3HAS/ZQz4Tk6Rni0MIBLd3mSq0JhCRw=;
	h=Date:To:Cc:References:From:Subject:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WBIzQ7Cim56bnGJ1oRrhRZrycw9X3RCwjingaMH8SPFdbU6k9RCSMABVYY8lLwfOP
	 JruRbgDiRFILe4+JOA7TexxaVJ92FmmunRO8PaBD72nxHasshyRQuq/S//gZ+zWq4Z
	 JBc8WaRiHFxb8dKqpkKz7SGKgPuK/3XpVQj5ShisFz07YbyC6lkSN8/jxHZ+4E52nd
	 0LBsMkpshEjI6Cu37Zx8OyGjyKmY+u6uRLlOvhRHT2D6Z4grJ4F5T4usW+ng+6oase
	 enE4DEJYuU7jyWkFjnkVsPVrhXH1aj24gH2ynAnhiOSr+MZ7DeWuLGLU3bE/n1UR7T
	 pkrMEAjPOaYpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2824140EC7;
	Wed, 16 Dec 2026 09:11:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B34DEF3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:11:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6A62660B18
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:11:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uCax2lmEP5fn for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:11:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 550B5605CA
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=BiMEus0v
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 550B5605CA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:11:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 18BBA1037B9; Wed, 16 Dec 2026 10:11:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797412264;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=v60BsFN5Q0GX3HAS/ZQz4Tk6Rni0MIBLd3mSq0JhCRw=;
 b=BiMEus0vuHVWmY//65e91m2uPyZ8yqp+go/exNvWZKleeJCJJDzlnFBOFEyiURQ0Xv6rzP
 /5yynhy4/L+Tgl2rPQ4zSj/qfKwFGW9pKIhKwO6vRjmKRSN5KYZ2tGfI5CmEXMtfYx6ONs
 Z+Df+IVGx0uyJnltoIqj7yToNPYSaZQwrOyFD62a9FKO36/OPIe98p/2vTRI+FLUIlBgVW
 5kg6P4nFEktO4VJfemuCWWA/Aa9nXvYRR+jMUWDICdG2NoxM81ZuNsJSNHJl7Ve1xv9avO
 isaWsWbzotGtDJlWMIwL9vGwSF4wjxHBWGPtq5Hri8aUc4+si27RTblOCDyfmA==
Message-ID: <70934f09-8cd4-9c8c-a92c-470b5abf68c7@nabladev.com>
Date: Wed, 16 Dec 2026 10:11:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Content-Language: en-US
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
 u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>, =?UTF-8?Q?Marek_Beh=c3=ban?=
 <kabel@kernel.org>, =?UTF-8?Q?Marek_Moj=c3=adk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-4-pepe.schlehofer@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
Subject: Re: [PATCH v4 03/13] powerpc: lib: Add GPR save and restore routines
 to the private libgcc
In-Reply-To: <20261216083508.51959-4-pepe.schlehofer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Josef,

On 16.12.26 09:34, Josef Schlehofer wrote:
> When GCC optimizes for size, it branches to libgcc's _restgpr_N_x
> routines to restore non-volatile registers. U-Boot's private libgcc
> lacks these routines, so builds with CONFIG_USE_PRIVATE_LIBGCC=y fail
> to link with Debian's GCC 14.2, for example qemu-ppce500:
> 
>    undefined reference to `_restgpr_31_x'
> 
> Copy the 32-bit integer register save and restore routines from
> Linux's arch/powerpc/lib/crtsavres.S (v7.3-rc5), following the private
> libgcc's existing approach for shift routines. Put each group of
> routines in its own section so --gc-sections can discard unused
> groups. Linux's CONFIG_CC_OPTIMIZE_FOR_SIZE condition is then not
> needed.
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Cc: Bradley Morgan <bradley.morgan@linux.dev>
> Cc: Tom Rini <trini@konsulko.com>
> Cc: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
> Cc: Marek Behún <kabel@kernel.org>
> ---
> (no changes since v2)
> 
> Changes in v2:
> - new patch
> 
> The routines assemble to the same code as crtsavgpr.o, crtresgpr.o and
> crtresxgpr.o in Debian's libgcc 14.2.
> ---
>   arch/powerpc/lib/Makefile    |   3 +-
>   arch/powerpc/lib/crtsavres.S | 213 +++++++++++++++++++++++++++++++++++
>   2 files changed, 215 insertions(+), 1 deletion(-)
>   create mode 100644 arch/powerpc/lib/crtsavres.S

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko

-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
