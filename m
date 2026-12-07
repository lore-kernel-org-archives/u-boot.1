Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66622606A321
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 16:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QSxSIvFa;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=rs0JfeOr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3ADA940765;
	Mon,  7 Dec 2026 16:55:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YA-k-1cBiQ2f; Mon,  7 Dec 2026 16:55:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BC59E40764
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796662520;
	b=NAtDVMRFozwcB6K+pm33hocTv9eG2aiGhjvrE2khTrIqZCIkwZ+R45gLlcWaBVh1qzBS
	 F43a+AtTl/+yOufsoUXix2aCepOdmXIKooNFTJNZH5EhjShkOwvAXyUgECZvl1Hn1f7Gb
	 n8kmJUR9xzomcrJhzRkmzaAujnnJZdCar7ZTl+c6r2BTZTqWG4ZUmqqc7QPc+OgjXo0cB
	 H5g/eqKjvopcGlzeDxCYHT4vgzBj898H7j+DdfOdrNEBLNwljDYEZKycz1KBFVPTXrmni
	 YbbPk+cr4o0/+ah2er6wcngZ3D73Iwfhkd2DWuDIcJ7X2yRsZqpllqia6Gh4uIQtOtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796662520;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dOJ5kbjUcJmrNp3GfxyHEWuKgwTZgy+EX8ZjP3RYXfo=;
	b=CfWrn4oRcUPbms9c5TQZehWMgxn+xv5CxSB5buTitjLv6VhvlRaITxW/EAp/BJbQvu+M
	 ms+rTtjpZr/0QcI4+asqFsYmhSMTZsD4uKlWgZIvWzK2qEMH1C0sp2vP8nJD//3kfhbAW
	 g1Iy/AjfKu2Dh3NVuzqe/bIFX9ESvPduWfCVCMZ9qkL73VoGc4rvkyA+KommghOKLiLI+
	 2z4FuLepx5KX9Ibw0F9F+cLGoGp8vV4s2slCBVSV1G1AE02QD+I8Gt7ykr/BEa8LyiMyd
	 H3p9C91a+yJ+XbEr8g6gUIRdG1ShaXi7nofsfaPT7cOmoYkJ2fVpUznWPwuf6wrmTqg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796662520;
	bh=dOJ5kbjUcJmrNp3GfxyHEWuKgwTZgy+EX8ZjP3RYXfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QSxSIvFagV1y7Zvi1wEW1sjwis9kmwBq4Y/EHU7mcjuxEnGBCFAgookLBVAEba6xR
	 m96AFoIvA9dNj6oPaL/f7sRYIRMPe5sWfe0lCSm/27Ov8+XSWYwUUvVXi1M7NdX//y
	 Va4D4CcCQtC/y6w1gBrvv9x44W8l7MlaFIk555Cxu5EXfhKNF6c7TJEXxpm6N4naTH
	 rzXAokg1MdoUXPM5P4V7B0oIqrUI6qfjSQ15ci00ef/oDUxarSpqn89JJewbjNOt8p
	 8MipT3M8NyU3BTSReO8RcPY9341P0EPwQodUNAVWMoF8Bd82PtyUd8Wsr5guqJWFE9
	 p5RWcJR3drNAg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BC59E40764;
	Mon,  7 Dec 2026 16:55:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id ED3C7372
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EB0D0400C1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UWmiCKZjDPZC for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 16:55:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 13AFB40085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=rs0JfeOr
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 13AFB40085
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 16:55:13 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so30100675e9.2
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 08:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796662512; x=1797267312;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dOJ5kbjUcJmrNp3GfxyHEWuKgwTZgy+EX8ZjP3RYXfo=;
 b=rs0JfeOrimzsNOYBHoAKK0vxibNWLe16XNqnhLYKZb10A6oX6KucSXkIQPt/uVbSKc
 Tv3xDN4KQqn2vjGT7yCcU/GY1RmdrX79rslVuTGDMyRnoHeHZT8AlfjDNxbaMN8grlwF
 4sFGEaqGrM23qVVWJbveKYEzhe59Sb0QK7gfk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796662512; x=1797267312;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dOJ5kbjUcJmrNp3GfxyHEWuKgwTZgy+EX8ZjP3RYXfo=;
 b=FjCsWjhv2t0kEruaL0DeKIERpmxFoBNM1F2GnA5UxsoeFTf26X3jTKf3c9UG0cGZsK
 rWjJ51EQV82X8zGrG0ImOKYBDQOV2JOWKQJRNHMEzUtKu0gX4Pk30Lo0UG5RNLAwIlXd
 ezg4pMZQ6KVB80CvYR5/eugNn/j8CpnEp03Xl7szxJpD7pJc1s2itrRuWaVAFqFECGnV
 I/XFLDvccmqEayWoIzpZbfaGjoA0Wl1JKO/la/rh0m4g2belbt98Yl4fNrTVy8t9cD7P
 CBMD/C96+ktCZuVf+vmFbkNSq4wY7fJiqMngTLqSjJRjXQHLwP8gzLzKdIHRizgpZqRb
 4wBg==
X-Gm-Message-State: APuU4Z9SA+85mtNIvmwHBdgDbq6x21YEDzQf+QouUzc0OtEzHoZho6Fi
 M2wfYY/FQNBuJ6FkoWbraFn8NnvbAsHiJeEIosxqo7My5kMUVLIcpkoJyOztRfQKprM+icFa/jp
 lhlZY
X-Gm-Gg: AZFdTZdqHsvUa0rLm/0WrJGMEeG2pujK4/aKl1Zno6LNcr0q8h7KUU5TY4yd1ILScXK
 SyzqWt/RL7v3WSb54h80IWimBXpohXw1+M7WHyn0nYOinjEc/3YHzFCcgPywVKy3LjRn7jcMsDJ
 IlgZ1kXA5HOOP0nFf7YU6S6JZXJyZjDMblWiiPVocT2H+6cAkq4GY4aJhNuhqQl83qc1xhTi44x
 Mi/e5P5U4b2bcDfXjgDjvk0e65MM8kO44UG40Kehqo6ZZEG0I0WqkY3nsu1OanmWePTI+Bo8Y3t
 6RFGpLxw82nzDnlGNcMdfXZ1T0Wsql9yoNdSK3fgpDtqh1ExPbJzTEjrl4HEdmYVS99bHQfT83P
 KkvXEl7R/XsAV+VKNLzAw28bRwCvdDobX9JCENcmmHp6pYixV6Vh68d0IrZIXLZ1ixD6BYpxXrY
 oHr+q2Wngl/HJu9xaAjffcsxWeZUjhNAOddgxr+870YkjOkR2KfHH2cmV2VLfxixvG+oJIi0QQQ
 fZozk57ogHTopRLtpMr0eknfzLyMR8pe6ACbv6lF2+ACj4NtQp/RLAvFSXWGSXXL4PB8Rvh06Gl
 IpqPPuk+8TOAWpsuL07jrQqrQFQR9F6KxhJQ0MPcJ/CWw0tSrSP7rt1wLXCOu5qDiwOs8Qi8JP5
 PQJdqTQtwzip/ZCm+RR3pelSqrw0pRN+SzL4wzZlz1degZRfYuN71g4A/n2GVoERpgBPBKmkksh
 2arSBzA7qR9DJFEW0dAfn+bhE15g==
X-Received: by 2002:a05:600c:4595:b0:4bb:68c4:2044 with SMTP id
 5b1f17b1804b1-4bbeb84ccb2mr210436735e9.11.1796662512249; 
 Mon, 07 Dec 2026 08:55:12 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4dbf82ff3adsm4717316f8f.19.2026.12.07.08.55.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 08:55:11 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: simon.holesch@bshg.com, Fabio Estevam <festevam@gmail.com>,
 linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v4 04/12] video: mxsfb: add missing space after if
Date: Mon,  7 Dec 2026 17:54:51 +0100
Message-ID: <20261207165503.1402830-5-dario.binacchi@amarulasolutions.com>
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

Fix the checkpatch "space required before the open parenthesis '('"
errors in mxs_lcd_init().

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

(no changes since v2)

Changes in v2:
- Add patch, split from "video: Update mxsfb video drivers for
  iMX8MM/iMX8MN display"

 drivers/video/mxsfb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/video/mxsfb.c b/drivers/video/mxsfb.c
index 71429a43e064..d7a6214e5a6f 100644
--- a/drivers/video/mxsfb.c
+++ b/drivers/video/mxsfb.c
@@ -155,13 +155,13 @@ static void mxs_lcd_init(struct udevice *dev, u32 fb_addr,
 		  LCDIF_VDCTRL0_VSYNC_PULSE_WIDTH_UNIT |
 		  timings->vsync_len.typ;
 
-	if(flags & DISPLAY_FLAGS_HSYNC_HIGH)
+	if (flags & DISPLAY_FLAGS_HSYNC_HIGH)
 		vdctrl0 |= LCDIF_VDCTRL0_HSYNC_POL;
-	if(flags & DISPLAY_FLAGS_VSYNC_HIGH)
+	if (flags & DISPLAY_FLAGS_VSYNC_HIGH)
 		vdctrl0 |= LCDIF_VDCTRL0_VSYNC_POL;
 	if (flags & DISPLAY_FLAGS_PIXDATA_POSEDGE)
 		vdctrl0 |= LCDIF_VDCTRL0_DOTCLK_POL;
-	if(flags & DISPLAY_FLAGS_DE_HIGH)
+	if (flags & DISPLAY_FLAGS_DE_HIGH)
 		vdctrl0 |= LCDIF_VDCTRL0_ENABLE_POL;
 
 	writel(vdctrl0, &regs->hw_lcdif_vdctrl0);
-- 
2.43.0

