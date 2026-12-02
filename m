Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B07606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 22:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tdAVLWYb;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XOVvH75i
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D6246FD3F;
	Wed,  2 Dec 2026 22:20:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W_RiJ4qWHfyO; Wed,  2 Dec 2026 22:20:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 804AB6FD76
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796250039;
	b=TrbViWtsjs1uGFE8lD/IVzzDOGc9K/PuzzlUx0JY9eUV4XXhuxgGGJiJikSN9j9uEMVs
	 Lj98KiZgxjSvMGlogCrv7BELwUhmSeB6Jp+awYyWOosMtWgWIDyLznmdlpOSBvgl2mTpp
	 qPsrnhQZN4vnmSdJLWHM9uxWh/N83u0z/M9wMhyTi4BcgtKTvkGnm3CtlObdcW3DF2IpA
	 jp8+876GPW6u62ijlzAMWhaxcbU7MzXYkCIZytVkmf2O+8RwY9jZkSNVWSKVe7DH8J2EC
	 OIF5exI0cp1I3lnRHnXWhAzpCZWa6h9qNDhlYzo4z58mrzbvVCWfnOoooYrrNj4rEhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796250039;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=h8pP4guoVasAK0X3tObcVYeeFu+ycMImyIMwBlXJCUg=;
	b=iKbkBn7kmQTlXKHsWZNk8/PF5XzeEacX9XziydK8qfsnPD7iVfs2XRun0Z9bsUojHpmC
	 Y5QEjdXEgAyAIrcFkJzW3YyyRmPIl6sz842FaSYWmd/IxzbDtWORwJWpiKI9gNs4UyTm8
	 bxp9nx6DuI9ANfo4mrfaFxfZFurPWdJQUunE3FJH8NJBvTahiLgb9Q+PddEdSjwq7Z9k9
	 DKrpQ12fcIYgwvuU5ArDz+9QDG6dPdWFtf5rCQLPUZEj6jsb05vPvhsF9iAFPJSVIx4v6
	 3Qn6kZi6Apqlar9R5LVmhkvtcLO39frGluWp6MrAOQ6+MADMBduRLYnYj9qeQtRlCEw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796250039;
	bh=h8pP4guoVasAK0X3tObcVYeeFu+ycMImyIMwBlXJCUg=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=tdAVLWYboiZ66rOqqimCzv605uxkiHGvryF8qlR/G05iYn4a8HBzWQuPh1o6eOXpf
	 u0qbDX4q2jwqh7DG7uHYhXh27JrXfQ93tbyj3q/Ir2Y9lksIc9lH4NAIURGJWpktwz
	 Zih8Zf+cbIX5pCEIB6KSBnjERANVMuZfdUYuRsSEmQ1Ji921XxEaQzpwlmMUo4CX6x
	 qxlCxxyqLUktSIH+G6mgYDV6kl6WkrTdIeOONL175iI38fJ72N0SDhGif1wZupgKBt
	 3BxxlItlGV8VYeXlLR9ODrAGnTdcr7C0cxLYFkfpdQlYK6aPl+J98z4QWpBns6Jxx2
	 RR0/fQx3ep7Fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 804AB6FD76;
	Wed,  2 Dec 2026 22:20:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E2B352B1
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:20:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D467186AF6
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:20:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kn3yP10TRTuF for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 22:20:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E2A9A86B5A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22b; helo=mail-oi1-x22b.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=XOVvH75i
Received: from mail-oi1-x22b.google.com (mail-oi1-x22b.google.com
 [IPv6:2607:f8b0:4864:20::22b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E2A9A86B5A
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 22:20:37 +0000 (UTC)
Received: by mail-oi1-x22b.google.com with SMTP id
 5614622812f47-4d7034a99a9so8338479b6e.3
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 14:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796250036; x=1796854836;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=h8pP4guoVasAK0X3tObcVYeeFu+ycMImyIMwBlXJCUg=;
 b=XOVvH75ihTo18aVZ1hzO0ohMiJkf9X73GnOHa1pxTWd6pjzwIJUZdrzJfV4OWHd4aJ
 sEa82Q+d+Guw5cpc0knVmPhAdCS6zKs7RWcHJ38aOQ4AMCDWOEdrc4l2QiZvR3vF0LE7
 T1oYMMTHRtvgTqTnc8YDqNYvODpLErrHlQjZ2UiAy9RkaqUk3QEECaY9Xbr3dDcePbIG
 yxeug1Bd1oxoRnmsu5j99NSgc7oyUavtotVNKiSYXw6vizpl3jlkbzQVwvUd54X2QjUv
 +wYK7mMU1JXLjJD97YjJsH5ptDmd6LFUUMhay2cIVFNyT3EqAAbpT3P+kVf/gDI8r3Hi
 z+Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796250036; x=1796854836;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h8pP4guoVasAK0X3tObcVYeeFu+ycMImyIMwBlXJCUg=;
 b=tjUuKcQxUT/WqLOemomgG4IGuRW/X8xyo8ugwSHnZNnL6OimdHcPdinFKOK/J0KV1o
 sWxJXu94xicjelnkwODdh1lp9q4KNQVXHDT0baxDaXFRwu0bUcmu2H1Jc6wzUDpdTqJ7
 9DASxhAT2WBpwIuWCDpyO7coBiz0FQpYgCuZYkKh8Ls7p4RHEg3Xoq8jgkvumTg1JVLq
 DbgTwIs2qatl+nIPmRjSFVuxrVZxL5w/GuqAKus+TNj1jVOXqneqDIpoQ4YSjF22Ipcw
 tAaxGcA7kNgGfYiPXGt0Co8T5ni/Bq5PknTLj6u2PavgJUn7ihLd2gWiad7jR6TwIUm4
 LfVQ==
X-Gm-Message-State: APuU4Z+Ah5rUQIvEORTl2Ja3w9v1VwBfxm72G3a4VEDZ9FmbELR3DZh+
 X7aE7tKKLUixVxyXb/kODuNGKrkKPo2i1sKmILgYqvJQA9PyWN8jZTwmOTRpQ1mRtl4=
X-Gm-Gg: AZFdTZfK2KL2KnCsDSry5EGJI2s1Yb5b1dZZcpzDulvkW1YWlLK6st6QwrvfUkdWFP1
 d4NwTaVU2/c3hkiQFIoFEXKYp+i/3zqMwy2wpq2wREB2MLhddCE5CM6jDis3fuy+wRXhGmnpxN0
 pM0lvIBQ+ONgF6QzaDF0bfkQC7pNBcy3gtO4Oiub+UuHVE0TdTOv2lTvL5a5TK/pH7+/3f6bpOm
 G8WYBYgoHFCQOPeIbtq3Y1gBtlHdgbt3KMsla1BRD2mWz3NzfCLiHIjSs46e6l66uqoWfJRMB3M
 Ird+1UsDbfZH8nP0reKmt3AnLos8ww3a3suW8BN5ACyFofWtZ+4kS0e2AzHIT52SQ6zVQ7KnUpF
 l0ALVsfSqLOJcxXqqMAt7bBi3FeFY5a7p3J+kW2zoszClUOYaGmA8zumVSd5nvlXKnRQObEM5/u
 Nbjg+VF4Y2+VhcZ+4o1ZhWNkIB8DMf6g3EM/drCtZyjHlD3EE+BcRlyeZgXOi+RUAMkQPRGkMxi
 NPgdkufpkOglGSzbQHunaLckDX6e//yzp/vZyiSTZM/qmr+pOwwRS5GOY3DwvThHyDsm3d4uK4K
 lO3DcrkUeQE33xotR1E2renvw+1zNq7AcQ==
X-Received: by 2002:a05:6808:c1b0:b0:539:ad19:d0cf with SMTP id
 5614622812f47-57a09c11039mr38652706b6e.20.1796250036096; 
 Wed, 02 Dec 2026 14:20:36 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:9b38:c71b:5132:7e3d])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a350548ffsm29224451b6e.11.2026.12.02.14.20.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 14:20:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 0/9] spl: ufs: add UFS boot support for Qualcomm
 Snapdragon in SPL
From: David Lechner <dlechner@baylibre.com>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Simon Glass <sjg@chromium.org>, 
 Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 Tom Rini <trini@konsulko.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, Johan Jonker <jbx6244@gmail.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Carlo Caione <ccaione@baylibre.com>, Anshul Dalal <anshuld@ti.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, Jonas Karlman <jonas@kwiboo.se>, 
 Quentin Schulz <u-boot@0leil.net>, Kever Yang <kever.yang@rock-chips.com>, 
 Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Alexey Charkov <alchark@flipper.net>, Peng Fan <peng.fan@nxp.com>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>
In-Reply-To: <20261019-spl_ufs-v4-0-61432d0b258c@oss.qualcomm.com>
References: <20261019-spl_ufs-v4-0-61432d0b258c@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 16:20:26 -0600
Message-Id: <179625002633.3586051.4169591219116489201.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=921; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=Rc93SuadBul4E0azyF9qAftNJkW9Cv+M23yCg/BKLtk=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEJmqvHf8bG35hXlICxxSHeFCSAvvJzjSHH4fl
 nMiun+baTqJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxCZqhYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/Am6wH+wf1EK/iW9RbLc/GrPUAaOR6PCEBgoXKxG5+40r
 hLrC8vwlwQIjWWDsiIfpwzfsIlaHuk/v2C3zKjBdBIvcOCUAI23ipWUjNQbhX1y5r/hAf+C0fQm
 iGns9e3rI9GqDIEkehguor2vucHdGqrCeKk1R7Q4zYqDHYSB9AFdyAc8/cvM8ylPfXWwpymNDt5
 5uMw1vnFL+vBqvIpo+JtPd8ZOYXU+xtZtXl1mUmLOHFknBtOMrWWlma/TI2Ce5Bwh4ZU0mpTDnt
 tSYpep0Q7PmU9HTm/1UxkLarIbG1MwAKO7RasVU0UQZCDx2f45hmmLQZSOtFkQsn+qSCa3yU7Yt
 2EgQ=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-10-19 16:18 +0530, Balaji Selvanathan wrote:
> On Lemans EVK, XBL hands over to U-Boot SPL, which loads the
> TFA-OPTEE-U-Boot FIT image from a UFS partition. SPL_UFS
> currently only works on the RK3576 boards, which load U-Boot from a
> fixed sector.
> 
> This series builds the UFS/SCSI core in SPL whenever SPL_UFS is set,
> adds the Qualcomm UFS host controller and QMP PHY drivers for SPL, and
> lets the SPL UFS loader find U-Boot by partition name or number.
> 

Hi Balaji,

Do you plan to resume work on this series soon? We would like to make use of
the generic SPL UFS patches, and we can't get our work upstream without them.

Just trying to figure out how to proceed so that we aren't blocked indefinitely.
If you are not able to, perhaps we could make the requested changes and submit
them for you (keeping you as author, of course)?

-- 
David Lechner <dlechner@baylibre.com>
