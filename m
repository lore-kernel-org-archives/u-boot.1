Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EE3606A322
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wVb444gX;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Hzuhjm7s
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9809282200;
	Wed, 16 Dec 2026 11:34:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XWK1RK0OWuqo; Wed, 16 Dec 2026 11:34:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 491CC8220E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420839;
	b=b2eHZQtGijghAw7uSkaIJcRlIYPfo2peQeKi7Id9E1h1lDceTTusngZBelRRLAZb1FYj
	 IHxebdVvfBhx212G57UeE9kWRpMpo2SGMbVEgHFF+v3v21l+lpyhsOVwKncXVfcaOBzUS
	 MqlCh94+mmXOEa+GQR74MyfR9xzPjUrTqpqinVpVgQLe2GX/BMEolnPpH85KNms68fGL9
	 knukZ8s1/+jQ/IfgB9pm6IWVbdT7WgqZrK72GHqPVcHrfC6DrXj1ZxgloBqpI1AWFpmqo
	 A8H1l7NdRnVgZqC0y/u+tuTRB928cnp05GeE4qdjsVcneivwJVsrlC/qcU+dYH+fIlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420839;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XJBP/OsyhvPmRlM5/+2vHAdmuyX4mJ53lv5Z1YPCiPQ=;
	b=bXCovtWOstvwStH2s9EmW0Dsvv38rgqa0eb3bd+gW4D6T95JCnkGioqqNre193/01Ob6
	 1nsnrzhq0grv3Z/9XdTakGww5P1mBTEhteySZoPLt05VUiWOauybJBpAOI53vyIJ69bOB
	 /oHBeIHAdX8Pf5Qo7pNtVBQ8pAJ4ofkqoOaqhSBUCP19Z7/0dJY4AmI5PXtpJIXPW2r4z
	 99h3wHr3WrzNik+SdsbU3gman7LzasZ7I/LsHVSkD1iwkWA5vlHio8lnVM0vwPmKsKdgb
	 Rmj3AfRHr+4EtpFwRJUsWyo/ncXci1B20OUvyC506lu/o8HolFbqRhf0Ti5wFs5ZIGA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420839;
	bh=XJBP/OsyhvPmRlM5/+2vHAdmuyX4mJ53lv5Z1YPCiPQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wVb444gXQxfFmWmKHPpBONfeWAgM+d9Fdvod35hJiTYi4Pw0TLxlZbOmrcq/cFrp4
	 CaFBcNEsFT+prq2isyKsmqJNgpZqvwiN1tvtf6impa/5c94TKwO1yuH0w8hmRjvuSp
	 FlV/JIhOrEsxfbzZsMjFy58vhIXowOiAJVgekEk7N1ZBG6nBu+UM2yr6TgJxDeB1OG
	 KKcuoOlZB5OjYhiAwiiKu/ZSupu9S8mu4M4j16D/yZ5U/CmMU4ZDlnnl8Mj+29Yd3Y
	 fx+T4BFrb0EQ6ZXCQwa60EzybHb+WaM6vpdAn/eqMtgv8vVjb6A9CL3A2javkjRRS1
	 rHGkftQciZ/Tw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 491CC8220E;
	Wed, 16 Dec 2026 11:33:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 96C7C4AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7CDCB60E53
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6FSNsvvev4Sy for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 660B360AEA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=Hzuhjm7s
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com
 [IPv6:2a00:1450:4864:20::62c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 660B360AEA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:44 +0000 (UTC)
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c5571d448b2so23140466b.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415302; x=1798020102;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XJBP/OsyhvPmRlM5/+2vHAdmuyX4mJ53lv5Z1YPCiPQ=;
 b=Hzuhjm7scsmSosGbw9HanFWt6RdJeVxo57uqi+9jQt4m0RHuUmlH9x7O7FNaxT/O7f
 f7X6K176+dbcVP1ie9+lBESsa2Ng7DwMXAPPG8sqUYuUmKpC3XuG6z5ftXkVhwiWhL5k
 K07LzDRsQYZ97p/a5vBmvBE3vVFeP5ZU+VlgM1Z+73MAvf5/cB5z2vekufYZ7FWT4MmD
 2KfpI3obSnjLwOIE/JorXV0gVRESxoV/jJVwMdxCBv/BB1E0zAWDoALhyoECixnrwwrs
 9gzUKsW3g1QJcm1s0Q5j/zO1Ikq/E5WJQ750HjmeOATUMCszjKhx0S9zU5oWSjWpy7t6
 fs6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415302; x=1798020102;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XJBP/OsyhvPmRlM5/+2vHAdmuyX4mJ53lv5Z1YPCiPQ=;
 b=ZGZkbwaZ5D6zRrGcfntaHTG2m/vO/fJD7tzO90aK/hKjMHNWIf7QkIzM/idTMPx+r2
 6CUx1HohDXWAWbF+igF/nXfydQWkSB6VX2jkTxjNCaK8aB9izCjFCanSS3oCso6/x/ct
 Xf46JvxJFXOUTkxfNmjZXlCEGypDI5vKFyq55OJrspoyflLq6f7SOp+fyuwhgLPBQlq4
 f9Bcw5aOuTUn8dhZKXL0FMTAISFvNuF42iD1dRbjfzqfaQXZxJnSZog2Vv74T7Lf0T6S
 Up9uwLEYTR4F4PauXt/wE5BAQERJNigaqwGijXKvP9aw5SELpyERII8zMwx7uEC1OieO
 L8Ng==
X-Gm-Message-State: AB4q+uG71Gje6xC/OdfeKHjmyoczwFf8sDqQeHv1xo8YXXfyz2G4hKUT
 pHvMFUfTux4CYsiz6YC8yqKvPMS5XH/81XA9Dd4TlFDVrs86EGW9uPJbNod5OT2zSQARCgHHFKL
 pevmC
X-Gm-Gg: AZFdTZc5ix1I8sqx3EX4xqBrcoUiWeD5QMU3ISjEJZgF+VIRW+Vyj7cCGWbPteGFDDG
 q4wVg7KmLCYQ4xoVhQTYORrW+zYqfPfotO9yXfm5iwDUwcDCgzpDQRkhxOieFdRlOgbAADSg9bf
 PkEJWNiZ9rELYpcXhpfLLC//hErJTOu3XTd9peVR+GOyVEKtgAZiHlgBjf0eigfFRPTjv8W8B3s
 pBUn2k14d2BYm1KHszz1ryHAgN9/eh6aJNbJoUUvub/sH0rqmnr0FbvabbQ5DpF/hCUQEtTD1oa
 e2dWpDhNqffUnXOY1t9gjTKUX99/arPpykon4kGsv+V/ZsyU8c36PnFkdp4WNHWvAqHUKd1kWzd
 VlE05FdoH893YcSd5BRzZhwq94lC7U7+gXGMDosi2ptsqv2ews18dgeTy7u8oLu9nn18TOr12kZ
 5Znq7KUbB9HFLML8tDrQdMbxCbGR3IXPRBcTYTvUaSFzgsK9uny5qzfUwJCya9LiEiN/aDGGloQ
 Dey6j5ISssUmWfO9e0TM/DwMTzIQR/ro0ggwuT2JFgXZFY7XS0awPVjFEXG1HJ8UbVNMvZXhTl0
 objtTWwWbhTv5qx27EEcudG+OMz0uwdd0C7Sz3PNHulEa79qRhUJN7OxGY/rF7yLU/cIAHKu4fl
 jmOe1Ch3tyBelnXO/e9YwPCnzLV6LipM=
X-Received: by 2002:a17:906:2814:b0:c55:71e9:cd85 with SMTP id
 a640c23a62f3a-c566e432953mr214686866b.1.1797415301786; 
 Wed, 16 Dec 2026 02:01:41 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1b43sm63479466b.41.2026.12.16.02.01.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:41 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>,
 Jerome Forissier <jerome.forissier@linaro.org>,
 Jens Wiklander <jens.wiklander@linaro.org>
Subject: [PATCH v13 20/33] usb: gadget: dwc2_udc_otg: fix up after the resync
Date: Wed, 16 Dec 2026 10:59:46 +0100
Message-ID: <20261216095959.2079218-21-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216095959.2079218-1-anders.roxell@linaro.org>
References: <20261216095959.2079218-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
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

Adapt dwc2_udc_otg to the new gadget API. udc-core has its own
usb_gadget_register_driver() now, so drop the local ones.

Eight call sites reach dwc2_udc_probe() from board code without
DM_USB_GADGET, six boards plus the socfpga and rockchip mach files, so
call usb_add_gadget_udc() there too. Only do it once, since the board
code runs for every gadget command. With DM_USB_GADGET the driver model
probe already adds the gadget.

Build tested on trats2 and socfpga_cyclone5, both keep their UDC.

Co-developed-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Co-developed-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/gadget/dwc2_udc_otg.c | 89 ++++---------------------------
 1 file changed, 11 insertions(+), 78 deletions(-)

diff --git a/drivers/usb/gadget/dwc2_udc_otg.c b/drivers/usb/gadget/dwc2_udc_otg.c
index 4dc049d64b14..f005e05b7eeb 100644
--- a/drivers/usb/gadget/dwc2_udc_otg.c
+++ b/drivers/usb/gadget/dwc2_udc_otg.c
@@ -246,81 +246,6 @@ static int dwc2_gadget_pullup(struct usb_gadget *g, int is_on)
 	return 0;
 }
 
-#if !CONFIG_IS_ENABLED(DM_USB_GADGET)
-/*
-  Register entry point for the peripheral controller driver.
-*/
-int usb_gadget_register_driver(struct usb_gadget_driver *driver)
-{
-	struct dwc2_udc *dev = the_controller;
-	int retval = 0;
-	unsigned long flags = 0;
-
-	debug_cond(DEBUG_SETUP != 0, "%s: %s\n", __func__, "no name");
-
-	if (!driver || driver->speed < USB_SPEED_FULL
-	    || !driver->bind || !driver->disconnect || !driver->setup)
-		return -EINVAL;
-	if (!dev)
-		return -ENODEV;
-	if (dev->driver)
-		return -EBUSY;
-
-	spin_lock_irqsave(&dev->lock, flags);
-	/* first hook up the driver ... */
-	dev->driver = driver;
-	spin_unlock_irqrestore(&dev->lock, flags);
-
-	if (retval) { /* TODO */
-		printf("target device_add failed, error %d\n", retval);
-		return retval;
-	}
-
-	retval = driver->bind(&dev->gadget);
-	if (retval) {
-		debug_cond(DEBUG_SETUP != 0,
-			   "%s: bind to driver --> error %d\n",
-			    dev->gadget.name, retval);
-		dev->driver = 0;
-		return retval;
-	}
-
-	enable_irq(IRQ_OTG);
-
-	debug_cond(DEBUG_SETUP != 0,
-		   "Registered gadget driver %s\n", dev->gadget.name);
-	udc_enable(dev);
-
-	return 0;
-}
-
-/*
- * Unregister entry point for the peripheral controller driver.
- */
-int usb_gadget_unregister_driver(struct usb_gadget_driver *driver)
-{
-	struct dwc2_udc *dev = the_controller;
-	unsigned long flags = 0;
-
-	if (!dev)
-		return -ENODEV;
-	if (!driver || driver != dev->driver)
-		return -EINVAL;
-
-	spin_lock_irqsave(&dev->lock, flags);
-	dev->driver = 0;
-	stop_activity(dev, driver);
-	spin_unlock_irqrestore(&dev->lock, flags);
-
-	driver->unbind(&dev->gadget);
-
-	disable_irq(IRQ_OTG);
-
-	udc_disable(dev);
-	return 0;
-}
-#else /* !CONFIG_IS_ENABLED(DM_USB_GADGET) */
-
 static int dwc2_gadget_start(struct usb_gadget *g,
 			     struct usb_gadget_driver *driver)
 {
@@ -364,7 +289,6 @@ static int dwc2_gadget_stop(struct usb_gadget *g)
 	return 0;
 }
 
-#endif /* !CONFIG_IS_ENABLED(DM_USB_GADGET) */
 
 /*
  *	done - retire a request; caller blocked irqs
@@ -809,10 +733,8 @@ static void dwc2_fifo_flush(struct usb_ep *_ep)
 static const struct usb_gadget_ops dwc2_udc_ops = {
 	.pullup = dwc2_gadget_pullup,
 	/* current versions must always be self-powered */
-#if CONFIG_IS_ENABLED(DM_USB_GADGET)
 	.udc_start		= dwc2_gadget_start,
 	.udc_stop		= dwc2_gadget_stop,
-#endif
 };
 
 static struct dwc2_udc memory = {
@@ -939,6 +861,17 @@ int dwc2_udc_probe(struct dwc2_plat_otg_data *pdata)
 
 	udc_reinit(dev);
 
+	/*
+	 * Without DM_USB_GADGET the boards call this from board code for
+	 * every gadget command, and there is no udevice for the parent.
+	 * The driver model probe adds the gadget itself.
+	 */
+	if (!CONFIG_IS_ENABLED(DM_USB_GADGET) && !dev->gadget.udc) {
+		retval = usb_add_gadget_udc(NULL, &dev->gadget);
+		if (retval)
+			pr_err("failed to register udc: %d\n", retval);
+	}
+
 	return retval;
 }
 
-- 
2.53.0

