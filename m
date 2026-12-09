Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE41606A32D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 11:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Mv9vu2OT;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dQkErY6/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E7EE3403E0;
	Wed,  9 Dec 2026 11:58:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pvOpbvnWaAxL; Wed,  9 Dec 2026 11:58:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4646D403F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796817523;
	b=fVYkIrAQ+XcdFpSrWyDH/2y7Yk9zctK/wgelcJPol18axGgktrXBe4SC78fp02q886oe
	 xE4zwnaUh0wTu6P4zGWj7OqVJcyv++dyFbuQ32teMrBMPjlWANHw/f8yyZCoDaLQLI/EK
	 yQJOsfld0RNM/2PHTLBmja8ZZRnyt/NxZQbx9x/d1JtZvjrkFgsb/CE/RbegFOJcTc1z1
	 IJAuAaCKeQE1+gvujmoqz2Uh4GqfpSaEaOMzhhXrLA205Mm5STp1/9FGwxZ1z/bZlEqwI
	 mvOI9VBTP8XEtyZgImbdBaQGadYFnSSQ991qt72171BoMSmyU/WOwt9y6gYSG3PjJWg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796817523;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=hzId3zecKvrk80pwiSENuVAXXsr46cibzIFpTP48044=;
	b=qnbZuPyFzkElf52K9Jt7cbrQ3oMedG9BWUQ5TbKR5qJinC/NtZnIrAyccOXtiXkReO8O
	 Tb1Lyg3McAJC3OhgiD5sl1whYzGYYNIkGwizLYmurui2lpiRW/7QjjsRqWzKkJvQvzX0P
	 M+/I2GJDu11sZBl3tQsHLEjhNKyc/U7QvJV5B4axLHHLsoW22sg64F17fl0ZT1jW87YgZ
	 kZwQSSLh64+Po+GcEECM36WU0qp4YHghFTlCy6kWfJrIp4Mdg1ZXmf0Ti6TOrAT8pxJPK
	 4tUJb12DYt16SIowvN6ZoXD+vd5MT9zo19r1uIBRVFrYgNXCQVADM1MMIfGhQF4Bzzw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796817523;
	bh=hzId3zecKvrk80pwiSENuVAXXsr46cibzIFpTP48044=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Mv9vu2OTaxbtw1Bp9tGHIQ2r2tDu5gA6LAvY4PXgkgLe1TWm6YgfqyzRqffEqSIvM
	 FIK9VMLTKQXeuTBRI8cK78M028Ul0t1sqHvmO8r/hq/Rw7z/wN15sxsqJRKUaOaMch
	 H2gG3Se0Knn+ceA3d1rqUwnI8cMPBIIO5Q5eRJjN6F0aSy65ZvD5KGib7J26yTYSiU
	 n+bOEpje9fFafPDYEMwjg/01zvxytlVKYTfXM0QkNPs/JGH/4uPzKFRyPChD1LD94s
	 uY2NQdqr1OwnbyA5ey+N8r7/2w3lceiLGZLzHqbTX7XSy1JQtQuZMo1qprL8Hj3I1h
	 KoYGVcJAYmtTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4646D403F4;
	Wed,  9 Dec 2026 11:58:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D7011BF
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 11:58:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E6BCA40105
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 11:58:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7Bs8xLcr_5W1 for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 11:58:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F245E40076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=dQkErY6/
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F245E40076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 11:58:38 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bc0b0c5eefso6267505e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 03:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796817516; x=1797422316;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=hzId3zecKvrk80pwiSENuVAXXsr46cibzIFpTP48044=;
 b=dQkErY6/PPJq5wQPeQ+i4MwUeR+qNkUh25i2Afsr3MmVXe1c2d3pt4Msd0IUT6sAgT
 mz9/kz6Y08y6fUcYDp7UbRS1fNHaJoswTp9+0Z0aGbHDifjxWaLLQcD9IIbX+7P2SQh9
 oGSaJUcP6TRGf7OGqIzyZIcIvy16ntvZ4HS1qkPfq7OOMKpDWmDItfVwJRun2yiqqROH
 nD3IdJSRpyc+YnpxeLpgOHMqEGiEeHHSWF8Nj84P/UDnjfjc6JoSexupfc+j7ScRoGYs
 9nia4+3NKMOW891eU+cNz3ZYOaDp82iiCkrP9EFC+N4aMr3nnjwbWRiUOzAR550NE1gv
 i+9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796817516; x=1797422316;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hzId3zecKvrk80pwiSENuVAXXsr46cibzIFpTP48044=;
 b=rqFSX1+iZgseehWSCWjj7xDAdaQxaL7wx7iRoxmDVMP57PYaqff4bf7d9/wo/xOtpS
 5seE4mB5cQ8TApANMT872tPQW2N3D47H6YtXSvd5/KuJtHm8CNfqDEREc4ADEAh0W6Hi
 moFtterN0nstA5mF+BEL1p4VWMbXJS68+JFCVMw4l2uynmTGsd3UeI70UFtALkcHOdrK
 y0lCS7vHV0Tks+n44XQw8Z0ABL2GKTQHzTlum0rAV5IOLrfJPuYzDvUrO4j11h1sZM1R
 BV8m7tjVoHYR2a4Ysu5gH66g01kbxor4rNWc8FAn6R71Amldbab74SUaRfFk/ph6DvsG
 3y3Q==
X-Gm-Message-State: APuU4Z+hhcEQ3TK2vxRopnw1qK9+W0EV91pR2Ga2M4g1heXglcgJ1BMq
 PkZFvGep6LUi8n6Tlar10NICp9iyCfXG6NIMnQaBKne4Ftm0R7l83/sYW54EsqQPxec=
X-Gm-Gg: AZFdTZds89pvcxBCxs2j/HFagBKLMlqBPJ7L4oUnoOuTDjvvP7ZLUYgUPvRgSQlw8uc
 Nde6JouZHwOXwNvxTS5rUr+iAtWjjWerwGzDDw0eB5GPXQPowXqUJMw/nfzk9Gl8GBRhVP8YqEA
 N/N9inu5ctKSpZzSAPxiGRrWeBkXp2Dnh7JdowI6atQ5WggO2Qkw8VGlsUb3M1VWBTx+0uNXtUX
 h9HDOtF3uY0v6mItUC0nIghqwDG+BWv+AS2nNJ+fLXI63MVl6tNxTYi76+eTxGF68wso7yRac45
 ww3Dk4EzWIlQvRDcoLRsfQ72jmgx+7kVIetXUDUMCm0K6ts+19FBojUCHm+Ya6LEHG7vFJ0yKDr
 LFI9ZhoSXPGaLeMGcd6SAtAXshhqo+CBTgdkYTmVKwV9y0gB/6m14kGVWRPcVOk5BDIML4IoboD
 Ec7wtQk/dasXoVRaWpoWatD6p4R/UDoXSZ5kYD+nXWz/pnBII1pytJVQIsAil/2n5LnZdcphyw+
 gwdaV8B/3nq8OXFQf/w1ULBlZXmkZAE0n5GqF2gbMWdMsoT6fdrrNDqjsxepHtg/B8R9tcYYRc6
 58Dn6HMjIUCduI4HsM2CaPHsQEfYnGhgGw5Y12NT5b0E6UsV4Wk=
X-Received: by 2002:a05:600c:828f:b0:4bb:be79:2d with SMTP id
 5b1f17b1804b1-4bc0ed48007mr44911885e9.12.1796817516100; 
 Wed, 09 Dec 2026 03:58:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11cf9aa0sm33000995e9.9.2026.12.09.03.58.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:58:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 4/6] ufs: add SpacemiT K3 UFS host controller driver
From: Guillaume La Roque <glaroque@baylibre.com>
To: Julien Stephan <jstephan@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 Lukasz Majewski <lukma@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Tom Rini <trini@konsulko.com>, E Shattow <e@freeshell.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Bhupesh Sharma <bhupesh.linux@gmail.com>, 
 Neha Malcom Francis <n-francis@ti.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Johan Jonker <jbx6244@gmail.com>, 
 Tim Ouyang <tim609@andestech.com>, Leo Liang <leo.liang@sifive.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261209-k3-pico-itx-add-ufs-support-v2-4-e56f07aec547@baylibre.com>
References: <20261209-k3-pico-itx-add-ufs-support-v2-0-e56f07aec547@baylibre.com>
 <20261209-k3-pico-itx-add-ufs-support-v2-4-e56f07aec547@baylibre.com>
Date: Wed, 09 Dec 2026 12:58:33 +0100
Message-Id: <179681751323.2323793.8005703106186733453.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796817514; l=697;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=72lCkbAEJiySrZhUZcUXFZomgDsnURINbt2B2o6HawM=;
 b=eIJGu2p9KSxpF9dAZOxRBkX+o2jUEErrwihetildIg2KX7BB18Z9BfB6cNJysQKXHcqztFBRe
 O8NsuOQvNrcC1b6rFNJpItPTJqe5LwYStZHMKfx0BG5uJfWEKcvsNah
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 10:03:34 +0100, Julien Stephan <jstephan@baylibre.com> wrote:
> Add support for the UFS host controller found on the SpacemiT K3
> SoC. The controller needs vendor specific M-PHY bring-up, UniPro
> attribute tuning before link startup and analog tuning around the
> power mode change. The M-PHY supports up to HS-G3 on two lanes.
> 
> Ported from the Linux driver posted by Yixun Lan [1], keeping its naming
> and structure to ease comparison; the hibernate, event and PM hooks are
> left out as U-Boot does not use them.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
