Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CDF606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Yk04RweY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVztzFKl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7893E8214B;
	Wed, 16 Dec 2026 14:05:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ypqX6B8eK7mT; Wed, 16 Dec 2026 14:05:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AC0CE82106
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429906;
	b=o6yPD8xtyDsJc4McA2Xf1e48IQSjfaBfSPJ5/G+0rBPaPTtFbMd226PS7bgZ7DRwK+SY
	 tELitT3TdoCHu2HUyjALPfaBiiFpV7lyD/GUs7KSl5NhGpVYupMLfkuE/C0424vnclEWQ
	 iAYV+qJgaKGoplRsWJhA2vjyeAN2aXYJfvFiHLDXfxoGFXHgjiR3h0f33jiAc/LNwJUck
	 55RiknYcvSN6Ak/S8gLiOF83elJPUE+p5vKgahqDE7GyFmyCMkVw8dDKFjtfxvU4DInFt
	 YqLxkLTszELiaG5lIp4jVs7l7TyO1hVLecrH+hc0NR0HXjz7nelb3F6FMXoEsKMbMNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429906;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=K14h6xCYQyCuKF1rTWplZnR+dvjHpiJLcDEDoCF+vF4=;
	b=ZDxIrkv2uu/7vzQJgOaMfRmGUeU5ZafohIg+1Hko2H377o6UwsubGryZ8UOQlfvrp7Om
	 WBEHGUfjIUCy4OYXmyHcrcQKN03DrjMeUk9X4yuDwYArZm6iEP3X4ogiAChBTffoG1Gyt
	 4yloOmCuuKV3BcFpmuSBS71j/fGja3rdkuXYB8aq3vtP5atAQoIjZbZ/g5vwDAxN1TTyT
	 yVzZNN8UrfEtZKDkPSZ7pYiWrARbI8ruPghsNX5MbryB7Gm5t7Nz61RAuUPIWNLE8W+px
	 Kd4LOhVnbRPk6vU/xg9JUKzVkmNYT5kjpyLmjUafsXpM06XcMrJyxd94K2Gk+zd+7AQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797429905;
	bh=K14h6xCYQyCuKF1rTWplZnR+dvjHpiJLcDEDoCF+vF4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Yk04RweYZxeCfLbEJZElO5TTLYx+tt8N2rZgWrUgEHq21qJ+CMUvNcUU0SGwYtxS/
	 NGHhBogFsiugrM9D2hMuGNGHCjvUG/054u8bxUPqCkPrSDynpAk6jacnj6OjtQxn9/
	 2opZ0Iqw54SxCZaqCdrySwxVx3sBxZk/8frjhYM6T/JpOdW8c2cn5GAHKW1IijQmBU
	 wsBQU1KnphizOq5i1TPgIf08CC0rFvIyfdaAqLGuvqX5PanAipMBrWhPwAeYzDyV+h
	 uGQWdrnuTqzqzAT0i/D+pT1Ik1HKHvxwdwZ8zQfuMAGqDdDb9wJupbtZhpYE2LWpJy
	 tpEUDVYX15/tg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AC0CE82106;
	Wed, 16 Dec 2026 14:05:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 128804AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ECBA860858
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4kFNQ0n-Ct5U for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:05:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3BEC760809
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=fVztzFKl
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3BEC760809
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6B2F1627EE;
 Wed, 16 Dec 2026 14:05:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5DE41F00936;
 Wed, 16 Dec 2026 14:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429900;
 bh=K14h6xCYQyCuKF1rTWplZnR+dvjHpiJLcDEDoCF+vF4=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=fVztzFKlaP6LrxQyauIrXEFg1g+bWAnDK+Os97t6SWut/kzoEz61CFVXvu7jIpsmb
 pfsLdH51P4jQppFmMt/nNvZ3jDqMQF24zOCGcwgah5q5M4CrXb+XqD25l5tmv+yk8l
 lhu+rmCUkaninlCw0iTgPrzL1KwLDcwluef2bsq00rKkuSu731fOBsIZQTFOJBK4OA
 TvGyfN2+qXJhEwMbQkmtYPmR0Wr3xUqJTzshYiTBAIykRls4D57FsYlSinOQVniShg
 Xwt3v6jMv307OnOBWQGLHm/fAWUS47mQQFN2k0bVCmESQZ5nhPI9YVBf3WC/XVva0Q
 KzyjgQ9QkhUsw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 2/9] pinctrl: qcom: add driver for shikra SoC
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, lukma@nabladev.com, 
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com, 
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de, nikroks@mainlining.org, 
 jbx6244@gmail.com, u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261207120226.3658324-3-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
 <20261207120226.3658324-3-aswin.murugan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:34:35 +0530
Message-Id: <179742987545.2855751.15027606528406414751.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=673;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=lj/EN43rx/70ZtK9hOhOsSYBOR2AOi9B6aUZ6gVXi5c=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZtXvtWHbl8nxQMYnXKqPK+qVytb98ga2S68Vtk/yP
 sp6WuxuRykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAEzkyzOG/44XOBeerVt3tN5h
 60LX6b/L2itdtR3CLz/8doIxfdKHxlCGvxJcskGrzAXD+Ct0PI4qKukcuL53si5r+9Ua65ly/X5
 O3AA=
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a Qualcomm TLMM pinctrl driver for the Shikra SoC. This driver
> provides pin configuration support required for enabling peripherals
> on the platform.
> 
> The implementation is based on existing Qualcomm pinctrl drivers in
> U-Boot and the Linux kernel, with adaptations for the Shikra pin
> layout, functions, and groups.
> 
> This enables proper pin configuration during early boot on Shikra-based
> boards.
> 
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
