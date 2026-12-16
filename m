Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD34F606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=y4DTxYHq;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qYP6VK51
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A87D410D6;
	Wed, 16 Dec 2026 11:34:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yI3UuDhvUNCh; Wed, 16 Dec 2026 11:34:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1451C40EC4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420852;
	b=ZTQvVszPrRv94PqypA5YGZ7RJIp/iN++4gd0XHHwRiF1afk5aZByf9CYSWfxgy0IVkwT
	 UYYN0iy42ndczld2/Dgf7n3M9b/NHNwNLyc42a61pTWGQJFxZ7MLD7bhD63MNL8fH5Et5
	 lsoPBEA6diPNcTeHdqMW6/lCmJPDYmNHb17omyTsHKk6VboBrowuIghXBDm7zO/CQHhaS
	 0Cj5bwYiijettOANAkqSj3nBp8oU0h68fZqiPyOrTHH/XQpBTQcR3ot1AnMDz5KErGbCO
	 0JFjULHrdYkKLdBuaO1CwLH7oN6F8fhgEG+V5d5MD3nlgzCvMIoayTtzVXxKWAmpjDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420852;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yYV2SHJFnJrKxIggdbEFTP3NiK4Vx0/S6+xctXH25yE=;
	b=eKTex/uTDAbIWOTo0ANuCDBnlmSVAYpaqSp1j8cFhr2oeCQX+66EfQBuivT4a1HHyCam
	 2EpUucFVa3+zbrxrGRZRNlaCUJEyj4rt9iZ8SooNpKW6Y+vMYY29J4dS+ajLgG3m37NJH
	 mMcji2ydo5t0QXt8X06plwZrgZuquVFTiEEpwIYcN15DoPiWU0dAgzWDnjzhKphKwyu6n
	 KvxCT79MkIXXSi+r20XTXSXh4BLe7Z0NQEHJ01futnQ6cnI7Y6q6FF2H2HXn4gGlUDLeq
	 bLx+OAZ2vQINjMao4fOClBuFMqTyrjfh9/t6KsTV4Haio8wGnoqxWN/PsSIXTAdZ6Dw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420852;
	bh=yYV2SHJFnJrKxIggdbEFTP3NiK4Vx0/S6+xctXH25yE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=y4DTxYHqJtA/3ZxPvRl0eW8Dn48G6JuQo3sE4WH932U/YlRahkO37SknU/SvJ4lXk
	 AGM7y520L4bU1v3JtWwTOUW+59ijDAS3G/wgACa3XKADF2gEBpKOhDVdDSk88J5pNE
	 yyk8njgw2VE8xufdJdSJQ1Yf9gxw8QVtU11N9j+1SsF52FSck8ERByXasys6TQXzhL
	 d5MJAZqd6DPdJj8nNC7/04NlYbYWX73x91drrkKLjr0wl4IVlkVxbZdPNYwS4qazfl
	 w82Z980aSSQ06sLhKLcQmN31LsrPHGLH6RPKsvBHhT6Cig6D/i/CA013PHonX2J6F3
	 /GFoYyefFpRZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1451C40EC4;
	Wed, 16 Dec 2026 11:34:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B7D4B1A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9E0DB60E3E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CuKYC_6EaPTN for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 96C5460AEA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=qYP6VK51
Received: from mail-ej1-x62a.google.com (mail-ej1-x62a.google.com
 [IPv6:2a00:1450:4864:20::62a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 96C5460AEA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:52 +0000 (UTC)
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c558b4e6057so27640066b.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415310; x=1798020110;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yYV2SHJFnJrKxIggdbEFTP3NiK4Vx0/S6+xctXH25yE=;
 b=qYP6VK51aOM2upALfY/MZMVHBmbdE+nmwPHGNZFiBF3V80cjcXxPc9AEHksizPW3JL
 St18bW5bT1Qvuojh/aQ+Qwa8z4DtjwLjfqEgCWDbCrksja/J5jgOGTXNMjDDztU9wVKr
 uJ9ccO6BcO+1mUM6n0B/CXq0YAGRVGN+Dpsk/9QGBEQOBKhywwYr+LX4uENz429JC0o4
 uFrPZn2y4+alRS8v5/uegh9zM6E4DHT5x5nkojd1ZA22ayFMy7myGdisxPiA5XYwzGYc
 yaw8azaHFCUlLJ2JxHEnc3eQKea4Mu5QY3arih2s4eJJF6J1JlIn2vJ8GYUAx0s1cKxh
 Shhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415310; x=1798020110;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yYV2SHJFnJrKxIggdbEFTP3NiK4Vx0/S6+xctXH25yE=;
 b=ZrKO1Y9EOkYfUpU2dqQ3sklArtgcwlGsNqw7UQZNVw2DiovZbUll+f1eZojha69wpu
 S3Afd+nSsA0TuFOKF5vQc8ddt06EWwD7dGCGSbECUUPYQmK0UVblX4xekkhScByYPrb/
 M+bJ33E2T/zHw3fBMJQLTQFRxJqIeh6jAUJvoECvXInmazFGO5/sPE2ATRBfw9OYigTH
 5JDgPnAA9SiYJ585JuAribvb3e/6SxbCzYIv0bkl51QUubPvcJ3enfElwE8/EDj8yWD8
 5NrZZgEEihE7JBXFzZAUfTYifbPsmhxOn0gnGuOrZ0I3Cqf1/E7TNyq1QLXvDWxyt1Gd
 3czA==
X-Gm-Message-State: AB4q+uG7ftm+BvLAOiHQd6GY9sBMslYYKLNflnbGvFW0xCjJiGOMbOhd
 6J0aDYGzwV5Fn2LhyDi75j9vt8lmBJOwPjDewkOhK6/EkDTD/EaPZrB77vLE1b162Lq0KUMaUaM
 S2S/D
X-Gm-Gg: AZFdTZdfZMCPyVI7s7nOslrVOi90PgwyyGDvEY/TYfVeoKDXUHHRDpbtbmu9ag52qCI
 4DVKOtfWfNYlvp5IF6OOdkq0mp15ib4cTT9RGJZDCEI0tKwV2EJEaT7MK6Q9gMQp67vX3/3/Yh3
 JYf9+jhsCqb1c6Pc8wFQLc/kMLgNA8j1mn3bnC/PxUT93bIcDyPbVIOFUlaqXa4YU5mvpEwy/Tt
 hXPR6B2Ylz8croXtUQscUm6/MjDfIgjy+WmPSCdU41LEnfEOSKjNEy7/Uen6lsAGb+OOE2sn6qQ
 PO2P+a3NaOJudEaNqYL3reRtCyMA08EPBesozsocKU4802fUfE2DzcObjELUnL2D3mV/BQXa8eR
 5EGSS9r7Al0l0/zF5oi+RYeg9/2P70TR2aiC1hpAUhE6qRbBJykjLz4Ty/G4mzcBcUTL4P4KLSP
 1zpHFbik8jTXPXHRI/YVBqtsWpK/9eoSdH0pq8LCJHR5Fh1oiRhCDxogsBjq9VGKbe2Qko8Gbfg
 bRbloU1B2nqPQWSrDRqkA0JJbEtaONGoVbJ3o3VeG377e/VVi1NAS/HQZm/w1M79Sz1/Amr0Pmu
 pSSKTwlGu/KGA18qoNbl6qiFE5Vtc/vnrG0Vjh682S4RMXSVYlmXPOP1LVuqsXGkzjhVxsghNul
 RqIJE/MKrTd9pCZKE8BeWAaIX4fz+Wh4y
X-Received: by 2002:a17:907:c96:b0:c55:8557:5a7d with SMTP id
 a640c23a62f3a-c566e41c76bmr193572666b.1.1797415310157; 
 Wed, 16 Dec 2026 02:01:50 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1b43sm63479466b.41.2026.12.16.02.01.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:49 -0800 (PST)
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
Subject: [PATCH v13 26/33] usb: musb-new: fix up after the resync
Date: Wed, 16 Dec 2026 10:59:52 +0100
Message-ID: <20261216095959.2079218-27-anders.roxell@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adapt the musb-new gadget code to the new gadget API. udc-core has its
own usb_gadget_register_driver() now, so drop the local ones.

Without DM_USB_GADGET nothing adds the musb gadget to udc-core, since
the usb_add_gadget_udc() call in musb_gadget_setup() is not built in
U-Boot. Add it in musb_register(). Otherwise the sunxi boards and the
other non-DM users get "No UDC available".

bdata is a void pointer, so drop the cast on it in the
musb_init_controller() call too.

Co-developed-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Co-developed-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/musb-new/musb_gadget_ep0.c | 24 ++++--------
 drivers/usb/musb-new/musb_uboot.c      | 53 +++++++-------------------
 2 files changed, 21 insertions(+), 56 deletions(-)

diff --git a/drivers/usb/musb-new/musb_gadget_ep0.c b/drivers/usb/musb-new/musb_gadget_ep0.c
index 25b1de6e58f9..726864aa7979 100644
--- a/drivers/usb/musb-new/musb_gadget_ep0.c
+++ b/drivers/usb/musb-new/musb_gadget_ep0.c
@@ -320,51 +320,43 @@ __acquires(musb->lock)
 						goto stall;
 
 					switch (ctrlrequest->wIndex >> 8) {
-					case 1:
-						pr_debug("TEST_J\n");
-						/* TEST_J */
+					case USB_TEST_J:
+						pr_debug("USB_TEST_J\n");
 						musb->test_mode_nr =
 							MUSB_TEST_J;
 						break;
-					case 2:
-						/* TEST_K */
-						pr_debug("TEST_K\n");
+					case USB_TEST_K:
+						pr_debug("USB_TEST_K\n");
 						musb->test_mode_nr =
 							MUSB_TEST_K;
 						break;
-					case 3:
-						/* TEST_SE0_NAK */
-						pr_debug("TEST_SE0_NAK\n");
+					case USB_TEST_SE0_NAK:
+						pr_debug("USB_TEST_SE0_NAK\n");
 						musb->test_mode_nr =
 							MUSB_TEST_SE0_NAK;
 						break;
-					case 4:
-						/* TEST_PACKET */
-						pr_debug("TEST_PACKET\n");
+					case USB_TEST_PACKET:
+						pr_debug("USB_TEST_PACKET\n");
 						musb->test_mode_nr =
 							MUSB_TEST_PACKET;
 						break;
 
 					case 0xc0:
-						/* TEST_FORCE_HS */
 						pr_debug("TEST_FORCE_HS\n");
 						musb->test_mode_nr =
 							MUSB_TEST_FORCE_HS;
 						break;
 					case 0xc1:
-						/* TEST_FORCE_FS */
 						pr_debug("TEST_FORCE_FS\n");
 						musb->test_mode_nr =
 							MUSB_TEST_FORCE_FS;
 						break;
 					case 0xc2:
-						/* TEST_FIFO_ACCESS */
 						pr_debug("TEST_FIFO_ACCESS\n");
 						musb->test_mode_nr =
 							MUSB_TEST_FIFO_ACCESS;
 						break;
 					case 0xc3:
-						/* TEST_FORCE_HOST */
 						pr_debug("TEST_FORCE_HOST\n");
 						musb->test_mode_nr =
 							MUSB_TEST_FORCE_HOST;
diff --git a/drivers/usb/musb-new/musb_uboot.c b/drivers/usb/musb-new/musb_uboot.c
index 43ab3245e5c3..db399dd55a82 100644
--- a/drivers/usb/musb-new/musb_uboot.c
+++ b/drivers/usb/musb-new/musb_uboot.c
@@ -383,45 +383,6 @@ int dm_usb_gadget_handle_interrupts(struct udevice *dev)
 
 	return gadget->isr(0, gadget);
 }
-
-int usb_gadget_register_driver(struct usb_gadget_driver *driver)
-{
-	int ret;
-
-	if (!driver || driver->speed < USB_SPEED_FULL || !driver->bind ||
-	    !driver->setup) {
-		printf("bad parameter.\n");
-		return -EINVAL;
-	}
-
-	if (!gadget) {
-		printf("Controller uninitialized\n");
-		return -ENXIO;
-	}
-
-	ret = musb_gadget_start(&gadget->g, driver);
-	if (ret < 0) {
-		printf("gadget_start failed with %d\n", ret);
-		return ret;
-	}
-
-	ret = driver->bind(&gadget->g);
-	if (ret < 0) {
-		printf("bind failed with %d\n", ret);
-		return ret;
-	}
-
-	return 0;
-}
-
-int usb_gadget_unregister_driver(struct usb_gadget_driver *driver)
-{
-	if (driver->disconnect)
-		driver->disconnect(&gadget->g);
-	if (driver->unbind)
-		driver->unbind(&gadget->g);
-	return 0;
-}
 #endif /* CONFIG_USB_MUSB_GADGET */
 
 struct musb *musb_register(struct musb_hdrc_platform_data *plat, void *bdata,
@@ -444,11 +405,23 @@ struct musb *musb_register(struct musb_hdrc_platform_data *plat, void *bdata,
 		return ERR_PTR(-EINVAL);
 	}
 
-	*musbp = musb_init_controller(plat, (struct device *)bdata, ctl_regs);
+	*musbp = musb_init_controller(plat, bdata, ctl_regs);
 	if (IS_ERR(*musbp)) {
 		printf("Failed to init the controller\n");
 		return ERR_CAST(*musbp);
 	}
 
+#if defined(CONFIG_USB_MUSB_GADGET) && !CONFIG_IS_ENABLED(DM_USB_GADGET)
+	if (plat->mode == MUSB_PERIPHERAL) {
+		int ret;
+
+		ret = usb_add_gadget_udc(bdata, &gadget->g);
+		if (ret) {
+			printf("Failed to register the gadget\n");
+			return ERR_PTR(ret);
+		}
+	}
+#endif
+
 	return *musbp;
 }
-- 
2.53.0

