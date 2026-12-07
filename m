Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 066E9606A321
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TH+K7/yq;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VXWccQ4k
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D3A516074A;
	Mon,  7 Dec 2026 16:55:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TZLkk8EigN9W; Mon,  7 Dec 2026 16:55:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F43560715
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662522;
	b=GfGmxq5wc9eFTFk+J1ZovnNFmMUbGMhwHnfOm+kl7fQIPQnBLbHtVy0VS1AYSzB0v6q7
	 /vCMgs6bnWKBPHBpVmCnVm+lTVCh2reYOvwuci/4gv6MjARlROW83pHvI5sJRxV4ytwqT
	 3hLcg/EbE5Qo3IM1f/cvR81eFKMlSt1syDncxq/I+vytXfstudq4ys87wwI2Y4WPk1Riy
	 ezPq8X7GS3MQReRgiDKYjkphE/1NO43R2hOfmB/57Xjoe5t6zS+XfPQ4FYdadkV0bdoat
	 rZHBmP53vR/am4GTHXMT5fMC6pCJklquW61eOEsLwV+lPkLyFzwBg0FyXLgJ6aibj9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662522;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GTF7oGnkouhT1kPgY8itfCcg2e5pjGogsOI5YBSaq5U=;
	b=KUw5oZlgnwsaf2vCdKePE2A6kVvggQi7P/etgmnnqInnWpmcDe3Z4P/05izoXufRuSCe
	 vwm2GTfWNChWLC4Ql7Jv7xotrXDI5GWYqHIiQ8JBsAuj/z/62/UmPXWym2RCeYzJsYGBY
	 QoAfr4JsbrZbf/03+rgzBnKHpQ+/piTUMQAHB4MolI3NMms/OTokYQQ12dY1hTYB2lKKi
	 waJk9ypoIHPW6CJFNRgzeCWVEDf2MfYzxpidRBKedpBlSAf0omiWyYP0pLsb6U5YjX/13
	 OqrpAbJJYSG9x+ozvnpXaCEXJPOSmllpOR/XES3CBV+C0NnPx5zjac44ZprE1AImXSg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VXWccQ4k;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662522;
	bh=GTF7oGnkouhT1kPgY8itfCcg2e5pjGogsOI5YBSaq5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TH+K7/yqI3Q86YtEJxyvldulCw88nx1z3xlCi+7ry7peJg/wzhAw2XBclde+TWSk0
	 SQzzIyNIPwqP+np5mqBY4iqC6lDg1l7A56qWJGhWuVe3dXXwle7bl088wjdXZJbF3C
	 TNWqnvv80bswBtRyiIbT6wWn+/Mesk3Ge7wt9wSWbsIw1NE0eW+153ZeRC7iy8HKTc
	 qn9PiXG9kFqtdCCkUsybE6psgMfyi9ihFPbUYwGwcNZktXy/VswD08fdOzGsXF5feD
	 G1eO1zFsjadXArar/tiX0K3It+TfnniSC2c1efuJg31FUqqIZTNMSkpqOBF7mNqqbq
	 r5+kR5/+zBTuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F43560715;
	Mon,  7 Dec 2026 16:55:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 95A3D2A8
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7B70260719
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id crlovJep-pbM for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6752F606D6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=VXWccQ4k
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6752F606D6
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:16 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4b52fcb410dso12338f8f.1
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662514; x=1797267314;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GTF7oGnkouhT1kPgY8itfCcg2e5pjGogsOI5YBSaq5U=;
 b=VXWccQ4kV2tA9Y96a4F186/vkF4Xes9CSu17KskdF3SxX4zrJYqIbekDzL+kmg/iQq
 ETIQ6mtr3Y7WLw1r0/WMdVpXPidzj6OdeTJITYunQhTAR1hOH04TxxtEYJpIJe5MPxxC
 RSP4tB+L8Th994Jo3GxadZnyER4VK+bIVB2mA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662514; x=1797267314;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GTF7oGnkouhT1kPgY8itfCcg2e5pjGogsOI5YBSaq5U=;
 b=jqyUCAi7AvBqcJBhZAv/U/ZWMCT7WVNPoBW/xy13UYGsODfXdg5Mv2YDV2TO9Ggjcp
 1DAXEVUU9HtYvxPYSZCjaLZCtthn2qv2avgiQemBCS/Si2p1ED4zTBDY52pMhk4FNQjb
 GLDV1aPcy0w0ud5G1PiDqOOv4npCN2cbWwWU7JOKrmVR2WyDB4PZ4tvP8ofp+55M+xda
 qPl492seN1JjRt9ykcmhckOsxFByrHe+4MQBzG5+yRHtlia8ceYbRiFtgwy4JbGIM5S4
 M34cOmct4g8OeHb+2Ul++wd5SJ34jMFPjvImAeKvsXcu/YNO4w+J4gT3uz6OAYNHEjKG
 ab+Q==
X-Gm-Message-State: AB4q+uEQUYM+bNdAd0WMB4Vne5zvr215qC/oy98jjssMCRZbsKJL1gYp
 fz2HqWVW52tzeIzP4/Xk4HlF9ugX7shbi3rB104eAVFIac4kQoVZSXbsCGr3KEedyPKCCL/tILC
 HGWCt
X-Gm-Gg: AZFdTZeyUz2ThQ7bZxl5FoPkCVM3Su3I4gmQjhLrIGnx8hVIZN5Bv4z0Tcuj5I9+lSo
 jklQ+HRU3Brc+NSMBRBdEuQm9Y0RIw2kPYKzWoH2uib4h+vINkbLxf7cgH+mJae3SwC4+p+u+VI
 vnXOwHQ98E8KdNhrPzr1QMpYVMNIJzyYxyPrSTRdVICZE8YiIG4M/n9LOef6Al9VYou2z4JufEb
 +Qjnvmou0Zi48xM6f3IptA4e4Vp95UrEwkDOvMZeLKbPC3AzNcsgHbbRTW5Z3hd0+gnRT+JbYN0
 B0UkRA1T1wucxF/fvWliRrgG7CxpOp604nnobFkaPrNT5ahxs8l9QFArlvOvoz+KTsbrycsbK4a
 VDpsx7QAB7xynnRbOCeihneV9tLUOO16Kd80wTCLpdZLJ3am/QpYtfQFCOkeE5XLR8YDpZ5ssOJ
 Mc6ut8tn/vV/37irDNRd9n5JY/hpWsazqH9pDI1JJdpVjTsvSnD+FbZNbZhJ4vtuj19CCCtGr+a
 XOp8wszuU+/nJ/LBkBJ06bgzjMEu8eJSElngaCqSf0XyBUyBy7YTjPufykjBnw/tBZvoUMFPxB8
 gXHzRP/tS+qtzbch4pN4gwfUKVBRyJ+Zk30PLcy36ZzVzlNMSplYEjn2nZ6xJMA2+fy+OjGnQka
 unci6PpoA4WEfMcP7A+cfPVtmozX7te62355H/NbZh6pqeAH/YiJI2IekSgj5VZrHy7Wf+YrRta
 VsHQcBw/6Oyl52YWtBGFVNwQf5AQ==
X-Received: by 2002:adf:e004:0:10b0:4a7:5eea:fd1a with SMTP id
 ffacd0b85a97d-4dd7a06fb47mr124723f8f.1.1796662514239; 
 Mon, 07 Dec 2026 08:55:14 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dbf82ff3adsm4717316f8f.19.2026.12.07.08.55.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:13 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, Fabio Estevam <festevam@gmail.com>,
 linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 05/12] video: mxsfb: set the DE polarity from the display
 timings
Date: Mon,  7 Dec 2026 17:54:52 +0100
Message-ID: <20261207165503.1402830-6-dario.binacchi@amarulasolutions.com>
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

LCDIF_VDCTRL0_ENABLE_POL is always set, so the data enable signal is
active high even if the display timings don't ask for it, and the
DISPLAY_FLAGS_DE_HIGH check is pointless.

Set it only for DISPLAY_FLAGS_DE_HIGH, as Linux does for
DRM_BUS_FLAG_DE_HIGH. The in-tree boards using the LCDIF with display
timings all specify "de-active", so they are not affected.

Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v2)

Changes in v2:
- Add patch, split from "video: Update mxsfb video drivers for
  iMX8MM/iMX8MN display"

 drivers/video/mxsfb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/mxsfb.c b/drivers/video/mxsfb.c
index d7a6214e5a6f..bc082c334577 100644
--- a/drivers/video/mxsfb.c
+++ b/drivers/video/mxsfb.c
@@ -150,7 +150,7 @@ static void mxs_lcd_init(struct udevice *dev, u32 fb_addr,
 	writel((timings->vactive.typ << LCDIF_TRANSFER_COUNT_V_COUNT_OFFSET) |
 		timings->hactive.typ, &regs->hw_lcdif_transfer_count);
 
-	vdctrl0 = LCDIF_VDCTRL0_ENABLE_PRESENT | LCDIF_VDCTRL0_ENABLE_POL |
+	vdctrl0 = LCDIF_VDCTRL0_ENABLE_PRESENT |
 		  LCDIF_VDCTRL0_VSYNC_PERIOD_UNIT |
 		  LCDIF_VDCTRL0_VSYNC_PULSE_WIDTH_UNIT |
 		  timings->vsync_len.typ;
-- 
2.43.0

