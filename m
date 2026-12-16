Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45442606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OMuJRFYu;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qoMHMD2B
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1BCD38221F;
	Wed, 16 Dec 2026 11:34:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mXAnabqaeguw; Wed, 16 Dec 2026 11:34:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C1B78822C3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420845;
	b=VgEY5dcKTBsnQZAer8MVjPfbKcnYEL61CABkgXuk8AavC5Fxq4nKH4gjJ38JmUAb4jxg
	 VCI/eAElu2eu3FRNpfO1oWioyaZecisFkd2YlGZjViv6SGT1px5npIkM8rUVI3+eZZDZX
	 kGk+DNZG20vtwOkkHdkVfsTZMbAA00JqC8OhxOsoDXNr208DQdj8vABgHmgaLXiCRkZEM
	 X+RDf9ff1czLekZ6FF+M1L8fKzK7Ka4RJ5n7LE36uP93Aw4TJSSJiKBOewPHFSVqTTnzD
	 yN+ndkrw6UpxbcxkfRIDPO8XDvr4WlMnWFnXoPA+CjuVRBKkd6PW3A2MSrXf5/vb0yQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420845;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=oUHGwzOzXHZrGFZzsVsmXz23Z9nOkvNHU+4DOPj8tMc=;
	b=c8Kr//gCl0OC0mjAEHOrkyxE2BZUnTpSsizDMXjPFKeda8XeLUaZGRpsM7ReLSeDx3JB
	 MvDt3+EBoQn6wOLl3nJgLWvnp70w0b0F9xIy1o1/FYGBQZ3jazhT3a7buUE9FEQ2iQSQP
	 Z0oR0A3Zuf3LD9O1ldzwC6fJvQ2jvMonkpyJRvGv6XGw8USlXWMuUSyIvBsvI05HbVD8+
	 NXd4+HzSTW/IA4SBje8kExXP/mDHuhUp4GneHxgd+pVpaSFRb5z8/wurk63+s2SQJQDFO
	 0ln1cU+XWDgU2xTWRwOG0bqn2CwtD4OYMYOfGnFo8YGUhpo9IkdXeF0DZAOcqgXopNA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420845;
	bh=oUHGwzOzXHZrGFZzsVsmXz23Z9nOkvNHU+4DOPj8tMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OMuJRFYutM6IeYea6XUsozkQ5Omflxnf4C2yj34f+tvmUexh6Jdu+NlFVCdHdh/2S
	 1xM/K8/6mBVoC54nAqNAErpmRFqbUJ4UkGQOfrzIYp9YXeF/WV/Xl1YWOTNEPk8Xyl
	 IF42cSD1/VmxuvNSe663a77sFwFgakgvBALYkPRnhFK6d7ObuNeYlmfmbY09/q6SQy
	 THqf3C2YJEvBp2XemNfLMqnU5HUSSYcb58adqhRv2Yftpl8YiZ9DNBooR7IjyqLGUi
	 q9fTT5X+AnBG+TgDNCO8ErC4vWfYbVeGsK5Uzbbl7A6/YZJ1y6MDoHElweM3Yf9fJo
	 ImsdfrMwCh1hg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1B78822C3;
	Wed, 16 Dec 2026 11:34:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4BC64372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3DFE960E3E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DsGAVF_PajDw for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2DB9160AEA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::531"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::531; helo=mail-ed1-x531.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=qoMHMD2B
Received: from mail-ed1-x531.google.com (mail-ed1-x531.google.com
 [IPv6:2a00:1450:4864:20::531])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2DB9160AEA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:49 +0000 (UTC)
Received: by mail-ed1-x531.google.com with SMTP id
 4fb4d7f45d1cf-6b87040a20bso243621a12.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415307; x=1798020107;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oUHGwzOzXHZrGFZzsVsmXz23Z9nOkvNHU+4DOPj8tMc=;
 b=qoMHMD2BrM/hckcDiGD6kTS5rOQNi2/nSmJv1jufsIK8vuIj4uc7BJh0G5fZuttTDz
 E5AsAcgdDMVBLpMC0rNG04fCxrJjv9JWqgCe9AIBXcQBXy2DkveBSmJoETs36gg7lll7
 M/bhlWq/Xr7w+lFvX+BBl+0iZCyN4wNQz5wLJ6NBK4VU8L/pq12+UV7qQYDfdRzz8E8C
 XTD2EzDn/dEkocbFE36mqGqWbsUYAm/Y07fBAD4fCqTbhe5ggM8jaM2DtLd2RgceSqbJ
 nweCwOCYQobjPvrLo5cjYebwUemJLD9CQCXU0fLcmYLWnVP6QpnKThThojBmeZMVCylf
 cg8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415307; x=1798020107;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=oUHGwzOzXHZrGFZzsVsmXz23Z9nOkvNHU+4DOPj8tMc=;
 b=jS5vBS9u6vXErxjLWn/xH2GXIXXxyM/8ijZVtPtkNV0FEDSNN6HML2habBsv/wF0Fo
 q8rAyfMHyWDR6xcq+XbeS7mRKthSErJZpRCdudbNxcG81tcqg6nZvMJZm8ic7B1Se2+I
 qxIwvUf+WSn0IRjSBKhfSm4yFU+AqVQTYFqvbRhFsdXfMbpUaoM2IphSI8aorZ8/c8H+
 tPeIo/nzAqdUMU/bikZdnuCFkVkLiAbz3eI6ZGuKgc/iVOUOT2e6EJpVa+bpHZMM1XhT
 qSED547dok9/8MgG5juX9RIhNHlETQb8S8IcNDuOfbEf9GlwDSn3jOpfm8nwq2yoOJRn
 92WQ==
X-Gm-Message-State: AB4q+uGo9agf9DuuGnDW3xx3ZY+53C2ErhGcmkTgwBZg0vW5BkfotZ9p
 L4AIvarpS2pY/emQIj9QwB3YnQRFRXwD7wYz2EjAjv3BQVfTYqwEPuRCHE4/CxuryIri1U/fVhn
 j+PzX
X-Gm-Gg: AZFdTZeYVmU9OL2Nhky2YbhepQXJT+7wTot5fvEdazkqZDzh0h01Nlaa0VZi1qP98Py
 3HxjZJO3gFAtxzVxEHzZPVTScHKZs0VpFw8wrMbGbC2ad0efXl3VZJ8zILX5pyuOYnj/UEEQb9D
 H4ptlhQtjsdATkA9Mhcvz7vuAK4loCcJMcOcB6T9WiYAoWiUxM4r0J2WNzvT77TSeXDUrY/29jT
 XoAlbj9JOuoRWPfABM8DDrALtRCKvEWt1wdL5+pzUBVjIqziE3OiahRzmV5JrH1m5mi5pRQlZMD
 RVQGUdKtLUhqa6mQLCc7FtK63asNiLfN+wGBld/UdILtqbew/r26TJqScdAmrM3SPrShwNMncEX
 twtY4a1Q3YP8aVTwNb17egeeEiHjYqjN7w478RXm2kKPlJO6HdrxVDvQQenUbsJFK6zzQ8F/dUP
 DQX37UihFVeDB//MamDr2QxAsGKQWcEpYvZQYxzNWxWlw2DOx6+sJY/jptSE/zk5pvoZKTPIfye
 RyNItOLVIo1ynFYY51vkhIN+H6l3nuJ5Y6MP/Pk6Ydt2LtNxW0Ez6FINO9iaf8yIeV9Asaz40Xq
 40iDC/VpxqyYPFUefVcJMlivVqnBX1IzUgHZEuLcHrd6Yt4oWpioOgYZbVy38DlA2Egv3SLUznF
 WL+xBm0xdg3O2Q8qIyeaonPJswIvIAOj3n88NCvG07gKDT/EVb2iSkg==
X-Received: by 2002:a17:906:ae53:b0:c55:791f:fe45 with SMTP id
 a640c23a62f3a-c566e61f44cmr167211066b.2.1797415305940; 
 Wed, 16 Dec 2026 02:01:45 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1b43sm63479466b.41.2026.12.16.02.01.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:45 -0800 (PST)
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
Subject: [PATCH v13 23/33] usb: gadget: atmel_usba_udc: fix up after the resync
Date: Wed, 16 Dec 2026 10:59:49 +0100
Message-ID: <20261216095959.2079218-24-anders.roxell@linaro.org>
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

Adapt atmel_usba_udc to the new gadget API. udc-core has its own
usb_gadget_register_driver() now, so drop the local one.

udc-core starts the UDC with usba_udc_start() and usba_udc_stop(), so
build them without DM_USB_GADGET too. The non-DM usba_udc_probe() adds
the gadget to udc-core, otherwise corvus, kstr-sama5d27 and vinco have
no UDC.

Co-developed-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Co-developed-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/gadget/atmel_usba_udc.c | 94 +++++++----------------------
 1 file changed, 23 insertions(+), 71 deletions(-)

diff --git a/drivers/usb/gadget/atmel_usba_udc.c b/drivers/usb/gadget/atmel_usba_udc.c
index 0caf8b8b7b45..4df013bf215f 100644
--- a/drivers/usb/gadget/atmel_usba_udc.c
+++ b/drivers/usb/gadget/atmel_usba_udc.c
@@ -24,11 +24,11 @@
 
 #if CONFIG_IS_ENABLED(DM_USB_GADGET)
 #include <mach/atmel_usba_udc.h>
+#endif /* CONFIG_IS_ENABLED(DM_USB_GADGET) */
 
 static int usba_udc_start(struct usb_gadget *gadget,
 			  struct usb_gadget_driver *driver);
 static int usba_udc_stop(struct usb_gadget *gadget);
-#endif /* CONFIG_IS_ENABLED(DM_USB_GADGET) */
 
 #include "atmel_usba_udc.h"
 
@@ -536,10 +536,8 @@ static const struct usb_gadget_ops usba_udc_ops = {
 	.wakeup			= usba_udc_wakeup,
 	.set_selfpowered	= usba_udc_set_selfpowered,
 	.pullup			= usba_udc_pullup,
-#if CONFIG_IS_ENABLED(DM_USB_GADGET)
 	.udc_start		= usba_udc_start,
 	.udc_stop		= usba_udc_stop,
-#endif
 };
 
 static struct usb_endpoint_descriptor usba_ep0_desc = {
@@ -1235,6 +1233,27 @@ static struct usba_ep *usba_udc_pdata(struct usba_platform_data *pdata,
 	return eps;
 }
 
+static int usba_udc_start(struct usb_gadget *gadget,
+			  struct usb_gadget_driver *driver)
+{
+	struct usba_udc *udc = to_usba_udc(gadget);
+
+	usba_udc_enable(udc);
+
+	udc->driver = driver;
+	return 0;
+}
+
+static int usba_udc_stop(struct usb_gadget *gadget)
+{
+	struct usba_udc *udc = to_usba_udc(gadget);
+
+	udc->driver = NULL;
+
+	usba_udc_disable(udc);
+	return 0;
+}
+
 #if !CONFIG_IS_ENABLED(DM_USB_GADGET)
 static struct usba_udc controller = {
 	.regs = (unsigned *)ATMEL_BASE_UDPHS,
@@ -1255,52 +1274,6 @@ int dm_usb_gadget_handle_interrupts(struct udevice *dev)
 	return usba_udc_irq(udc);
 }
 
-int usb_gadget_register_driver(struct usb_gadget_driver *driver)
-{
-	struct usba_udc *udc = &controller;
-	int ret;
-
-	if (!driver || !driver->bind || !driver->setup) {
-		log_err("bad parameter\n");
-		return -EINVAL;
-	}
-
-	if (udc->driver) {
-		log_err("UDC already has a gadget driver\n");
-		return -EBUSY;
-	}
-
-	usba_udc_enable(udc);
-
-	udc->driver = driver;
-
-	ret = driver->bind(&udc->gadget);
-	if (ret) {
-		log_err("driver->bind() returned %d\n", ret);
-		udc->driver = NULL;
-	}
-
-	return ret;
-}
-
-int usb_gadget_unregister_driver(struct usb_gadget_driver *driver)
-{
-	struct usba_udc *udc = &controller;
-
-	if (!driver || !driver->unbind || !driver->disconnect) {
-		log_err("bad parameter\n");
-		return -EINVAL;
-	}
-
-	driver->disconnect(&udc->gadget);
-	driver->unbind(&udc->gadget);
-	udc->driver = NULL;
-
-	usba_udc_disable(udc);
-
-	return 0;
-}
-
 int usba_udc_probe(struct usba_platform_data *pdata)
 {
 	struct usba_udc *udc;
@@ -1309,7 +1282,7 @@ int usba_udc_probe(struct usba_platform_data *pdata)
 
 	udc->usba_ep = usba_udc_pdata(pdata, udc);
 
-	return 0;
+	return usb_add_gadget_udc(NULL, &udc->gadget);
 }
 
 #else /* !CONFIG_IS_ENABLED(DM_USB_GADGET) */
@@ -1318,27 +1291,6 @@ struct usba_priv_data {
 	struct usba_udc		udc;
 };
 
-static int usba_udc_start(struct usb_gadget *gadget,
-			  struct usb_gadget_driver *driver)
-{
-	struct usba_udc *udc = to_usba_udc(gadget);
-
-	usba_udc_enable(udc);
-
-	udc->driver = driver;
-	return 0;
-}
-
-static int usba_udc_stop(struct usb_gadget *gadget)
-{
-	struct usba_udc *udc = to_usba_udc(gadget);
-
-	udc->driver = NULL;
-
-	usba_udc_disable(udc);
-	return 0;
-}
-
 static int usba_udc_clk_init(struct udevice *dev, struct clk_bulk *clks)
 {
 	int ret;
-- 
2.53.0

