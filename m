Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFD3606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PAqGasq4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKOJU3zv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E13E41010;
	Wed, 16 Dec 2026 15:36:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ODuFVqfOZXvm; Wed, 16 Dec 2026 15:36:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9F25340FFF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797435385;
	b=TE7rNJ7uT7SSoSEG5UE2j3IQBAl4zfxn9GN66hsn6OzziBcwaUwZX59qRtXgR+lfNnyt
	 TIc3LekTB2q7ZZprWnVkYz2+4n+BGQRNMsHVn4MQZ0bpUuTv8cmNk9GgqvrNM1wEthaB8
	 qmzmBI6LwdJ8QdpQEbARPbpihgM0/FctDS742Mr29y+WRlhdX71L1YBvX24xZmKxiS/lI
	 JvYISors2ZKPL3kHqJ/oFz9+TCK6qPhIgH6S5LnyrcKqDxhNNBX6uMTQW8E7vFi6fhr2y
	 kAA8PxS/8e6y87CC/A9siHVDqC4XOFTkN1yVw8tbXX9AVErFgTH5mTgjhxBdRbf1iRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797435385;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WMiodabCRpxlshb+/KlUSR7+v48uh7KsglEZPaWESpg=;
	b=dBhP0whV4Q8QNkZ+NVfDs3mhOEw1lSG+3NwuyA0yM4852soZkq+G8tfMmj2sfSDtamAw
	 Ldyk3N2VEux0zSMIFcY41Rqi/Uoc5oniSNq7G/dT0A16W9GJ5gUFEQrzy8G+uQEsmJ2Ac
	 hq7sQmEh8JyJqjlQ9ZLylJviYQh3TBDKxtu6EUiIXEUB8ZJuwviUrlxHFfkfPCcwyADvH
	 yjb3mx3PuyG1RM2GFkc08BM5zF6KAq/QI63ixWd3rRaHfcdO1rDJ11Egi87IfwuIYIOuP
	 4z8kYXrXbhtCJIto1oJYK88toOSTJ8OVdUHuKC4r8b4gi9z+MjpHgnhktUGhydrUfOA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797435385;
	bh=WMiodabCRpxlshb+/KlUSR7+v48uh7KsglEZPaWESpg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PAqGasq4MuVVeqOWV9Z3istSXc+DKhSddaV3xuQEvBDwUoNlBc0a68I6B+sj8Ot0G
	 Qz7bkkbRLct86ot1dnatzhQetpr0j/m1lHiqpzqE2nyPwDrFNwj6ISXvtRl0Iv82UX
	 ciQfGHvz5/SRE91fl0tBCa4hs1SLgcI8TqDr/EcZ8DwVJ8mNB9wy6lmssMKZNm1/2X
	 u1WJMFY5rHJS788yY+OTedC4r4VpR3c/oSQAHQeaEJmbTHIk4r6up74HO+c6FV9gtk
	 cCteLTnkYK0rGTDsi+VXjuTGnczUF5VJNQEoNsQDWP1V5ne2b2LJCRnAyD1D8RWUYB
	 IpD101/DiPPpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F25340FFF;
	Wed, 16 Dec 2026 15:36:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D57932FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:36:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D2FED40690
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:36:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ktlSYBw-U0FE for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:36:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 39C244065A
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=HKOJU3zv
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 39C244065A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:36:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 55F9B62964;
 Wed, 16 Dec 2026 15:36:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D7281F00936;
 Wed, 16 Dec 2026 15:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797435381;
 bh=WMiodabCRpxlshb+/KlUSR7+v48uh7KsglEZPaWESpg=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=HKOJU3zvtaMGenOFqjo+Ob9fY/WvIEKn/r6vKAgEkbNhieHjFkflDXqMmYzvoV1Hm
 T1UDhbOQ1tUmGFILmq9y2CA8fYbLRifWJAgMxzioomseNYcepWoI05prwx7EQ1jMSg
 TJ2cNM//9FG4eKnrLGKORasiDVRJwa/Uah2VO4I6wDGLplekUiwKxvAUkECiT+rPTZ
 ltzVaJkAvYWK1ZQlbu/PNgbG5FPtXwlIQNo2H2HLVa+ySqTPXG8Zl+ir9TNkn+BkBC
 RrobEb/LMl2QMnM5WnGUiZV0Z34/oF99wbh8aJV8YkXSmb5tQzKu/Bp0KnpLem2AAU
 IIip6pLMCsYAA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: Boerge Struempfel <bstruempfel@data-modul.com>, "NXP i.MX U-Boot Team"
 <uboot-imx@nxp.com>, u-boot@lists.u-boot-project.org
Cc: Jagan Teki <jagan@amarulasolutions.com>, Raffaele RECALCATI
 <raffaele.recalcati@bticino.it>, Simone CIANNI <simone.cianni@bticino.it>,
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 Tom Rini <trini@konsulko.com>, Utkarsh Gupta <utkarsh.gupta@nxp.com>,
 Stefan Bigler <stefan.bigler@securiton.ch>, Heiko Schocher
 <hs@nabladev.com>, =?utf-8?Q?B=C3=B6rge_Str=C3=BCmpfel?=
 <boerge.struempfel@gmail.com>, Boerge
 Struempfel <bstruempfel@data-modul.com>
Subject: Re: [PATCH] configs: imx6dl_mamoj: disable SPL_CRYPTO
In-Reply-To: <20261216-bst-main-mamoj-spl-crypto-v1-1-0f1c8823dc76@data-modul.com>
References: <20261216-bst-main-mamoj-spl-crypto-v1-1-0f1c8823dc76@data-modul.com>
Date: Wed, 16 Dec 2026 16:36:18 +0100
Message-ID: <xhkdbecbhme4t.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Boerge,

Thank you for the patch.

On Wed, Dec 16, 2026 at 16:19, Boerge Struempfel <bstruempfel@data-modul.com> wrote:

> The SPL of imx6dl_mamoj has less than 200 bytes left below its size
> limit, so even small changes to code it uses, such as the ChipIdea USB
> gadget driver, push it over.
>
> FSL_CAAM implies SPL_CRYPTO, which links the CAAM job ring driver into
> the SPL. Nothing uses it there: the SPL device tree has no CAAM node,
> and the job ring is only set up by arch_misc_init() and the dek_blob
> command, both in U-Boot proper. Disabling it saves 4992 bytes of SPL
> and leaves U-Boot proper unchanged.
>
> Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>

Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>

