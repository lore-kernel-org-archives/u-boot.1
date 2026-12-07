Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48172606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TlzYucIf;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=E3UEoXlJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25C0F6070F;
	Mon,  7 Dec 2026 16:55:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wZaCXuc8J5-3; Mon,  7 Dec 2026 16:55:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 669BA60738
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662534;
	b=iJe0OTbUCpYpUQZl+U3xIrdSHrBSrpuw6Os2icYr2mweWVhOM9pUN0AI+vf+4NpuyC3f
	 pGemdvzumSvbSnYiwAfi021r++HiuS457+lehaAj0oF7f/5L58+hAWvFT1hn7iZxhD7dv
	 G2EGqmkwxua92AwwOJ+009cA00OfNLuGYJBwyRvmbW3CH2cLh6Yq1FUWLA/GCzULhpCUo
	 ic2m/3B4N+g0xFe7JMNfQusfmDuiv2f9ys8c5G1unD9J1TN6PlhNTOYUZrt39nB6jPHSu
	 Gr9crU5O8j56YJuk99bjxnmhbnYZh8JGXDzkht8Qv7XJfuQSQNj+l40oprUL2FQggew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662534;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+jtDnhEZYZcSiOCxr8NR0r3JD7+RFqkzf1MQMgzW/ms=;
	b=BYlEMFNXTjcyejLcftUbcRUGkiyUe+71TNWXA6O4W1uz8/zxyOrsPespyrlUkO3ejIln
	 RSya7jCEtaoi8YN3jU76wuqAh5gyu3LCSog7MTRXMA2psmo5TRmBKnslWOZgBXMmKBZUu
	 1KmrZSxIMk2XYVlqlySOddrVO4Hu1kUjmkSZfvneRbsAApdDnoco4KOuLyBWdM3luz1B2
	 wIAZOYUolBag7hj5+wCMN2qPNc+QtPTFCNlm6eTwpGlfWL7wDbHNcaJRX9rsYgdFMQ4vy
	 DnuS+oEmjz9ANI/ICVgo8ZpM3T4ty1AYTDdgc/Lg/zK2J0AanYbONZWI3kCvXV6bS2g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662534;
	bh=+jtDnhEZYZcSiOCxr8NR0r3JD7+RFqkzf1MQMgzW/ms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TlzYucIfkVpdOXsqz0NuPvY8+plcr1TJJxjlMrx2VoCKZPf/5x0cTMViH9q0tI0Vc
	 whFFhjdf1Y91zY09Z5pJ0S8uPCsJ/mqBlJnagAbRVHsgm5OFmtP848G9QDKNh8i+Jv
	 zBqR4bUIFN5knC/IkCBA+j0rCMNruE4QLlSJP25tvKDHEn84QIYcPHIc101xFvVs7v
	 IlFBIBoU2kAB5gHWnm5yYxwhBvnK8343D1YYew6ydIXuE9HUtlfYPGkj9SGrO048YF
	 L6lTfJtUeGUCacHPZ9Xoj+eMgS+/OgMZunMjJv7UTHYOixOBtcZJGDUfh006/bS8+u
	 FAqP18r7MTXcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 669BA60738;
	Mon,  7 Dec 2026 16:55:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 25C4E158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 17ECB4010C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KTeGz1AI5FA0 for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 366D740085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=E3UEoXlJ
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 366D740085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:24 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-48e47347279so2614431f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662523; x=1797267323;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+jtDnhEZYZcSiOCxr8NR0r3JD7+RFqkzf1MQMgzW/ms=;
 b=E3UEoXlJxOxGXf+d9Zk5yKVvBq13y2SMFueh4k5zxIVDOVpXrWktsPtIo5HtPNOHbJ
 mz2cb7l6s8ILC2WYjxgwEIgrLcGBdqcXcu4BkU0K+BRQNygRTeMCpqoXLEj9HEyPFP3l
 lLmik4EdoNdssZVgGpTWPRTHXz30Q8ncZmk2s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662523; x=1797267323;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+jtDnhEZYZcSiOCxr8NR0r3JD7+RFqkzf1MQMgzW/ms=;
 b=waA+JR26Ta718VN1yp2raOKeAUHkegjTH9C+AP6FvaLjS5RaXvMwM7zMEbHbJjt+8d
 S8e++uhOW1ghIzXtvRjP9ucPcuy2/QSOmi5jIAziHzSeDC7LSyc3oVeBlkPjsMUYgUh0
 bk/d5Mqeoy6E84OcK8kI8x35PBIpVS9tdSgDcCfwLF6MUqDNcyxDgDu57AsEOcZRhD/a
 7pvqOuRW0pJXVbNw63/YoPHDnIed/U5BRkJELPhIWctYiw8+UR20mgfi+6ATg+IfwPW3
 WIlN3uM3VXKW68aTaH1JAeqEQo9F4wv4OTGzDGNzdRWe2xaw7xn/0OPQs5An15Jn2VXT
 Ggjg==
X-Gm-Message-State: AB4q+uHZgT9F2JtaRXmBbmnQdYfUbnfo4VbhiJkICnZAGQCMafDvdiwN
 07Jsrmt74WEIHmr9tO8OvO6g3CP0ugP+PoLm0pxatcL9ORCIGgWg7No+nwqRuK0/NRMCaq25jXW
 DYUEo
X-Gm-Gg: AZFdTZeoCuHjTh0VuopTSH3Kn2gRbH3NHwsyGkWOb7EHxdHQqLeGFExK7fA7PJc+YSj
 Cq6EVMYfsfX6b9UKjOggeeWZXNIAXIucR4/gCoXzLNcW9PNF4fpEPYDvGrtut2l6YC6SK5Vhbuk
 jIoMeg6diMFsjhfQGAd039+DIOeDaLeb9Iw225hZUFz4sDuYDH3tHouOqKEMHlqCN0L1l3ATPwL
 cBGdfYsehSf5xwM3O2M5GKGhV5SSV6WkISujBvblr1l8CHZn4cBoSXDnbVYCD7kji6QNLBHQt10
 GUaObZtqlsbdRx0+jJLNjxntJKA2+Pi56NJ34ocJNFYmPfI2VwzGneCKBhkAaSRDQ7eQCaumm02
 qvJDMkCH4dyHl20zInfUmSdS3AMWmhRE82MKqDWDCqB2N/ZEdy1CBTRJhIP6LJZyasjrGxJHl0V
 E2l6KXeklBjucm4qOKHaMf+5tEhhyF9QXGCLwZM/aIM+iezCPigbNjBe4VYcat4/qsbNdz6zOCW
 /irwka5lpIHLXDaHgQirPJ+K7q2KIOS1Dv5Nk8AEF5hEmW1eL7L5o2bSmaPY3TGCTBRZ8EJSXxy
 N2EtXkNVwRZCSU1xwBkx2VRm0Uzh48KjLQjkZHIpFtC8k+4MQwo8GVCETdrrRLKLkVcOLn39QT7
 FUYMavG77ZuyopBfQh9ITE8sDTrBdj4ovoPZ79kq9rjJq98RpNTdg6cXp1srwDqShRfU2bR7bRX
 USWIPCjx/IsevoiZO8pV0XVukuqw==
X-Received: by 2002:a05:6000:4283:b0:48d:ff0d:cfa5 with SMTP id
 ffacd0b85a97d-4d1ea4b3b57mr25266881f8f.47.1796662522990; 
 Mon, 07 Dec 2026 08:55:22 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dbf82ff3adsm4717316f8f.19.2026.12.07.08.55.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:22 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, Fabio Estevam <festevam@gmail.com>,
 linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 11/12] video: mxsfb: support simple frame-buffer
Date: Mon,  7 Dec 2026 17:54:58 +0100
Message-ID: <20261207165503.1402830-12-dario.binacchi@amarulasolutions.com>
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

If you want to pass the frame-buffer to the kernel, the video output is
initialized by U-Boot, and kept by the kernel. The patch does not turn
off the power domains or reset the peripheral if you want to support
such feature.

Co-developed-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v1)

 drivers/video/mxsfb.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/video/mxsfb.c b/drivers/video/mxsfb.c
index 566aa3217f72..000424a67cde 100644
--- a/drivers/video/mxsfb.c
+++ b/drivers/video/mxsfb.c
@@ -470,7 +470,8 @@ static int mxs_video_remove(struct udevice *dev)
 	if (priv->disp_dev)
 		device_remove(priv->disp_dev, DM_REMOVE_NORMAL);
 
-	mxs_remove_common(priv->reg_base, plat->base);
+	if (!IS_ENABLED(CONFIG_VIDEO_DT_SIMPLEFB))
+		mxs_remove_common(priv->reg_base, plat->base);
 
 	return 0;
 }
@@ -493,6 +494,10 @@ U_BOOT_DRIVER(mxs_video) = {
 	.bind	= mxs_video_bind,
 	.probe	= mxs_video_probe,
 	.remove = mxs_video_remove,
+#if !IS_ENABLED(CONFIG_VIDEO_DT_SIMPLEFB)
 	.flags	= DM_FLAG_PRE_RELOC | DM_FLAG_OS_PREPARE,
+#else
+	.flags	= DM_FLAG_PRE_RELOC | DM_FLAG_OS_PREPARE | DM_FLAG_LEAVE_PD_ON,
+#endif
 	.priv_auto   = sizeof(struct mxsfb_priv),
 };
-- 
2.43.0

