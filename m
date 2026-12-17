Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC284606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:12:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SAr3Oikd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d9kjG0Ix
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D95560F74;
	Thu, 17 Dec 2026 18:12:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Iuv0yxvqj21m; Thu, 17 Dec 2026 18:12:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7977560E9C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797531165;
	b=rzX5Z4alNat7CHBUz7GnadUrT5J3pBsR5EIArP/3mgmNb95T+Yb/LlNbsR1Uz1/LpEtt
	 g5ku5AEOW4UBsj+xWn7SBtDcWvyIrvfjL0Z6Brz/SvnkEzC0hGi8KX2EVSIiSp7EmeimB
	 MSNtTBYgjyNVkIwu96tE/s+6JbmmvuFJftCxWHd2vqqSgoTPbCFxcM/+HiIDxQtQvb1Rk
	 HJc1Ve96bY/TTFbdU2qYrPItRu4zVy9czqJJnrDv8f5f0939Lf5f/7QQJU1i7zNNwLFTp
	 ibnMWo+LQ6LLfCUpNJTnjK3CSokJ9MF54llPS9Q9h0VBxL/6J1m22EaW+34ddCX7FmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531165;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wdWQt0Vpo3nx+ztnWBMpMC02g0au5lzeSNFYco65lwQ=;
	b=Opp/3BVTCN2EY/q4W7FILhQOO/+tvnnAO7jpPPKpU1dyzGThrgOptktzoQ4dbS50PR45
	 EqjpPpCvPXClRgzr6C/gcsb+xttgBpsGPF69UdpHRVCdWjZ+ZkH5AD8eU98OMtGjMMSg9
	 WZv2UOGASgtgRGta6TRypx5vfHxTLh/FcnQ9Or5Z7I/vU16CBCpJ+vMpafad5bC52irlx
	 TF9ghHccFuYFCWWY4S4lu0z4gGDVazYtUHc8LJxvlADGzZYxsFw9Lv0x8VmmilT1baesw
	 7jZNoBijQIGUNoabMwsDzzgbvz/ul2fqPxNGKKdWm5CFYQGaMx59RJfZibS+5s4Eexw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797531165;
	bh=wdWQt0Vpo3nx+ztnWBMpMC02g0au5lzeSNFYco65lwQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SAr3OikdNAYP8OCnBE53BSGwmthO0385/OZq0e2XkD31MqM6ySK+Y9rsQx6P07+Hj
	 n6IZyvoqUqllfGcd0CzuhNpd1mRR9GJfb4HvriaKpzsDGfYsWE214cp7wgXpCIS71x
	 8UHAw2FVhQvTYqvUkC/Ef/5Ly+HObp6RFxdksTQO29Pg+Da+OsdVWZQws1jS8wtmV+
	 NVHDPIGUsR3pPqHmvYxmTsOaFF/yvFCj617RigJjS3N5AWuNOZLzklVMu/5E1ZSWRK
	 qEU+7Sg2l80n4+m+2145+7xUi3RvtzR9eAj8isoGChUiKGnheoxpE0XDnqtNP8UyQu
	 x/avqSc871OAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7977560E9C;
	Thu, 17 Dec 2026 18:12:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DDF98325
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:12:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AA6A082109
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:12:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dq7ch-ImY1RJ for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:12:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9B13581FDE
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::22d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22d; helo=mail-lj1-x22d.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=d9kjG0Ix
Received: from mail-lj1-x22d.google.com (mail-lj1-x22d.google.com
 [IPv6:2a00:1450:4864:20::22d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9B13581FDE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:12:41 +0000 (UTC)
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-3b02426c82cso10274151fa.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797531159; x=1798135959;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wdWQt0Vpo3nx+ztnWBMpMC02g0au5lzeSNFYco65lwQ=;
 b=d9kjG0Ixj6HzdUQ3M2oATCRznruqBgQ9Iwyhvyyo2k+nqDW1sei0xatqB79jUZBdHQ
 RBwVmMk8dAicxn4H2MZjueWUhdRTfVvTO4VAEECVWasUBjBbEKj4zNh+defIhckV0sM+
 TZa7SzQsjhXivmBlaRcxAPG3VOlcx9MqNhQHOCJmOW1F7KU79bMLi3/2fi2O5KOXTztE
 v/jSn3XxckGASHs0gEH5pERSN9hBinzipWlXPSYWMvd3Kstuk3INBsoyqk3nV5xENMM2
 KrIOolNQLHPd+Fj4Rrr/RXpd7/d8ioQX4zMVYEGggMfyzH4QGeU0cGW4y4gDqDP9E+Mu
 m3iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797531159; x=1798135959;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wdWQt0Vpo3nx+ztnWBMpMC02g0au5lzeSNFYco65lwQ=;
 b=pAancQYo+5Tm48SAcsTdHeP8y0XXLi7dWC+4peTGJciFiOag0WH72hVcNSdDIef0uw
 apDt8ALyeurnYletkZZYHiJZsHjVHqtsArGYuSRDu3li2NYIHYBB5mwLWF7u7rVCdQB5
 RHH0e7gdUhTp7i3IcjHNpc93MnuRnExt4luko3vhnIYmxdZUXYcMPm6N1FttxNZn2ULj
 k7PyNBFwY4qFd6aFkY6+9MZm6xINj/2uidd5S3RAo9L0VwbIwHkbHBDmq7QC4zVhwhaw
 wBNF1worS6DEZeX7zC+T2YAZhwel/B+yy4NBOaRNnQByYau7UjXYeWEOzByNJSk73tPL
 pVrQ==
X-Gm-Message-State: AB4q+uEn79oaaZ5MFvfcuDA5bP/b6SX/oocmEKuV4sJR3P/4en9kYTH6
 cbnvDCze/bjEvebo4I9mPR1IvzIwZZQ3AxsYpBLJUEvSrQ++PxT3g0zlRrTl/3S/FZlQ2grsn3i
 fRE4GDSLVo0waKesWxbiFDt6vyvlwyGI=
X-Gm-Gg: AZFdTZfF7mFgNDcmvwpnGlOIqyhGx//ZZjfJndMGCcgX9e4teluhuz+bLMja6FkrhW+
 SO+wcUxMQQpSAOEVOawDYlA9YGkXouyHnsfuW1QW4zjvO0BVnyOLpN+7/d3QGiRepc+BvtM65OS
 hJrHiTK8JY7KbDmRwbktndsD0R/a90z4dDpx6EKl04pH7EFO/q4y4pYz32Hxi1aXNZKY4hor8pJ
 /EXRxQ6XFri/tj1rAUXp0B2zkcnLtuLpECowQ0tM3eVBdT4jPIPdF37n7yjxS7lit9ihoyqcBy7
 tP9tTnw3Uq+iwCuxTMzoWk+2ppsrhj2kOzxx4MRmV1SwHEwfGhxJ+JS1tiaK9qi5IDO8Hp4aCin
 zapygQfvR40mkAFVNWfGT8d8sVB5hILz9pVw8ixlKnO8w0Dx/jwoF3sI5yi4oJTS0Q2L7iPGV//
 xHIJA1VhqeAe1Js24P296j3FhANvk5tHy0gmzqZJ2t3LYcYHo=
X-Received: by 2002:a05:651c:996:b0:3a9:d9db:61b0 with SMTP id
 38308e7fff4ca-3bba689c10dmr6915361fa.24.1797531158971; Thu, 17 Dec 2026
 10:12:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217162901.770813-1-iliev@ronetix.at>
In-Reply-To: <20261217162901.770813-1-iliev@ronetix.at>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 15:12:27 -0300
X-Gm-Features: Aa3M54oynGo1ee8E8EH-akzMdWqSmd_k8CQPWXKLCaCWni6RHm1xExeZ0FCXa2w
Message-ID: <CAOMZO5AepDSrH5BCy5OzKfium0666g90cFseCJ5fk9HqysqDrQ@mail.gmail.com>
Subject: Re: [PATCH] board: ronetix: Add RNX-iMX93-SMARC
To: Ilko Iliev <iliev@ronetix.at>
Cc: u-boot@lists.u-boot-project.org, sbabic@nabladev.com, uboot-imx@nxp.com, 
 peng.fan@nxp.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ilko,

Please send a v2 after the Linux submission has been reviewed and at
least applied to Frank Li's tree.

On Thu, Dec 17, 2026 at 1:30=E2=80=AFPM Ilko Iliev <iliev@ronetix.at> wrote=
:

> +
> +&A55_0 {
> +       clocks =3D <&clk IMX93_CLK_A55_SEL>;
> +};
> +
> +&A55_1 {
> +       clocks =3D <&clk IMX93_CLK_A55_SEL>;
> +};

Why are these two entries U-Boot-specific?

> +
> +&{/soc@0} {
> +       bootph-all;
> +       bootph-pre-ram;

I saw your Linux submission, and none of these bootph- properties are there=
.

They should be part of the Linux DTS, not here.

> +&usdhc2 {
> +       bootph-pre-ram;
> +       fsl,signal-voltage-switch-extra-delay-ms =3D <8>;

Why is this needed only in U-Boot?

> +/* First PHY probed. The reset line is shared with the FEC PHY */
> +&ethphy1 {
> +       reset-gpios =3D <&gpio2 29 GPIO_ACTIVE_LOW>;
> +       reset-assert-us =3D <15000>;
> +       reset-deassert-us =3D <100000>;

Why is this U-Boot-specific?

> +#define CFG_SYS_UBOOT_BASE     \
> +       (QSPI0_AMBA_BASE + CONFIG_SYS_MMCSD_RAW_MODE_U_BOOT_SECTOR * 512)

Is this needed?

> +#define CFG_SYS_INIT_RAM_ADDR          0x80000000
> +#define CFG_SYS_INIT_RAM_SIZE          0x200000
> +
> +#define CFG_SYS_SDRAM_BASE             0x80000000
> +#define PHYS_SDRAM                     0x80000000
> +#define PHYS_SDRAM_SIZE                        0x80000000 /* 2GB DDR */

No need to add the comment. Just declare it as:
#define PHYS_SDRAM_SIZE         SZ_2G
