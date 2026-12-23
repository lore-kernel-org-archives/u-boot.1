Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A1B606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 11:31:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Nz6PoJlG;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=ia2pZTFX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CBD2F80EC7;
	Wed, 23 Dec 2026 11:31:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u3h8aicr1xCp; Wed, 23 Dec 2026 11:31:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D84880EBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798025470;
	b=Z9TnFYpLXsdTRp+iTbu9VCgoTwvZ2qD63oLM2nDphTzSlpvCUvjjQEhhXLgut0DoNe7E
	 iawiIpWCFrkGJ2+5uJO3XTOejQGImS1h+klakyDcTqBCrmqLs9dLQ9UWdN+IfjNfOHZP0
	 ozUKjFAPotBvE9krVAvQ26ohsH5vbXCpmzvM/oJ+NoblG7MbWxpSKZ3ad2zxjnPHxX8XP
	 Sf5mZ0RFpKZtIM12VsxKVQNk954/CRkrjcrsQTc2dG8ZwvJWg9DPZTBIPc2ohLM8VPBHo
	 OHNR99obceMRSbTCJYh9rWqpoJFf59oLxeAv/MRoymjsRhnqrA5goeM5K5NHAWf0foA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798025470;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:X-Virus-Status:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=eqRM+C9a4gTt3x9BmquQ7Q9kNBCcoGko0SR26ajyZZc=;
	b=TuVFUsKvPfyGb3VMAi7iGhGy7IjxttpU/4u9OcNze85zTays1krzNwJ64bqDp+4Tfaba
	 ppog0Zs9X8vydSPUJi4Lcfvnk18fB9Bk8R1hF04KDczExViIZMaoNDZj2QI4EIjfadFu+
	 znToYtYne4XlbE97ggTzGBRX+gH4dA5y2bjJ0+22gaeoAZFYj38VtLqzDoSh74dxfGdfF
	 ZmNDLEm9p4CPteS97uxEdE8TjXhiAAgvavu0HfHTbgQu/wc6pNba7SjYYDl3xAUwGz/Kg
	 zPq5Q1Q7Mad+t8j6MU4hdPWg86ncRCaQbDvQurXnyMqv7nfKCoTtgn6F7P77fyuotIg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798025470;
	bh=eqRM+C9a4gTt3x9BmquQ7Q9kNBCcoGko0SR26ajyZZc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Nz6PoJlG/CmEU0roaX5YRvnApkq7hO3gaDJ8gix5tUadwDOY9SPgPWQSHeTAV6h4F
	 wEK5zFzPQXD/ieuU4/DqZ+QK2ICbKD0dcyv0lN1esw2A6j65BuPsEghHvAyyFjkIWQ
	 Zg4/JKkaAykt7Vn6fZQAOCWDZFX5etnJJTHIRsI9TU/bFWy6tRLtsXAOmfJmqP/C81
	 3N1dzRgYGz2QUfeUjAQS+6fiofUXX4yNWl4kiicWBRnY7MWY+N+bAQXAFIyEwmkWtT
	 p9rE+0HwrQc2CQNJhZYoNlyptxtdyYiPfbG1AfXFFRyO0BpbrCjnSznSsRD5rM7N4b
	 VfyXctDwR643Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D84880EBC;
	Wed, 23 Dec 2026 11:31:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AF63C352
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:31:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ACA13605D4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:31:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gViEvE0jy8fM for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 11:31:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CB748605B5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=andre.przywara@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=arm.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256
 header.s=foss header.b=ia2pZTFX
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CB748605B5
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 11:31:05 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 3050783EF9; Wed, 23 Dec 2026 12:31:02 +0100 (CET)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by phobos.denx.de (Postfix) with ESMTP id C7F618056B
 for <u-boot@lists.denx.de>; Wed, 23 Dec 2026 12:30:54 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=arm.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=andre.przywara@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 63DEF152B;
 Wed, 23 Dec 2026 03:30:51 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 760623F85F;
 Wed, 23 Dec 2026 03:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1798025454; bh=D0JwFNAN1J4VqBvVYkvBSZH43giTR0S9DZH6zp/xhcU=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=ia2pZTFXic4ASsV87R3x7SvEjKJ1UX4r/vCQ8m5mt8AhRyjiPTcgQsLwi9a7idbko
 Qid2yorww98D8kRJH/E5rU349AYfKsJhVXcK12XcgvF7VKkeKWTka7+jleTRQalYDZ
 G7aHFMPAyA9zO2HVXlxli/mJ275+nd1yRmiyfuy4=
Date: Wed, 23 Dec 2026 12:30:06 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Peng Fan <peng.fan@oss.nxp.com>
Cc: Alastair D'Silva <alastair@d-silva.org>, u-boot@lists.denx.de, Hans de
 Goede <hdegoede@redhat.com>, Jaehoon Chung <jh80.chung@samsung.com>, Peng
 Fan <peng.fan@nxp.com>, Tom Rini <trini@konsulko.com>, Yixun Lan
 <dlan@gentoo.org>, linux-sunxi@lists.linux.dev
Subject: Re: [PATCH 3/3] power: axp: Extend AXP318W SPL support with DCDC6/7
 and LDOs
Message-ID: <20261223123006.2c5c450c@ryzen.lan>
In-Reply-To: <ayt1ogRrAr7jlN5I@nxa18884-linux-1.ap.freescale.net>
References: <20261123011534.1692975-1-alastair@d-silva.org>
 <20261123011534.1692975-4-alastair@d-silva.org>
 <ayt1ogRrAr7jlN5I@nxa18884-linux-1.ap.freescale.net>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,
	SPF_HELO_NONE,USER_AGENT_SANE_2 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 15:17:54 +0800
Peng Fan <peng.fan@oss.nxp.com> wrote:

Hi,

> On Mon, Nov 23, 2026 at 12:15:34PM +1100, Alastair D'Silva wrote:
> >Commit 61c2f29bde1d ("power: regulator: enable AWP318W SPL support")
> >added AXP318W DCDC1-DCDC5 descriptors to axp_spl.c.
> >However, sunxi_board_init() still skips axp_init() when
> >CONFIG_AXP318W_POWER is enabled.
> >The Orange Pi 4 Pro also needs DCDC6, DCDC7, and ALDO/BLDO/DLDO/ELDO
> >rails during SPL bringup.
> >
> >Add ALDO, BLDO, DLDO, and ELDO descriptors and setters for AXP318W.
> >Update axp_set_reg() to use read-modify-write and skip -1 OTP defaults.
> >Add DCDC6, DCDC7, and BLDO1-4 Kconfig options and wire AXP318W_POWER
> >into sunxi_board_init().
> >
> >Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> >---
> > board/sunxi/board.c     |  23 +++++++-
> > drivers/power/Kconfig   | 110 +++++++++++++++++++++++++++++++------
> > drivers/power/axp_spl.c | 119 +++++++++++++++++++++++++++++++++++++---
> > include/axp_pmic.h      |   3 +
> > 4 files changed, 229 insertions(+), 26 deletions(-)
> >
> >diff --git a/board/sunxi/board.c b/board/sunxi/board.c
> >index 3d1afec7c66..299faa890b9 100644
> >--- a/board/sunxi/board.c
> >+++ b/board/sunxi/board.c
> >@@ -586,9 +586,10 @@ void sunxi_board_init(void)
> > 	defined CONFIG_AXP221_POWER || defined CONFIG_AXP305_POWER || \
> > 	defined CONFIG_AXP809_POWER || defined CONFIG_AXP818_POWER || \
> > 	defined CONFIG_AXP313_POWER || defined CONFIG_AXP717_POWER || \
> >-	defined CONFIG_AXP803_POWER
> >+	defined CONFIG_AXP803_POWER || defined CONFIG_AXP318W_POWER
> > 	power_failed = axp_init();
> > 
> >+#ifdef AXP_POWER_STATUS
> > 	if (IS_ENABLED(CONFIG_AXP_DISABLE_BOOT_ON_POWERON) && !power_failed) {
> > 		u8 boot_reason;
> > 
> >@@ -598,6 +599,7 @@ void sunxi_board_init(void)
> > 			pmic_bus_write(0x32, BIT(7));
> > 		}
> > 	}
> >+#endif
> > 
> > #ifdef CONFIG_AXP_DCDC1_VOLT
> > 	power_failed |= axp_set_dcdc1(CONFIG_AXP_DCDC1_VOLT);
> >@@ -614,6 +616,12 @@ void sunxi_board_init(void)
> > #ifdef CONFIG_AXP_DCDC5_VOLT
> > 	power_failed |= axp_set_dcdc5(CONFIG_AXP_DCDC5_VOLT);
> > #endif
> >+#ifdef CONFIG_AXP_DCDC6_VOLT
> >+	power_failed |= axp_set_dcdc6(CONFIG_AXP_DCDC6_VOLT);
> >+#endif
> >+#ifdef CONFIG_AXP_DCDC7_VOLT
> >+	power_failed |= axp_set_dcdc7(CONFIG_AXP_DCDC7_VOLT);
> >+#endif
> 
> Have sunxi board been considered to use OF for such configurations?

This is for the SPL only, and we don't have DM_SPL for sunxi.
And all those PMIC settings are only for the really required rails,
mostly for the DRAM setup.

But since the A733 DRAM support is not there yet, I would like to
hold back this patch until we really need it. I haven't checked what the
PMIC default for those rails are, and whether they are really needed,
but for now we don't need them. This can become part of the DRAM series
later.

> I would avoid lots ifdef and use Kconfig to define the voltage values.

I completely agree, but the alternative (DT driven) would be much more
complicated. I can look into always having a default value for those
Kconfig symbols, so that we can drop the #ifdef's, and handle the
decisions in proper C. 

Cheers,
Andre
