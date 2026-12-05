Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E98606A31F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 22:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oNS/9+pM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTFeOaSQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 41803605EF;
	Sat,  5 Dec 2026 22:09:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZKgA4W7Mvrgx; Sat,  5 Dec 2026 22:09:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9ACD760603
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796508558;
	b=m35hSn9/3B4dGMA86D2kGv9/U+OSyBS1pKh4d+Z+q35xAHApYE6eF2fVIB429B+VQsXG
	 rcXSVRXNVRVWMuPj69e74N9nKEhVcU6TQLY6EUyMozh0Utwsk+R7zEtCJNFaPsi4Y9EqD
	 OmydQwFq/F2x15kGm7+mRS7LsnYUv9QXIA6Srwm+XxTOStpLgqgYlGoMgaOMQCbgzvoIq
	 mWCLWcuyTsD8GN8ES0EGIKtV0fCk3OiOuo4juchO1NdHnCzWfT764fNe7xg3Q1mUzrwtp
	 VxJuoNF7rfVSq8TasqSrQDdHJ1bmOQB7SGx/xR1UP47SyOektcMUhdLovHY3u5slUXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796508558;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=/zDRGNrmxWxFroxS3mii/ilWh0wM6fhkWlYha+yztlE=;
	b=s//xsaCvCwYYgsjBq8XemWK/lMs4jcqWgEGI/Pe3W76RXzYm849s+4WOsRNxBKSfQvN8
	 HmuH7B5CxovBynTXr0RuWNyAFJEqcpc1L7bWzFTpiGEU5UTSTWfLI3AN8AsU0OSaO0MVO
	 wJcMltFLBi9oMG6yLFAWUTbaFUGXvFNX00xqULX97cm/TggPRzTXxM7VJsmveGLx3w63k
	 P1kuCWcTNIQVtvvaasW49FDJPrgZf59ILaKQbwW2fNQCmogeky2NPy+L+/j4BDMEbEKqT
	 rrMKvQnFF6DCl+XWMWZIWFKLDYtk32ToWYCBMKVL6M7e9R5EUON1GQtjzveP8nVYdaQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796508558;
	bh=/zDRGNrmxWxFroxS3mii/ilWh0wM6fhkWlYha+yztlE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oNS/9+pMHsAVxayaxYH3BWs0ElkVZj9OA7BtnJ4QOOlA6cRGR1E0enT32vH8ELUx6
	 ZkbIpZC+XUcRpvLsMw1sTV4zZaM9m5fptbobj0WjHtV7jNevhqE5s6V+Zw6RRPqe3m
	 /9XEGDq2nkEuwZKylNqEEuUDCQ6i98JQrMLhhGZpTupuU57gmMzlBkeRgK3BPM/q2v
	 8q81eD780dnTAjU+hqp62ky2ppP3hF8b9eFIYrRCDSDuHtcU1kPvgi7e7GRNP94KJ2
	 XFX6PzUaCawuoG5Sm+FmQAmryRcOVpNk2npCqRDoccSCzV9359SHbczMF2xxAbQ0cI
	 B9j7/bejGfOXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9ACD760603;
	Sat,  5 Dec 2026 22:09:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 93370325
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:09:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 79499405EF
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:09:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VA8dYrcktkLf for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 22:09:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B2EA405ED
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::130; helo=mail-lf1-x130.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pTFeOaSQ
Received: from mail-lf1-x130.google.com (mail-lf1-x130.google.com
 [IPv6:2a00:1450:4864:20::130])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8B2EA405ED
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 22:09:16 +0000 (UTC)
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-5c1a3374400so1561216e87.2
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 14:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796508554; x=1797113354;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/zDRGNrmxWxFroxS3mii/ilWh0wM6fhkWlYha+yztlE=;
 b=pTFeOaSQJlgKpoibzFtx6DcRK2W/ny/bJEDHW9AXd5BWQo2DkGUBdYtES8R6jw1Xey
 ZoFgZiPeZ9GAK67HadFNBiWJNhnC3RBvFSHWPHrV31+2ZrB2CS8Z257/rUrBb1MoVnn3
 s08dx23o4oR1QT5/YgkjtJLlCBvb9aIz3FQ6KtTKioiaBffhqOZCCy2YzUqcu+uN+VDC
 5GBHyvDRH2U7PTafANjcMeXyQ74Ik6TFaKP18f2xqcPjg4kYnrZRJBGqBCvPlluqXXKY
 ACxljL0DHYpZ5YmoH+UwnJwCVaudLTzc1WBG1di3DSnkGsHjQJLWIRqxOOtcVTF6aBsU
 9IUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796508554; x=1797113354;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/zDRGNrmxWxFroxS3mii/ilWh0wM6fhkWlYha+yztlE=;
 b=mMMwpVmJY6QCMc0UQZ9oRBnvvPSRzqeu9QBm4frclTTmXbYlJciRbZzzC6K30DmmNz
 qxonQHg+87MnKCk7O4CfmPfhCpl/9EAjYBBJiUndDbacHQmUlmnFd1A84ZUxtnkZBvxc
 MTEdStJ8ZnyVY1mzvEUJDyOHU7p6Af+AbTm6MN0hhKt6Rcf+gThyz0zD/JoT1CMWOYYn
 kSlSeB1fDpoDBof4HM8FnsdWonm4SsxkxoYC1wTfXdAK4vgaIpxZs/9XstD2ECM9xORg
 w8R1IsbDPYD+9Mb+I5/fcvH+Ey5X0UyDbzg1zpmD+OMfhMeMpYn3fJeIIJmt35XCeB3e
 VKcA==
X-Forwarded-Encrypted: i=1;
 AL+hErG+n112/jKR/sf7SQjYrq5hrTfA1QtyeNlJx2n1drBrwG/ozbvuB6WzUnOy/L2H/hI6T3Prk3E=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uELWFNQfP3ZcBdEtmQJxi8Lc51+xv5ojmYuwv/th7cDN7+cDGON
 +XK5K11/HwcPlOYFrx1UZVokYOQoVL1wa4Trk2Iau+/g593teyoqIBGP87H3tFEAvi2vzp1Vpua
 f96scnzgqzwvTjoa5g7J2FHaA/fnt1xc=
X-Gm-Gg: AZFdTZdAIerGYZKIXlCBAv65yFoHBRX39gqDrJvsNtVvRjOTz5nB7NDaKTQVW44Plyw
 Mr4gOZ5jEoHFKVL2PbWr3/4qL41GzTiXmHc6o6P71KQObpplWnjTltBMbqajB4+pvyA+0fthWzq
 sBsHxHdYg+mWK5fsS9cOFDTCr01EQzcYDKVjeEjVFM+BN3ojgiFV0i55Do7Z4thg5592HbvO91L
 KOpFfNtWL3hAWGteeA0VjqcFjWP/PNXkQaiEttbQ02lo68KM9274y8ftGaxw+fN2y0/DnTwz47J
 utJ4Dl3d0iBf+o0cTtj7ZtpyP9C6hyuhdu/aFfO8QLtMxLlDQO0fUSbMoXVWxPDpUMEAtW1+ild
 6gpfynxVTHni16t30o6gLUBB6SKZHYDuueWVNGXejSgyciYlQsF12Zd8dH4LKXEU3blwazzuUJ9
 JIdLrpKmoyIq/Woeu0XpKe5eXHeA==
X-Received: by 2002:a05:6512:1317:b0:5c1:4beb:c7df with SMTP id
 2adb3069b0e04-5c3861d9105mr1472791e87.62.1796508554025; Sat, 05 Dec 2026
 14:09:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795694935.git.nora.schiffer@ew.tq-group.com>
 <23fe2cd1fbbddd0f91aa8956256df749673c190a.1795694935.git.nora.schiffer@ew.tq-group.com>
In-Reply-To: <23fe2cd1fbbddd0f91aa8956256df749673c190a.1795694935.git.nora.schiffer@ew.tq-group.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Sat, 5 Dec 2026 19:09:02 -0300
X-Gm-Features: Aa3M54p71JtH5R6n9QdVdSy7-kdDXaIePIIjqZXrzcCPQo6OK5Vz3VhPirKdA_o
Message-ID: <CAOMZO5B+-zZE9sMbRvw=ZopFdd0CXwB-hMRx7BX4TeZPSRvXvA@mail.gmail.com>
Subject: Re: [PATCH v3 3/7] power: domain: imx8m: update outdated Kconfig help
 text
To: Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Stefano Babic <sbabic@nabladev.com>, Marek Vasut <marex@nabladev.com>,
 Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Tom Rini <trini@konsulko.com>, 
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, u-boot@ew.tq-group.com,
 u-boot@lists.u-boot-project.org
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 9:24=E2=80=AFAM Nora Schiffer
<nora.schiffer@ew.tq-group.com> wrote:
>
> The help text incorrectly stated that the driver manipulates power
> domains via the ATF, which hasn't been the case for a long time.
>
> Signed-off-by: Nora Schiffer <nora.schiffer@ew.tq-group.com>

Reviewed-by: Fabio Estevam <festevam@gmail.com>
