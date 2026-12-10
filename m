Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0F5606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 22:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SA1luJDS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+XCgo2U
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F14140D46;
	Thu, 10 Dec 2026 22:23:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nDBEp2OR4GCV; Thu, 10 Dec 2026 22:23:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6B27C40D40
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796941383;
	b=tc4Eh2vh35cpklp6pztwz5agb2UxpwGYhYEi7S+fExmWx6l0Lad+mNiqoFKKV4ODwsos
	 AkouY2TX0CS/19FLWmNce23VQcc9FTTYnPUz8cVddri7IoiKIrFR6AxgtSdgOlRbaHQNw
	 77LAAUbp1+xzIdXhjzNuJv2jsyF8jPvDsteOzYMm7wg7z7sdnZMK/hdEyb8jdaVK310Zf
	 otVWUt5m7Q40kT2DCdMof7yqxsHOYcblz8B/bwPR45pZdoFKXh6Y35IIOvrk3TC8lcGmo
	 wX2soFS2+h8ZVLUCjgk5INLxw6qzfz13ypvjift3S638hmEHOBpIpLBedfi534VHULw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796941383;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ihdG9IuXz9MnPAxWRFe3gTPSg4UEAac0Dwuswtv0y5k=;
	b=FMAv0yOYJBYplxwtWMm/NA5TFCxz3nbvtyIZWmupcn0EHl8YAIUoYn6LcIp+S/qZ8Lc5
	 ecua363KPJQTgjKGtcZyaNZEBmx78Lj31zejoTfrNtXFfO6KqZDgV/UNDJBHysxNt8gU3
	 YdAAjGrfOUr+OdYqqbWL9Q2OxYM7AsTdF78+ST8n41zTzeiE7GHAa/ZmzlAcmyx7xVIcf
	 ZbsZQ03gYF8m0Qt6TYzGjFIYR/usDCAKfaBf1iHUoxlJIFRjuPs40JoicEoMytKh8ZBTA
	 KQstdtQTJmql+zj6ZpCHVPv9xaBeRc3U1Jlw/EHGdpM9vf0HMMfKvF1xxzUS/MgVM4A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j+XCgo2U;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796941383;
	bh=ihdG9IuXz9MnPAxWRFe3gTPSg4UEAac0Dwuswtv0y5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SA1luJDSaXLeUIXIpCfBwIkadTNpO8pZ+hCBD7ZcvqBEPqqJkJPenUEer6Ii8xPfW
	 AXN481OEgGrQTfJNlbIsxJ1dOtPlL96ORy4k9NJ2w3D7eU04bzHLYYCP9gSqkf3G67
	 k/TD4B2PLpQwVmVcfQqAtKqD+Pz7ev950MemF7aRhRFxG8IjX8rW4/T88jpV/iq7GD
	 oeQRgbd3UPio3IlWGB/iF9GFKeSeBhC9+VGtN+egdABmbbGzA0YYj9cMKCvsLdpkJM
	 LZMhGUHs9Ar6OSA/i7OYNusY7NpDEfuCkgtytcp76XoOFHbx8YC3GEDilvu0hE8wQi
	 aWbd862v2hAcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B27C40D40;
	Thu, 10 Dec 2026 22:23:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1E909426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:16:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 04E9240CC2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:16:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2NUlYEKXCdPi for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 20:16:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4ECC640CB9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::730"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::730; helo=mail-qk1-x730.google.com;
 envelope-from=dolphine1209@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=j+XCgo2U
Received: from mail-qk1-x730.google.com (mail-qk1-x730.google.com
 [IPv6:2607:f8b0:4864:20::730])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4ECC640CB9
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 20:16:30 +0000 (UTC)
Received: by mail-qk1-x730.google.com with SMTP id
 af79cd13be357-9495c633eb5so11639885a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 12:16:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796933790; x=1797538590;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ihdG9IuXz9MnPAxWRFe3gTPSg4UEAac0Dwuswtv0y5k=;
 b=j+XCgo2ULKnWjgEq32MhApllKp39qbT9xrEssihV1YkX9/V7eUOatCIGdDRMXvGUWn
 70Ddp6bXD32qkNzi6yR+XQNZVf/4O+d91raxTn5meVYifTgpXZhrstqoepngqiMlzS8A
 3DO8J3FScn03zQ0lUUiby2Wk9kLeXP9WtEv+jt8bYHrclCOnsnZGPDnbNtPtgOHtQX7s
 sDG4drwNcF8QCuitJwMKQGuMS3D2B/GxMYRmBFLjFv17lZqR+sy6Qh3SdVZ9KB88p2o3
 vOsskhnLhRfo2DKHhg2Gnj6KbHL5HLoesfXxRee835IBWAWCoykf/OAdxgPyPggAFqPb
 hGsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796933790; x=1797538590;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ihdG9IuXz9MnPAxWRFe3gTPSg4UEAac0Dwuswtv0y5k=;
 b=CtZshzqiyrgXOPVzGg6t/aMkplh2iPTUXwZHOiUzEKS3uXXWQ9SdXMCMFu2AUm5KUb
 rAKRjxcwjiG6gHxU1spEHS6sCZZZ+WB/DAmz0hRqdaR8F530cFgf/fbYNtXJ6g4RFPWP
 B9gNEOQdPKpwZ1R+G0HPmWLHRgmUwm1ncLs0HSfMh2k3M1L4WRgkyV2I+iKxdz6KIFlS
 d/EdSKbK90DkBET870WyTW8WxYdhI/YdjNz4SQoPRHRq2DwcY5yX3ttdFWEnZG1TWntN
 qLI5D9VozXuHog4XfxfKJzixCkRQCiAYRWt4I7JB/xuxt17SiptAGBX3Fp1Jsa3eiy/q
 JwPA==
X-Gm-Message-State: APuU4Z/ugh83DMXjOegJC7RDTCY4kwFVxMBPKJtmCvK/fuzaVdCOiXKe
 qWaA83lFDllKS4Ez0xYUx7yQ4UT5KMjP+zJ65LkbryTAF1ZEME8vQItY2/k/+CqH97Q=
X-Gm-Gg: AZFdTZf0rWhekTDHgJgvMNdKsy/uHuPO8eQdN7/F4LTtMnVGTueg6JIdomMuH/lamFx
 9WXlzgiWWJ+NZhjE2b0sMtKmODV0t+kioDHNVV3KyYdy8jZ5yNOsvePBH9jDIFiebLkwLvX0hez
 1d31oemg0KWKYLCkGoMuu18TYIB+WmdyhLjcjcQiwPheYKFMUmRRwFCeO9SDBTvHucYRcRvwlgs
 N2dxgS91u1BTJ3UupvdbsuDQjjHprBjKb48+p/FFbChXXNP4PhhNprABUzW3i+zveHPgMRa+WD+
 RwZD0SuYsMM6igYpb0F0oigEbl+5F8/6l+7oiXzybdVIAV6mZM3e4LQXodSiXTQPo0l9s1n7EPO
 +8VUVBwKBui/6QPnz8z1QZhYIZpFrsG2EAIfhyxkk3RTQ/0q+bnsGoneMwLTTXijr5FYImyxao0
 L8EYQDyccetWCmLSXbmgE2TuwhEyavGn8MsZnKyFKuspKLUyxrrguiU9PYs2GUYz8sP2KHHjniK
 9NeMwD4yWG0LQRjJZGNpeq5wcaOhf+DWaktuSq1E7VaD24fjAOhRK316sb7+UQzX15J9JG+KD3/
 mkz8HWjqLPsWeL0QjmWiz9IS3p12XTTutvO8W8zZGwZVyvwZQ0Lul0UCqp4O/LWRs2WR1VQ5wDi
 7maCOvmDuRIJCEiX1zLCGXscsB59SdHV2CN20ccY/PIvs6cDztBSnFOzWAMw9lDvXKaUHiD8wOC
 a5fYI0ofoTztuDV7oSbXBGDKGwB2VFqQ6YmbRb
X-Received: by 2002:a05:620a:46a8:b0:94a:ffb:6efe with SMTP id
 af79cd13be357-94ae6f48176mr20902985a.65.1796933789715; 
 Thu, 10 Dec 2026 12:16:29 -0800 (PST)
Received: from MacBookPro14-2 (ool-944bab15.dyn.optonline.net. [148.75.171.21])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94ae4c15f4asm46288185a.25.2026.12.10.12.16.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 12:16:29 -0800 (PST)
From: Shi Liang <dolphine1209@gmail.com>
To: james.hilliard1@gmail.com
Cc: u-boot@lists.u-boot-project.org, dario.binacchi@amarulasolutions.com,
 michael@amarulasolutions.com, trini@konsulko.com
Subject: Re: [PATCH] mtd: rawnand: match the full ID of the Toshiba TC58NVG1S3H
Date: Thu, 10 Dec 2026 15:16:22 -0500
Message-ID: <20261210201622.3135361-1-dolphine1209@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-999b3cac40cc@gmail.com>
References: <20261209-submit-toshiba-tc58nvg1s3h-id-v1-v1-1-999b3cac40cc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 22:23:01 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

I have independently tested your patch on my Seagate GoFlex Home equipped with a Toshiba TC58NVG1S3ETA00 NAND chip (physically confirmed).

NAND ID: 98 da 90 15 76 14 03 00

Both builds were based on commit ddb50d58ee013903c11cb9a8f066cfe0b845b842, using the standard goflexhome_defconfig and booted via kwboot, without other local modifications.

Unpatched baseline:
- Incorrect OOB size of 128 bytes.
- NAND environment loading failed with error -74.
- Reading 1 MiB from NAND offset 0x0 failed with error -74.

With your patch alone:
- Correct OOB size of 64 bytes.
- NAND environment loaded successfully.
- Reading 1 MiB from NAND offset 0x0 completed successfully.

Both builds reported the same active ECC configuration (1 bit per 256-byte step).

Your patch resolves the regression on my board.

Tested-by: Shi Liang <dolphine1209@gmail.com>

Thanks,
Shi
