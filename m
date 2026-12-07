Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34E2606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=b6PiNvxZ;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Hb6xqtO1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5C1FC40754;
	Mon,  7 Dec 2026 16:55:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CxbUthQcVD5k; Mon,  7 Dec 2026 16:55:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AAB784076C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662525;
	b=r3M6ImjSLqzYrX5CPn/Sm2wzbkTQc2GNAJFlWbClW2Ex5HB/AP3Ddvi6A/o3aE04J0Xm
	 4VVbJGh5lA69PggknFyGfVaHaTF+8EpHY+vrncgFLXaBxoO+OuVCa+OKm59TfdtBiqZrG
	 0lyNUbGbWfZUMqwwmG0kycPnfB/5rMY1UYG1TnmTGXWngv2G7qbADy4QDCM/h0NFcckDK
	 h79u89fH3r2Y0t/M7fu5T/Jj+ZEuxEu8Hx3hL3ccR1/hbWWo1XiXMkdvW9uGauKkalyLp
	 4Y8JiAE89G8JsRMs4yIFG0LKoXng+H3tAZzLl/y1qc3PPFETbRLPRty5G0pOOu6XlVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662525;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wR9k5LXAW3WgvphEwuUyr1K+Mr2Emkj3HV9kkuYPGFM=;
	b=QzsYMzjbtvnfELl7ULSp1ZPbnTJoZRBiN/I6De00UXtb7QMXLyJT+2snMFbY1DghInNc
	 xvjL4p/tcb79rGwjS29JzqG4hrKE3ql44VBb90Y/AYant3OTofHrihNuhBQw+qsqqwB4h
	 y5nZxmmMauUCxs3YasroOmcYEbO/p4e8xml1cU+fb4j1YTYB+wWPFjvbaofD0OiaeglTd
	 EB5oBDap4eLHhsPMWGeKQYVSa5hKzf0sA9DZFAWv+fUfU2idYJEvjsZVL5lMUTrETYBNG
	 unYw0xoMfIlzAWU5zc3YWX5wzraErttIQ/u1MxzmCcKHedOB63S0oWSb87vV0BGQiDA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Hb6xqtO1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662525;
	bh=wR9k5LXAW3WgvphEwuUyr1K+Mr2Emkj3HV9kkuYPGFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b6PiNvxZuzLk9F7CiCR3zQ/92yD07YIbGXWjYtw/qwenH9Ss/MMG0dGdWSK5oR94X
	 Ais3CXbVO6GmnIos/guP9Nc0plD/IdMVs0cqIKigVuz33uauxyYwjyH0bwYXUWP2W0
	 ab9uFOSHQQOwnp5c9C3eFHvaDJs2HfT6MnWVix0uS8LhR7SMDtYDyh9+965AHSeTj6
	 +0jrc3CZ7xTZuQY613h82OKFUicxG09yLFOeVFc4e17P6LfXvoslydXrkTuDpZp7n7
	 /+tXF8IVQt9u41qHfH4f/YXBVVQZsl+c2vNaic6Dux6gXJg/ywgI9tx02KkMK3uLBo
	 axFh8MS2ky4fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAB784076C;
	Mon,  7 Dec 2026 16:55:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1BA872A8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0CFE04075F
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B_VUCrjhkDUJ for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C336E40765
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Hb6xqtO1
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C336E40765
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:18 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4a358881793so2096729f8f.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662517; x=1797267317;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wR9k5LXAW3WgvphEwuUyr1K+Mr2Emkj3HV9kkuYPGFM=;
 b=Hb6xqtO1gNpan7zTDl3g9XZseXnzHTQC2xbCmRw4YJTODVekEbKjjuDdw9OL0VhVdo
 JwDDMCKPkOm4lHCxIq1t2dAEOyEKLPaCpGvDnz/6mj5OUmxI6P2zkkYxr+SWkT0WfhwJ
 h6aPEMARghn9QpwPjnCeiDPP3UzXW05TLpHfs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662517; x=1797267317;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wR9k5LXAW3WgvphEwuUyr1K+Mr2Emkj3HV9kkuYPGFM=;
 b=d2yOp+F30iR6HCQAzGEtafzNbfALbhuHB5fGWb5k02/S7xZFrQomOI8jmmu1efC17S
 o6RQ9gMbp9ZixMnJmygTsY5DM8fTryNE6h7bwLEYtdqWBg7YPpMTtnUBYlHdY3Q586nH
 3e0HoFmY7OFPaPciKOa7jMeouzYX/BP2xh0Ara16SZFYLmyEeYvM66nRyPpxbQC2RQ3k
 JJHAq8nm4rTzMP+21nmN7SpqgYsh+zcygkR3HZX6edHZiPZZ4JPopVlkYBr23eTUgaPu
 2B3CDHOKfCH8yKc1GJ+8b+4RRjj7TTlRr2bMehT4kfsJSx5b3+ncHGm/Ce73K9rcaTLm
 YrAw==
X-Gm-Message-State: AB4q+uF1D/8q8PU67PnNDrm1Yk4vajoH9oPDrqYODWH5xwqn+kaR9cO0
 FrqMzpD4dGhMyUmbEXb3Bs3ArP3E61nCNRrWjXxKrKjtst7k8lWGKFTrt6212VIpiV82kHu4zU1
 YRQ9j
X-Gm-Gg: AZFdTZcyqlWtTjSI9k7yoQ0CvXoUXwns1dVrdZ5DdMl8aJw+AJCK86IObqhQWad9wOs
 Uwnv1IjHDVyaGv1i/rbRuBC/r6QaAQtsIRXj4pdrau0UJfsErBXBGXkxhaLtwQ09wO5SPaMec09
 V7yYmv85k+yULhgZnZKyf4FnrTiWCbEgWMgUfxL9ouC8jn/Q15QYxr7pv0dkVeGbHC5N50sifG9
 msaILACFzNHLu3zgvqCdmnpw/0GHUYWqSnb2AZD2JK3OwnUZn0rOGO2GwkUcBlN6kdZGNbyEYSn
 m8MSJCGJS3LTEnLTvy8tMI9k2XEtI8QEdArwV3NvD1D1s8mjxh6VozQaIc/RLdJEIKbCE9JCIIS
 gXxAl4BWEjsgXMReSvdNp65L9mjWRS2fwD0tRBvVqvqEKy4dz1Kfu7Vxui2mf6taxUZAW4Ix07F
 h/+UOrLEFyMp5E0ffZvcdaENaw+19Tqgl46ls1+UW3gJQ1ePMX3TLyV16wPe5X4k7C61IpFtzCR
 mU2pPZcRZas2CFBDP389MBq9vsSZ8SADs5bfAxPpI4c4jwBgdJivGBu0dX8uFJlImmr/eNb17cc
 5w4hLX6577lPDJqvz0cHnFoMcM9zUH582lIogeAMkb5AHuWWKkYsmH8BmpP5eOzmTio3gGUpyXI
 qQwqVFIMMlVGyHwR6m/m7ofAB1AH5lfTa+XJoRT44uZvO3+PPEf1GfbJSMRuj0vArWGzYmTbQAv
 dLoye9yHHAPfgDlAYFPxukniXydQ==
X-Received: by 2002:a05:6000:2907:b0:4aa:8da8:4bbc with SMTP id
 ffacd0b85a97d-4d1eae45516mr22492480f8f.36.1796662517031; 
 Mon, 07 Dec 2026 08:55:17 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dbf82ff3adsm4717316f8f.19.2026.12.07.08.55.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:16 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, Fabio Estevam <festevam@gmail.com>,
 linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Ye Li <ye.li@nxp.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 07/12] video: Enable DM_UC_FLAG_SEQ_ALIAS for display and
 bridge
Date: Mon,  7 Dec 2026 17:54:54 +0100
Message-ID: <20261207165503.1402830-8-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
References: <20261207165503.1402830-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michael Trimarchi <michael@amarulasolutions.com>

To support multiple display or bridge devices, enable the flag,
so we can assign the req seq via DTB alias

Signed-off-by: Ye Li <ye.li@nxp.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/video/bridge/video-bridge-uclass.c | 1 +
 drivers/video/display-uclass.c             | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/video/bridge/video-bridge-uclass.c b/drivers/video/bridge/video-bridge-uclass.c
index 599090141e4d..ec2b43002a74 100644
--- a/drivers/video/bridge/video-bridge-uclass.c
+++ b/drivers/video/bridge/video-bridge-uclass.c
@@ -156,6 +156,7 @@ int video_bridge_set_active(struct udevice *dev, bool active)
 UCLASS_DRIVER(video_bridge) = {
 	.id		= UCLASS_VIDEO_BRIDGE,
 	.name		= "video_bridge",
+	.flags		= DM_UC_FLAG_SEQ_ALIAS,
 	.per_device_auto	= sizeof(struct video_bridge_priv),
 	.pre_probe	= video_bridge_pre_probe,
 };
diff --git a/drivers/video/display-uclass.c b/drivers/video/display-uclass.c
index 85dac12a197e..1bf45a8e5d29 100644
--- a/drivers/video/display-uclass.c
+++ b/drivers/video/display-uclass.c
@@ -78,5 +78,6 @@ bool display_in_use(struct udevice *dev)
 UCLASS_DRIVER(display) = {
 	.id		= UCLASS_DISPLAY,
 	.name		= "display",
+	.flags          = DM_UC_FLAG_SEQ_ALIAS,
 	.per_device_plat_auto	= sizeof(struct display_plat),
 };
-- 
2.43.0

