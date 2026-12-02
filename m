Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485CB606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 10:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qdq3U+zH;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=UIGEYATq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1FFC560845;
	Wed,  2 Dec 2026 10:28:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GqDX1E9lotb5; Wed,  2 Dec 2026 10:28:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 57C86607D3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796207294;
	b=e/1ANaZk1ACi9E6Km+s857DssXI2+OFZy7gSgSmb/RAjjS1pmpUFcBjCMmmfCrrHM1BY
	 P4w37CIuCBawY1O9GnWihjYXLq2YJLI8E0C2UP9RgXOnAJsUcvIE86tetU0j0X3aK3Ian
	 s2FD8bGbIoD4PNbo8xR8xNgJYzihIEuMU7GutY/DkC1+YvpzLdNo5T/fC7qC2PZA1A2oM
	 o7pfuMMxOP3gimgzw+gmkYRmTKB3cjsV5V/lxvJEynfHwln9N+5fxrFm1Y7rQHMN7Csf4
	 nLAm0BlhaTRZ/U0BLOpuw1YS1GFGUi0zS4v5ktPz27JPDfhz2RqPfDVEP3PLd7U5Tqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796207294;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=bqp7cVRQOlqZV2EatoNLIDs4Due2Ehr/JIKLwVQ6Gok=;
	b=i+SBtx080lieWeHKQbtoRoIYis2kaCF2GCvSiSZnQ25zshWCVFPG2g3ohCdMKArSwazZ
	 vyhNUv0tRzdThdB2G8vGmScf2F4tihKEqk1bxp90Yw5Fg0PfS0uXb9PjaCLMWioZJbg3A
	 FQTZQMn8kkVulX/267PyS1qAzDILymxnNEPMEym9pHUPEiwQqRqvZnYVpmF9+dIMZCRyT
	 bg5RoU5yq+0PEeT9fWNxuVoDCRbzPs4+NQtz/eWeBl/9w8FJJtDy0HRuYDaWeum8G8ODA
	 yIGGqVoRIJI//oSW7vHYDaA4+qg5B2uIJ2n/t7c5G9H33b/lxH588rezUVbHEvRQ0Zw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796207294;
	bh=bqp7cVRQOlqZV2EatoNLIDs4Due2Ehr/JIKLwVQ6Gok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qdq3U+zHkE0iSXrD+6wYrddExUUopAFR6i5RSvZjITnziqGUwabLvIgVyJJZ8h7R8
	 M39nUYrPkHQ+gne/JuOj+X0Hc5RNEitwAv3q3z4hMqShYRlFmCTDNJ/cb/elokPc3u
	 3oUu0iRpEuGQPZi0/9JhFmkLuXFtVRNX7q1kUY5m9YJ56fFU5Rd8uWmFuuwyYMTK2E
	 N7mX8zLkltGW+M3+0Od6GdtwYKkgLl9l/DaxWer8ILX1eVJ3+EgfkXXeiGkH6fjk2C
	 /AqzVzED1wvPI1hosP39MtJdiZDiLPLVZKUd+DpXZCEizrruYTV1M10ZB0fDLBQaK9
	 JtAPWHVy0S7ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 57C86607D3;
	Wed,  2 Dec 2026 10:28:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C898765
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2EA8480E63
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wM_xVle3q6rn for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 10:28:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6851780E67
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
 header.b=UIGEYATq
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6851780E67
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 10:28:01 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso66904555e9.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 02:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796207280; x=1796812080;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bqp7cVRQOlqZV2EatoNLIDs4Due2Ehr/JIKLwVQ6Gok=;
 b=UIGEYATqq8dp+SYgzuaQD5lXdt/+VDI+Zc0msNeHDmDGKOd7B1LHYyCemMaIOR8bqI
 mplc/Nree3ZuuCspn/9FBnILYz20qBWRzeWI9HfRiYPz+jLJnBi0InADzVRwYk0B+DmP
 koMiL0jZYERsBSHtlqScZBvi258TjGsYuSEjk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796207280; x=1796812080;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bqp7cVRQOlqZV2EatoNLIDs4Due2Ehr/JIKLwVQ6Gok=;
 b=f8b71tpYFn6gJ5OGgNhNLjmkW/wRUV9qyINxPTqoCpWsOuMzUFq1egI9zWC92ukFqq
 ZawGplfYUBGhBwSePVqwLG3vCfNan8u07Zd87BEMaEi4gxQ+Nqo2H4Ckxw9SkEnbEZOC
 pXJSXM/K/fV/YY8Rl0FHDWT9lG8d1/bHLw3/v1USSQ2EvS9ePUeSwkrSaHDobkdZCeEi
 gqMpf54yK+Znyv7PiJtCV5kYMIFjEx3eGQWtSL/npf2JgdTTDY7TK+86KOsxYRmngpGk
 lIyglMeEekx8I1GnoNa1RmuyY2br8MZxxOuFUpHBrPOwH/CePjzjbgRWT+/5y9Np+s7b
 D2zw==
X-Gm-Message-State: APuU4Z/BNo203+7AaqSOY/xf8dfjtHX9DWLcmv4fIfWP2SztPeo7PFWw
 az9NxEHSTDDbHeC4I+Kb/ljhq2WuEc643XPPhexPt+wHARSfLMoiIcGHS2f8YIUepEwe6EjKN26
 C7S/c
X-Gm-Gg: AZFdTZd9leE9jGSmS5uddaibkUfqqT8TmLXXIKrzLRpbOJ4EO5GV0tN8x7WrPQiXl31
 GZcxH5N4/rfP8liCtdKentC4qyunv0VQh6dov5duu2TxPIUofh/i0Av3A/J/ynIOH1BdN4KA2X9
 9iv1C+5jb0cq6wjWhSFT43Ow3CtecTUXYAe23qPXrXsf6yugKMSrsVKpNTvf1IONFeKLyTrxGGR
 TkZ/Yu9zebpX8JyzZf+vLZFLAsgQVrhJsQB3U3eEEk/2d9ll+QecDRtLd4UrT4ofxnVg9xBWL4I
 M3i2HPamMt+OtM92VW7zd4nRiYuT9DUIrmZX3ncnIu8p/ZX3LbXcHRf04Jigh9pbi7D10GxN1jN
 gZ/yxIo5liqn74QiE16fHBODQK16rFJGOSn1+5Pb9HG6lQ4g09GH1ufWOWxCY5KbnGOc1FS+Jyq
 17+L3WHqH37webIV+ZAfDiknbYJ8XPvPtsvFRqUcfzUIZB5yhZhhSBkqQ89IPYZUgOk0SAssqLa
 5RCZxaf/UkZL/1dXyc697Bg5HFLcJ9gC57z1kGNp5eYBBMvgMp3egRSWY5f7lCO2Lp7MnRm+uTi
 rMatjkY+4DsseOu2gOEwKMSAqlp8LGxa7XmQsyvj11TQwMMlRb3nld5HKMxNoGs+6fJDevA8yzU
 gDqfJ9Qo4x0Zt+gxhxfBm
X-Received: by 2002:a05:600c:3b10:b0:4bb:db77:2a5f with SMTP id
 5b1f17b1804b1-4bbdb7730aemr7079915e9.28.1796207279715; 
 Wed, 02 Dec 2026 02:27:59 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbbaeb1e4csm366823865e9.13.2026.12.02.02.27.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:27:59 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: Heiko Schocher <hs@nabladev.com>, linux-amarula@amarulasolutions.com,
 Peng Fan <peng.fan@nxp.com>, simon.holesch@bshg.com,
 Marek Vasut <marek.vasut+renesas@mailbox.org>, Valeriy.Yatsenko@bshg.com,
 Leonhard Hesse <leonhard.hesse@bshg.com>, michael@amarulasolutions.com,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v3 22/26] video: mxsfb: support simple frame-buffer
Date: Wed,  2 Dec 2026 11:26:33 +0100
Message-ID: <20261202102716.572884-23-dario.binacchi@amarulasolutions.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index 55ac99bbbf70..f7e8947c5509 100644
--- a/drivers/video/mxsfb.c
+++ b/drivers/video/mxsfb.c
@@ -421,7 +421,8 @@ static int mxs_video_remove(struct udevice *dev)
 	if (priv->disp_dev)
 		device_remove(priv->disp_dev, DM_REMOVE_NORMAL);
 
-	mxs_remove_common(priv->reg_base, plat->base);
+	if (!IS_ENABLED(CONFIG_VIDEO_DT_SIMPLEFB))
+		mxs_remove_common(priv->reg_base, plat->base);
 
 	return 0;
 }
@@ -444,6 +445,10 @@ U_BOOT_DRIVER(mxs_video) = {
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

