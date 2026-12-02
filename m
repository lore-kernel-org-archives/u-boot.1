Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DEC606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=adumLC8M;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=HSfoDi3y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6963C409F2;
	Wed,  2 Dec 2026 10:28:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7pf2EbjYUkQ7; Wed,  2 Dec 2026 10:27:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8D12C409B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796207278;
	b=KDqMsV+GEIYHC7y64mc2ltkVS2PPE+zA9x1n9T3Q5LUMqCpjLEqTSB/k+8Y43YDMGXqy
	 oAkYMUo4dU9069TJc+Lq/oDUu6oXqcp/8J+IaJpipG7kbjhJhYVweyhnrkHRX59uK+m4t
	 I4j6z4fk4tz3TMj2Nd4phD1O4vOXawoYxFfj/Xac4w/3wKZ/WKPXNe01gdoDhvo6htmJH
	 X2WM5WsMf8TzYSTE44h1V35u+e2vRBmR+S6mo7jr9OGMYj2VXaZ3EU0jcv7gfLKUeonR5
	 LP5zUquh9uoLpfNWAT1qLPrBlXdTlhOZdWcycL5k/a/Qmp0wcGuHK+7zUrefWnCghxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207278;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wR9k5LXAW3WgvphEwuUyr1K+Mr2Emkj3HV9kkuYPGFM=;
	b=R6zvE1gM8ga5+8Nb4UnqaZ39/cUxYf59ThEjnvqvTBToPk1Pp0B3g+9ua+oWHct9FfkQ
	 xW+mSDmobGXkhW8g0DpQUQGWuraYQ3iQndFJHXoiOxfWlqPWvbzRiwAdm2pJXeAzrlD/d
	 Efp8H/rNRnwnb51W/DwF5u60ddFbJ11BwajqHSbs0q4dkw9eHecgJwUuq00pezWqjaAvd
	 W9g9h72n4G6R/YvtOSS+MSf9/6JK1BBygin2nh9LLk1rq3T0kILEW9BFGYqZTAFE6iLvK
	 asuu05JG+GulMYsUfOlPUhu4EXGfo6tArFSV4zD46DOc5e/Z82tqKWyee3BY5DzA9Ug==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796207278;
	bh=wR9k5LXAW3WgvphEwuUyr1K+Mr2Emkj3HV9kkuYPGFM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=adumLC8MwXjIKn0zqzqQ3FN4v0brhF4WTeTFXyrm2ZkJcnqNJayTJq+FGQrDllpE4
	 tbv5PEcw6jJUz4XkPaGxs8qEJ/zAKqcHuZJ5lDlCKoh1E/IYlngUgrfadfCbdkKZcD
	 SPdxyDOWTYtAROli0mydQH5fwMREG/bKUBDTOAL9j5gxNMgYDFETZ3KkMYHaoDoMvj
	 /8OrCymQ0+8G26C3yHFjV3z9jxwBxFpOELzNY315qVN2Dk2U2XH6w3aCgJ1XVqD/SV
	 DsCPXDfOtAndsEIiTBlL+qyN/U2qKY/butLaMrNmFFcyuro3v0K76l53xp0Cof3+oZ
	 +ezX3yd1pCfVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8D12C409B2;
	Wed,  2 Dec 2026 10:27:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5BC994C2
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 41C9680E67
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SAuIZyw-hgSJ for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:27:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6852980E63
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=HSfoDi3y
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6852980E63
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:27:48 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso113364695e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 02:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207267; x=1796812067;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wR9k5LXAW3WgvphEwuUyr1K+Mr2Emkj3HV9kkuYPGFM=;
 b=HSfoDi3yJeEDZHlmSuTRzyYFLMKnPzpqjPGyj6LE/7SPZIEYL6v/K9Ic5M/3lNm0cE
 VQoz1eBSJYtjfJi3gGGeCPilfXfqdBX3u0JEBSQMtYbJnJje8m0eR/JvXX+Ko4kEGo88
 Jh0hIDkF8qbyeOKdcaD+gEBDMnDnBTpdzKF60=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207267; x=1796812067;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wR9k5LXAW3WgvphEwuUyr1K+Mr2Emkj3HV9kkuYPGFM=;
 b=bZCNkdRBJzmmwwjcyDZopJr7MUNNY9rrE2+zhn94fxBXyFqkn+nZ1dmnazWtoXZ3CB
 cfwSKbTmHr2RaPp8eGDXYSx8ocdFJkBpqoylqv7l/5+l1qXARIQz9Qk8cHESyjnMnqSI
 4dqmpwVJMlZStUT3kmr9IgZ+E3zdy3C36hJFEUiimClTSWOKy0hz7l9joQgGZ9tikgls
 1cpZd3Qi6rkvp5N4t7q5/dQxv83genjlpLVI93fr3VL9/1xdS5DSf14DiDt48TCoSHjN
 Vxuq6renxvXlyx1AFudeFOtfN8AfNvxzj3kEZGeXsFEGgwROepfhL5IGqXOQK2n7s9sX
 dfag==
X-Gm-Message-State: APuU4Z9jMO/IJoG3lbWb293xKAypW3RjZVHaBV+pb3bzrzhv+TmnCNio
 zWu3wSJm9wI6qC3hG42H3sr38xvz+4MLdKHIXvRYYnyZCi+oQ4+TtIs0tYciQ6invAQHlZ0dHVU
 eZE39
X-Gm-Gg: AZFdTZcwr7doRQhgvORHoNFUTP2biPkGfJTxaLi9XomxCnptsNnTIDuUR1ZDyYFx+CH
 Thm7EE/5pvdaBug0o321IuFG81uQj3gPeasTgdhGEJ3X/lKYv5Ej5RuT2u1+GMIvy2lC5g4QVg7
 +ybZNH6g20x+CG41U/HDSJB1y2vhI8XJrWzRYBixReg/MOHmKGv2K/IUmol5/4UKuXfaJY9QyHJ
 sE+tAiSsGRbyG3PvV8bqHQWG+nsCAZ69/MKNnsQgRpCQH6PGwjA7Yept8KYHphxRXQUOeUdvaTB
 ViFKAPsqh+/bVDUmZe8+GHr2WD5T9j9n0S3+qba90KrrHcHoAyphLTeFWZrOqQIcoKSOrbUAWyI
 WlrJ4VUx5IVOuTR7vmnMJZahGHZOH5KvD4DJE6yQByDf9NT6/cRqyI6ynlcjpbQ0cvLZyvWAdjE
 rteWHHNX2qSE8n6ZXRhrdVfmsZSLHkOfZ7n+JMngau53JvDHRCS6SAKpD2KZ5V62kpODCJ+rUgL
 65HwNhm3+ZCk53E8uAyXiLtpdb2LonfEESsEN9brNO28MAECp2Jn5qNHyo6cZvnzR6hrh1y6uQI
 sP/a6jRsvsc1Ve7Vb9op4Y9GtcKrQXhR3nS+TbjzZp22TqSH8QUOmBB1Nwbf/6hM1TIP00PA9dm
 klyYApZK4FxncJPDOxAo7
X-Received: by 2002:a05:600c:3b99:b0:4a1:777b:8a12 with SMTP id
 5b1f17b1804b1-4bb8880b984mr906104305e9.14.1796207267322; 
 Wed, 02 Dec 2026 02:27:47 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.27.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:27:46 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, simon.holesch@bshg.com,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Valeriy.Yatsenko@bshg.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>, michael@amarulasolutions.com,
 Miquel Raynal <miquel.raynal@bootlin.com>, Ye Li <ye.li@nxp.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v3 14/26] video: Enable DM_UC_FLAG_SEQ_ALIAS for display and
 bridge
Date: Wed,  2 Dec 2026 11:26:25 +0100
Message-ID: <20261202102716.572884-15-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
References: <20261202102716.572884-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

