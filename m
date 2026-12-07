Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10FC606A33F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 17:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=u+EAPpEl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8B8SpPg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BAB1A60746;
	Mon,  7 Dec 2026 17:10:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Sz9Vk98lacmQ; Mon,  7 Dec 2026 17:10:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0837360715
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796663455;
	b=BGVPu7gmRrLQ5B/8Bq5gZdpqtT+8ACDxOfGxjgsaEMXGEpxc/Lw+o0oMY/A3cFsCs19j
	 HDUTuMA/7ML6Y97EwgxLy/Ut1YhkLR7FtP2se8FqUYWrLi4hioUtJQlIif7+CzykEwuGa
	 k7CDuo/y/+f6+6MIINO7jSOWFCUvXp4KhijIEY0gqV9PohJHT7ka2w+kiYtbizqrbuoBT
	 2HdBpXn7nO1SgCN2RE00LkTM8s8Q/8bzQATOLMdvS7Bsc5l3DM/R3bU3kofx0EOHi+mHk
	 4y5CRHONDt2RruUV4EH4IqMTla1IysbtENospAQ9TRRuUWkg6uss6CVnljNefS0NVEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796663455;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=qWMdLbMIkSLAuBTDXWNywgeLXNL+PmNV4gxI+OobdX4=;
	b=XVon97VkWlnxpNMJjl01Woif6f9qS1JxNkHtWHMwFD8zL/hW/AMznmoaADUygrgUsI4e
	 T9aQX82F8ebUd6aPnWYHtgbE7Ic2H6+HVpKDXfDSbTfQoTpAQRYgEnmDpJs9Cv2FCYble
	 CVneDFGpENnwDByHmR1HoRVP4tf3SoabEFOte8P1OzYO9o83BHsce+ZdfjB0PU58KwFZH
	 n/gLXfCNOzFQPn7YXfR9vFLHHEbUW7p9ssXOJhqBU8o7S04Xo4hxR1K2lXsDE4IFQ28wf
	 nYwWl1jAP8R9Jv921Fcy/e6Va0jceWdPVtzpOpmNBr294F8bHFBq/cviCPBsI60s1xw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8B8SpPg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796663455;
	bh=qWMdLbMIkSLAuBTDXWNywgeLXNL+PmNV4gxI+OobdX4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=u+EAPpElwm9/eH/pEgv6RSsJW330pwE7wTArqprt2ijJ1GiqbqV0h49CKMehq+3As
	 QAGxZEIk6foCKWEtWn2X0YU3ngzfiSI1AcUr1Rm5X3kHH3SFvQN22GZ8Fwa84lCTlZ
	 dWbTdjYNVArr9vCjjoRwl25//MlIvFgpiP8bnxguyvspbmnjTr6aNzvyD5piZMB2d9
	 glnktvuLWAfUOKbO/EQVz74E+VtESBRWZAAobWQwiu7LKVhk3IJbgyEVmuTGIf4QaX
	 D9F26lnbAyZAAgOc5jAaFiDhZlHgApVFYKPWc5k3Mbq2lY2knY7TNBKBr2MTn2jEVo
	 Cmh5B58NYlBiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0837360715;
	Mon,  7 Dec 2026 17:10:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B0EEB372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A19B660752
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lmGHnoO-UBbg for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 17:10:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 31AE36073F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=mehmet.fide@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=y8B8SpPg
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 31AE36073F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 17:10:42 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso23247995e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 09:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796663441; x=1797268241;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qWMdLbMIkSLAuBTDXWNywgeLXNL+PmNV4gxI+OobdX4=;
 b=y8B8SpPgkMpocWg40AIzhTea5SMGePi68HetYfYKIQ0q920oDE9ZYYxgFVHrhDe+w8
 0Zu5KQ/B2NdeSX8BeErIV1hXDCJFbC5/hNdsqZQwS5QSY17eW+th5P7I5Wob1frhLvLl
 Q2Z2XhoKTI3wAnvxZponzs3BqjszWomxyIvJUB4fRmKzIH0Cz/NF+apaxZ6jVfS6I+pS
 8+yVSBbJ6nFbUDGzH9CA88OFppmjv8mK5fd+yCbEGL0qqp8sfynxKxS/E2FO5mNfzOQd
 gi64nvr8AvS7EflNCqXnUabsqfUhIW6AeGnGq2ydatXRqlkiJCvvm4W0ikCoHdzFwocp
 1cOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796663441; x=1797268241;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qWMdLbMIkSLAuBTDXWNywgeLXNL+PmNV4gxI+OobdX4=;
 b=O9DnW7AR6FpJue32QUBUzBBKxNqCkQ1GNLzC1XWYfhNMH0FARFQZnwMcCTG4wFQpW/
 9Ghxa693QH+ibtcGaEUzG+xTdEIo1D1fqs7ibwfioVXoKCofoKCauh1L2hr1h85Q55gA
 YBt+1aCzzcwFGCgbXKXfmQsGHbWpKqS5NIWbpH1eHjUAqI2dz01GnIWHoHITcZErsvtR
 Z3GGfs4mGax2qnIYw4ZUut4T8HtLfHHMidE4W6vRwIoEel5u5+Bcqte66lGfHY1BOTmj
 w4dZhmmmyk9xK6DPaKlrt/2Nkj2rvjTmzQzUHtRJAS3UT3XQuFE0sk5LICAlNTo+5xKo
 LrGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF5g9baKtS3FWRDdCpoH/d0Okp+vk3xwMWuSA+8c6bbBAej9GI0katcHe/m3HX3N3WFPev5ywY=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+t/uPMnNE8DtjA8GD2iqhF8ilgl8eVDBiZuGFebcAe0wtp8vfF
 4lhb9roO4PCbuFEwwtOAEjVBDxXiuGlw9tFllF5EkXcwjHo0H6iFP1d2
X-Gm-Gg: AZFdTZcuByBrZZ2p6nPJ3dhmjtcLsiSxsXCTUYt0Tlcy0evkEmcuiGKBFGO1SrUZGQj
 kYkL89Pv1w2G4sc00lid2LgiI7+Ou9oo+ppDHoKgKDgTci2k/6Rs2Bnx5YbZ/HosEZypD3XIhjJ
 U0Hb+PYHz9h0/lppAxvYfq8SLuEG3shmtSZ8KCyRD6r6qzQe2uOKZ7QBUSIeNT3sFMHpVUGcpbh
 FWR4kjDpfq1cN/Tdh8SOSRfsknp2SFvUSB0Qx4Q/R8tqeZzWCzHUXotGS/KpPk7BTacKvDq//Uw
 2UO+YkCpNwYmKuvMHSqs2gOgVct3Rx9kFdMaX0NdjFyx/6b+5t4Z10Xyun1uFQYYDjczJvBPUFR
 pMt9ndnLbi/PtqxqJy8iRwWOe9U6o8fD/c3nrWWW+E0z344YaSxju/nYqlCxugIqrzRepV1KbAS
 3s10M0uDWnCks7lRn9B+60Sfs1SrHmJtVl2MbqTJR2DTERdiDYEQJ6yo8IhL2TcFYCyjlO724JN
 FHRlgvAgYpR8IaYye9pYsSSxxMt8c3JXinQKtEblZsQmlqyJRbIrRkd0z3OS57fSJdVLj4mLqkA
 90jLPFppxyizW5rdaBgxocl2Xiwt1PQZrX6vdg+1QapsgRGWLmIyWura
X-Received: by 2002:a05:600c:a4d:b0:4ac:86c9:b09c with SMTP id
 5b1f17b1804b1-4bbeb8cafa2mr228833085e9.13.1796663440755; 
 Mon, 07 Dec 2026 09:10:40 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06aac323sm4642815e9.0.2026.12.07.09.10.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 09:10:40 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>
Cc: Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: [PATCH v3 9/9] colibri_vf: leave the USB clocks to the drivers
Date: Mon,  7 Dec 2026 18:10:29 +0100
Message-ID: <20261207171029.3605814-10-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207171029.3605814-1-mehmet.fide@gmail.com>
References: <20261207171029.3605814-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The drivers enable the USB clocks now, so drop the USB part of
clock_init(). It also powered down PLL3, which the boot ROM leaves
running (bit 12, named POWERDOWN here, powers the PLL up).

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 board/toradex/colibri_vf/colibri_vf.c | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/board/toradex/colibri_vf/colibri_vf.c b/board/toradex/colibri_vf/colibri_vf.c
index adf755707f9..2ef78a5e47d 100644
--- a/board/toradex/colibri_vf/colibri_vf.c
+++ b/board/toradex/colibri_vf/colibri_vf.c
@@ -132,20 +132,6 @@ static void clock_init(void)
 	clrsetbits_le32(&ccm->ccgr10, CCM_REG_CTRL_MASK,
 			CCM_CCGR10_NFC_CTRL_MASK);
 
-#ifdef CONFIG_USB_EHCI_VF
-	setbits_le32(&ccm->ccgr1, CCM_CCGR1_USBC0_CTRL_MASK);
-	setbits_le32(&ccm->ccgr7, CCM_CCGR7_USBC1_CTRL_MASK);
-
-	clrsetbits_le32(&anadig->pll3_ctrl, ANADIG_PLL3_CTRL_BYPASS |
-			ANADIG_PLL3_CTRL_POWERDOWN |
-			ANADIG_PLL3_CTRL_DIV_SELECT,
-			ANADIG_PLL3_CTRL_ENABLE);
-	clrsetbits_le32(&anadig->pll7_ctrl, ANADIG_PLL7_CTRL_BYPASS |
-			ANADIG_PLL7_CTRL_POWERDOWN |
-			ANADIG_PLL7_CTRL_DIV_SELECT,
-			ANADIG_PLL7_CTRL_ENABLE);
-#endif
-
 	clrsetbits_le32(&anadig->pll5_ctrl, ANADIG_PLL5_CTRL_BYPASS |
 			ANADIG_PLL5_CTRL_POWERDOWN, ANADIG_PLL5_CTRL_ENABLE |
 			ANADIG_PLL5_CTRL_DIV_SELECT);
-- 
2.56.0

