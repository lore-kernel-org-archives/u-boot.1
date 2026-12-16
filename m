Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4973F606A31F
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QQvKxq41;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=doeLNbSN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1EFF6812AE;
	Wed, 16 Dec 2026 09:20:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a4ag2jho9cRi; Wed, 16 Dec 2026 09:20:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 668278201E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797412821;
	b=VUxe0+A5BrD+IXymTLgJEPH8+0Xi4ckoh+eA8KP2sUnPW76JgQCMSXQhSn4olINpfjlB
	 HT6oXS/NPCm1DUv3r47U5h6gCWi0JYnX/Bq+CuG1h+7WZGIS4dfV4ycMYR47ZW4U0Dczc
	 +AOpynwQCqxvPor+9vufya1TOZ5JurejTorkVmymjAtgAxVd7tl7yp3IGhz/TNQX6wC1s
	 LLTVSxDHros5ot4D86qppqERP4aVq1ThAJ0Nbc+jPJFoA86RXjffniQVzCgJVAvOislFg
	 UYqVcY0Rx1mIYdypHk1JgzVFTS9qlNEOSzE7s5QS7F4oaUOTTPqF41QjPKcB2LSAEDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797412821;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=fjdiOutDX8NnQpGdatYjgyjdgCtYn4il5GA+jRk7t6s=;
	b=kM6SogoIAOAdjDPWXvKJdLrggZT6mYharBykVyAoBStQeQJMrLLvCcd8fxDTyMqK8zQK
	 nufo784RPtlqwj9lo3S/uGuMfAziOXB1F9QKFKyfAcpCsweS0Lnl2gpTNWu+IHaOgfZCb
	 UrA6u5yy+rdG65bsA7U8dxFUMDdpN6vz8dzO+VRtuYp6226Agx+84GnM0Bt3XKS3r8H+e
	 o0gj7sVWflTNFTy8pO6/62+a/KBp4F0sgVFa6rNl/Vte+f8Y7VpJLaBwe+WkFwJ/M8N+5
	 SWJUoazCWX/pOo3PjNKIbbFvcYX09Quf1Mh/iLK/aDNUqf+3Ww/63kRmCA1MjxfeOUg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797412821;
	bh=fjdiOutDX8NnQpGdatYjgyjdgCtYn4il5GA+jRk7t6s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QQvKxq41cFwIRNCXC2SX8UNjVPbgHLB6a0bv5mYKpULujoYJFoLfBjh1/M/UdMAFE
	 yNE+nplV33yNHiKNAMd0n1z9cKUxlhqMdr8h1PEppUKjhtRiKWIiFbsstLRUUSIYjR
	 IGpEGg1QjOnzmgVOBgkmD7JYeIwcRn6qrf1X1ioOj+DyvBO6elhrb42aR+FeaXqdJ4
	 NQUjiod6ErWQFqrmIfHalYnTjAlJwifE4OVj7ZZazwgQWOMmQRsuj5C+VOmI7UuN2k
	 pS0SaKgvfIy11zr7L4NePxiufdL3EcrEYFcfxCY87lV7mU58A99S097yx2RuswK4Wi
	 khn/a0Fhu7ZgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 668278201E;
	Wed, 16 Dec 2026 09:20:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 45AB8111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:20:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2C01560B18
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:20:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9NcI00X0YFaU for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:20:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 533ED60AFB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com
 header.a=rsa-sha256 header.s=dkim header.b=doeLNbSN
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 533ED60AFB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:20:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4BD35102C24; Wed, 16 Dec 2026 10:20:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797412812;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=fjdiOutDX8NnQpGdatYjgyjdgCtYn4il5GA+jRk7t6s=;
 b=doeLNbSNY0GtrEFygsabfMwi+NzXK5MBL5VI2XZifFVMgvHPw+zJvklV6bI/MmWwQivZRq
 fZeXEWr4ofNX8BJPH379rEeB6kmMJ322FWqb2MJKDxOG1QYFs5I7NFKaPvUnlUOfYxJvgN
 R4NCXK4eMaMb2yqS7lnkh1OqaHpIM2SDBOA0J7Tuqa6POIHVcoNNTCniMPNZXaQkaS8dWo
 WiqrbK4UAV5NT+w2tWqLKoskvvK1C76Sr9qacZfIMfKdlK/TfvT5iqhwbc7C/AgqIIS0WS
 V2OHtTG/ibL4WewHRhCXaC1AeBDvJOIieAPQg5NufR6OSJbpQqq06lFa2vEzBw==
Message-ID: <25702a3e-715e-2af3-2b05-4c501bcec545@nabladev.com>
Date: Wed, 16 Dec 2026 10:20:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v4 07/13] powerpc: mpc85xx: Allow LTO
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
 <20261216083508.51959-8-pepe.schlehofer@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261216083508.51959-8-pepe.schlehofer@gmail.com>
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

On 16.12.26 09:35, Josef Schlehofer wrote:
> Select ARCH_SUPPORTS_LTO from MPC85xx, so that boards can set
> CONFIG_LTO=y, and name mpc85xx next to ARM in doc/build/gcc.rst. This
> does not turn LTO on for any board by itself.
> 
> Only mpc85xx is covered: it is the PowerPC family whose linker scripts
> discard the LTO keep-syms sections, and the one that was built and
> booted with LTO.
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Reviewed-by: Tom Rini <trini@konsulko.com>
> Cc: Bradley Morgan <bradley.morgan@linux.dev>
> Cc: Marek Behún <kabel@kernel.org>
> Cc: Priyanka Jain <priyanka.jain@nxp.com>
> ---
> (no changes since v1)
> ---
>   arch/powerpc/Kconfig | 1 +
>   doc/build/gcc.rst    | 6 +++---
>   2 files changed, 4 insertions(+), 3 deletions(-)

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
