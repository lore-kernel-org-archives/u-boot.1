Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1402E606A333
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=L0F660OY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bi+qa5Oo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCF24611C6;
	Fri,  4 Dec 2026 18:15:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w738_7fDzL7l; Fri,  4 Dec 2026 18:15:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DAE7561155
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408130;
	b=ImWmdxoKwgay9LyrQGfUVxqnFZJSvo40X+/8RBoojnhf2t4w+E2T9fZ92GHkopaX4qVB
	 W+dIaoosbDDj9epFjTgRyazYfC5fG0T5L0KNnC75PpOcUFcclB9h1fnvmTyk8+YcnQbQ0
	 xb2dV7JUp8+Tuy79j/O6izBUMaTlh1eyQ1wi3zu3tfuiBF/W3laG3RckuGQAeFWsp9F8Z
	 a3GFbIYBh2qmggalv5XVn3cCcwyn5F8+d3eflIJyI7gHfaoEL5SPBxVJUKkmZWQjnxjW7
	 RQSfE+WNGBX9n2/UN9AZLEvlcM/YZBVcTk9K35xwjLG7ex7Fv5BLeIiA4WBbQYP8vTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408130;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oqhEWLWEVS4CNMZ9qPzhs3uyH/8/wlT5KzL/Pf2bC0c=;
	b=sumWA+pXYw7U8OSb7wz/wChUjVVWuNizfpKS91Ewvdw6QQxfBZq+ZV4+/a4vDC6GsrHg
	 LWoHmLE+70iNqC2Whg3Yttq4iyMaRf4n5r8s6E6loCv3hJMwS5piNbW4hn3/9kaiCa9rm
	 aD2NnNI94Up5lfNwBRaZawcXgCthc7JYzm+I6HoCG1YYY+d8SabV76expJPO1t/KPN/pN
	 5CDFDe3U80XHpYigVBJ6nw0w3ltcUDYnI+pEknQl2oCBy4QiYaolTsWDypjTW6UrCqH/Y
	 /4njE/Y0Ajvrls6OaXxB6w+Vca1JRMV7lVluacICis7+nJuFyCTqokVQYVJO+9a6AWg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bi+qa5Oo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408130;
	bh=oqhEWLWEVS4CNMZ9qPzhs3uyH/8/wlT5KzL/Pf2bC0c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L0F660OY9P/awSHO02FFtdKHv1dfdaGUlkNbqWo9xPA+JWid4Ec+EUWD40JzpyUgo
	 PpPOezYJmPFOcDZs92I+iLzO5R4nnD21h4m+A456NRzJza4eLBMNKoJDZOowcWnGNs
	 eaWBdsuTsQZbfGxn/24aAsKVjWOWibgCFybOnFfZzsigx7DpqocEz+/z8Pbg06ebmN
	 krOc1UDEII3YaTarTTWPkbIcRVd+9U5bN8jDbLff41aqIMILH+T4JzU2nDe10VMPyr
	 4nUW/Rhahutk6PhOvTywJdB4tHIQTsYCKhetLPn+JbLQEY3kJNor101BFnNXEYOVtn
	 algatgGcmnGhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DAE7561155;
	Fri,  4 Dec 2026 18:15:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DA5D6158
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:11:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C13D861BF1
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:11:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T3hE3DmplO_e for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:11:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D057361B68
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=effeffe99@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Bi+qa5Oo
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D057361B68
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:11:43 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so1032532f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 09:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796404302; x=1797009102;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oqhEWLWEVS4CNMZ9qPzhs3uyH/8/wlT5KzL/Pf2bC0c=;
 b=Bi+qa5OoBFlKoHlKSR1WjDL+wQ0I02ba1AlwMzNV0W3n2ldelffONY3OSgkN6xZt0N
 9BH7IM2EC1NrmmwanKmYKGzd5hI9vBGsv/fUCIaa1vHQJg7uZ18BJkYBkkzEXqZ1w/oa
 2yBK8rgHCd2AkW3G7Uy0UF+a+VV1G7hYJEHfSljkzSzBNSctoahOnTN43K9HzLyyf9sE
 Qv+4Ut64QAxcArM5LV2lVAEfuWq3PvEsBCPookdiWevi9YWJ4SpcjOytZ5fWfD59z8kI
 3Bn+QpftKoe24IGjePEQqrNlKwKTOP0NNT9kOSLAiC1mLeF7D0MTJqNpBSE3OuF4K5jA
 7cig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796404302; x=1797009102;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oqhEWLWEVS4CNMZ9qPzhs3uyH/8/wlT5KzL/Pf2bC0c=;
 b=yjk0iIxCVDVkdLV1hQk9nKYKMQ1vOCEexYu+fPoeuRuI8PDUSfQ1zGpgzvxLEBI9Xb
 mzSPpzYyHkcDkN+pj52+IODc1hLrlVYy9R6plzISJm/weLAVdckm3QeJQGi/hBc7qip3
 XGvq4i9zBRcp66W2FwKunA3D1AzHa/Blw4kY21wims7ZvZgVKrBzadRIDMbd6Qo/F3l3
 ZOX8y554/HOXZi3o+Nynz4PjQ7AF6osbeh/BX2puVNE8BvcZHJbDdugjGxdoVIeJOl05
 AP3OpcuXZ9gEeN29fl81Z18yVmgaRU5BWHagp4o+lfbuzV572ZgW1KHRorFxy03jypLr
 OcTg==
X-Forwarded-Encrypted: i=1;
 AL+hErFEntTd0+oVESE6VON5lLIDjjMjQf8CP2h7kHrdc2kYd4+tXiMiMNkxxE1Y23hccUEXajRdyIA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGpDaF5Zv5cTnF/vZZ/ZuCBI38vkxp+FpqZYEQrYFZXPTL65LeN
 pS8GTVznynmZ7vg6FuP31F/KP4niesl9XTgT3aHMVUNeJfDFoVpcJGQq
X-Gm-Gg: AZFdTZc+rwIHVwl3yjeTt0U3FVFJ0T8fF9mIoQDBMhchmw5q6d49wcMfNIdtMSLBJbr
 LvilcNO5z6vL4SCcVeFhS8v7wp8/R6tTNEWRE29f+MXy/KuIBGHXF4GW1BPM2uZjvgnog5477Oc
 DKRcU7I8HR4IhvuflZpFgSo1F2JoMQMXl9x5FaqjqfkDFOnWyq7Km5kQUk9gAWtEffK2ZVDNVP3
 Vi+xmad2OIyIz6yNZJNwv+G7Cg6rNwqESJ1xNSWqOUbgSEdAjR06Sl17bJsBl+RA5hxDlZLKAyu
 SIPgTQq+FzM4krvd7JpZKCn9cV4O5MgCbI0u7DBnPuIU0/CUOUGOvKKMNIzVs9ttM21dpWtoYgI
 tz8ScTbT27IieI50GtxyeWDwqxI48n1LVYa5lsI5tYDy4/pPQDwlnerlhNRgLHJZ6BuBD3lFge9
 GbVswxk6gQYeiBs1tagqJT7g8hX6ZmBFzAxPtYAS2fXeNyBlmFzs09EcKYln8CRNeea2YHS/i4m
 ZRPjkN26sMQteXAiaGmkh13lxJK2vN8NPbQcc0lhYl2fCkPrfkog76XlWuDuv5WfeKV4INNhaiu
 Pg7LgVXF7v/EgR32ITb4JHSYV7HLoTuQmPMJvJTiH9/oH47ScE4uQXlsYK2xNBbqP+gS53+YFyk
 dGuAMpHqv2nsq
X-Received: by 2002:a5d:4441:0:b0:490:50c1:f359 with SMTP id
 ffacd0b85a97d-4d1eb7d7137mr3716722f8f.39.1796404301667; 
 Fri, 04 Dec 2026 09:11:41 -0800 (PST)
Received: from [127.0.0.1]
 (smal-20-b2-v4wan-173097-cust1152.vm20.cable.virginm.net. [77.97.36.129])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1738cfb80sm6496568f8f.36.2026.12.04.09.11.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 09:11:41 -0800 (PST)
From: Filippo Falezza <effeffe99@gmail.com>
Date: Fri, 04 Dec 2026 17:11:35 +0000
Subject: [PATCH 1/2] watchdog: sunxi: Keep re-arming until reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-sunxi-wdt-v1-1-3b3b70b640da@gmail.com>
References: <20261204-sunxi-wdt-v1-0-3b3b70b640da@gmail.com>
In-Reply-To: <20261204-sunxi-wdt-v1-0-3b3b70b640da@gmail.com>
To: Andre Przywara <andre.przywara@arm.com>, 
 Samuel Holland <samuel@sholland.org>, u-boot@lists.u-boot-project.org
Cc: Stefan Roese <stefan.roese@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Filippo Falezza <effeffe99@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796404296; l=2232;
 i=effeffe99@gmail.com; s=20261022; h=from:subject:message-id;
 bh=9RRU0S4wc5zNKLqyRDenMJHw06XQ9Lxqn0J1gwgr5g0=;
 b=LQtFjd+7si5GxYtltJXUct8jWZSYkkivximxAKgkArWhZJaNg3X8kWV+u51iJbTIuxML3KYbi
 o7tAa/VeimOBEFxX0+DH4caje7RvQbuD5zu09k47EZU+xNVLsegyY1N
X-Developer-Key: i=effeffe99@gmail.com; a=ed25519;
 pk=7PPwl4QILojrh+ATB5QOpvXVmmoxaxyLQhrLRLWEL0I=
X-Mailman-Approved-At: Fri, 04 Dec 2026 18:15:16 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sunxi_wdt_expire_now() arms the watchdog with its shortest timeout
(0.5 s), waits 500 ms and returns. On sun5i the watchdog sometimes
doesn't fire. The reset is then reported as failed, and with no other
sysreset driver 'reset' ends in

  System reset not supported on this platform
  ### ERROR ### Please RESET the board ###

On a NextThing Co. CHIP (Allwinner R8, sun5i) that happened in 4 of 6
tries, each needing a power cycle.

The legacy reset_cpu() in arch/arm/mach-sunxi/board.c knows about it
("sun5i sometimes gets stuck without this") and keeps writing the
enable bit in a loop, and Linux's sunxi_wdt_restart() rewrites it
every 5 ms until the reset happens. The driver model version lost
that loop.

Do the same as Linux: after arming the watchdog, keep setting
WDT_MODE_EN every 5 ms and never return.

Fixes: 93d34faeda4c ("watchdog: Add a driver for the sunxi watchdog")
Signed-off-by: Filippo Falezza <effeffe99@gmail.com>
---
Hello there,

the hang is reproducible on my CHIP (4 of 6 'reset' commands hung
before), and Linux's reboot, which has the loop, has always reset it.
With this change 'reset' has worked all 3 times I have used it since,
which isn't a long run yet.
---
 drivers/watchdog/sunxi_wdt.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/sunxi_wdt.c b/drivers/watchdog/sunxi_wdt.c
index 467db5fe9bf..b6cefe09029 100644
--- a/drivers/watchdog/sunxi_wdt.c
+++ b/drivers/watchdog/sunxi_wdt.c
@@ -107,13 +107,24 @@ static int sunxi_wdt_stop(struct udevice *dev)
 
 static int sunxi_wdt_expire_now(struct udevice *dev, ulong flags)
 {
+	struct sunxi_wdt_priv *priv = dev_get_priv(dev);
+	const struct sunxi_wdt_reg *regs = priv->regs;
+	void __iomem *base = priv->base;
 	int ret;
 
 	ret = sunxi_wdt_start(dev, 0, flags);
 	if (ret)
 		return ret;
 
-	mdelay(500);
+	/*
+	 * Keep re-enabling the watchdog until it fires, as Linux and the
+	 * legacy sunxi reset_cpu() do: sun5i sometimes gets stuck otherwise.
+	 */
+	for (;;) {
+		mdelay(5);
+		writel(readl(base + regs->wdt_mode) | WDT_MODE_EN |
+		       regs->wdt_key_val, base + regs->wdt_mode);
+	}
 
 	return 0;
 }

-- 
2.56.1

