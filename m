Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982EE606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wMp1R0Go;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zpM7KDcJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0E7BA60F56;
	Wed, 16 Dec 2026 11:34:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CXZITxN1ZRDa; Wed, 16 Dec 2026 11:34:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1C75560F96
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420835;
	b=qoVmcTzvuw1tw94AyG4tt7xxRC75wWabETfBWuNIvT9ao+aeSF0GJOz7GtTuxZVDpJd2
	 MUw6M8guEGIKt0/09Q0cu0E6MhlhKtwOL/3Ei0ET/Utzpo2D5pWG7v1uSpFpYPs664A7E
	 EQNXNAedGVi9Vxty4rB1vXgZy3CUVHELDI2kZp0aeIYH/FMPP+ONA3aHgrmKFgs58FJh2
	 Y2oujZ98vbifRDEj7tSnSttHhuVpOTWR1tgqcinm4bl1vIhsFvS27PbFuWdCQZdL8yz8v
	 nXsQELItuj7mi7y2PX2LuvrU2lPEQiyPm2Y6ybot57uys4r2tvtYfnOLK3I0Mclo61w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420835;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=EgExA5Udf5ajub+fJFDXn+pBrXNscb/om/qO1qpWaUs=;
	b=EAgVMagw85eIHw/Vatl1bywWE9s96+AUBoUgmZ0mnifIQ2y/rjS5Y39WDTpzcs4UeJuX
	 pqmSmkb9rhBQJuYopLozRBBzj7f+bDus6BI7WW0xyUWmbk07+qgagr3Bu/BZYo18OtQQ3
	 3y+hp8JGp8uYR9onSVqjmy6Qd7QZj3vkwpHrciTCNq8GxJnzStwJ/WphombRWIHhSFlx/
	 Cs4tgI0Cat0g7yShA4BhkaXQJ8TkZwNj4pJzvNXG4o2vGLgO2T1ia88W754NIRh3JMEho
	 Gy3HisokCzLNryX6bu3M62uhYbpg92iMgHelkTGeNHI4dNFs+cDhZHzGd/vYjWcxhng==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zpM7KDcJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420835;
	bh=EgExA5Udf5ajub+fJFDXn+pBrXNscb/om/qO1qpWaUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wMp1R0Gou/pAWIrVKgi/RPaCBUcXHUCMw1Wmi213Hn3K/avKu0hXkj9gO1I3w1fPf
	 Typ0qWKdJ4GnRXQ90D4Ue0P5PKfBjRLXEqV7ec4rqzD+hu7TxrztyI9+/NBpJ5fvnQ
	 4v8pQeIPiN84IlArNtpVdvGOylllAsY3pXoKTqnD/a7QvSPJtgWCNgAU4CiG2E5mf3
	 SOTeUsmsmQ7pGoUteScm77NkpgN/QJzsnNODzJ2+Kz2hCyGB4SQbm/+j/HxtjHGXbs
	 JG5+zTt/aavyKoVMKtOxQRBu39Cd9F64RpLhdfcoOfz4UxThLsg5WFqpT90rRELT8G
	 bJlZBNq+rYeEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C75560F96;
	Wed, 16 Dec 2026 11:33:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id A7D16111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9A26460E3E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ord1Qkx9cTIT for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B60E60AFB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52c; helo=mail-ed1-x52c.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=zpM7KDcJ
Received: from mail-ed1-x52c.google.com (mail-ed1-x52c.google.com
 [IPv6:2a00:1450:4864:20::52c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9B60E60AFB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:07 +0000 (UTC)
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6b8791443e0so237984a12.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415266; x=1798020066;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EgExA5Udf5ajub+fJFDXn+pBrXNscb/om/qO1qpWaUs=;
 b=zpM7KDcJUBLRZkTlc7omT+Phi3LU9Uyxxt9cXl4StQHn+i78Fc09mlgTObB2i5p34c
 Egm2ZQTNa407shuXq83ggnMu6HlbL+SyWD1t2cCM+7CkgOO7++z8a5emKJ/pdY7H/BvZ
 hyJfR8vGua3gGJSLItrTZAWocnIwueHDwiMeI1DAm2XYHBE+Bdta/EQxs2mbC+6ydEZt
 S3pcpNWXqSNC07oBn6MRix6RQJbQZSqjYk9PQVT/jWemqFkTBnCO2kgvSUXpx4lt/hZJ
 yL3DzX5DTVLTGV41x3sSOhOHORnDwBFWrjLruG9OZThzVDlA8VEKyum0qG1ASv5LZJ4t
 P+tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415266; x=1798020066;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EgExA5Udf5ajub+fJFDXn+pBrXNscb/om/qO1qpWaUs=;
 b=jN/6uYtEZWGrX40uV68QqYFUhDt5oWhFkpa+xeeUeZb36ek8evV9AvWDlG/PCuty72
 5XhmY78rW8krDKqydoHRTn8POhu2POZk2FRLkmAsQfiOU3P/FbbyzKM3dBkOGOo0Z4HD
 /LTUrAweLEN7ku4OTZf71arYhPH+9yxuZidr9ZcX/pMNThOfJKB6af7D9HzcHpxm29iB
 cXytCzIvZOvuWaCbgCTk4RGfepCOfrikLR3/JLi6ZGILDRk9b1MbRAkADfje+hMvjXx3
 91y8gauaQzAuRmy8iNiufFW9HZaMep6zd9HNiMcd9TCy4wxisW1vAOejvhBFhtwjBrcw
 3Gpw==
X-Gm-Message-State: AB4q+uF/xpnpZskoqwOcmpnUStCImM5pN4JWfp8zvP1N7aA41GqpAzAw
 7IoNd+xDOxsK6WMyyjX5fOgC24nciWuu8cNelQVpOyEyRd3IHEuHv7H3nX3cvruwVGkyMmLh7lM
 9ur60
X-Gm-Gg: AZFdTZePKie9OZFxESd5p1KfsxR80Ix4SLdZ4HMi+taBsKc8lZ2vuuQeG/Bqywmn1V8
 tZYbMN4LqXAEPY0aLw//hI+IrnmA5Uzeyn+fCSGPMWTgguuKz/hGiLAAmddobXzVnW4mWzu/AHA
 fhZJq3nkxpfmankBR4UZFivbt2sirq5weaC3ckUsdobtHHs1Jo8hukyxqnF0a+ow6SnhXLB7RZi
 bGXFhuUJ3HfLkI2z547UXNETbdGMeARxDU1UPF782ZfyVa/jpljWbROofFKBqItu9PBHj1FYxmL
 C4SGo+iK7hCuOT3ebFeWqAvar09b3nmBTgnf0/c3MbwXfWi+qnMEWYOZSgGRA+px0VVcUJbYiyM
 cP0kmJBp3gABr4Bmw0VXGIRsbn19yIxL68jYRa97gv2LSpGAk7UNSaqYzU3X1GEHLz4qsqbmEsk
 LczIpjTthqL2FGgTHQhVIULwDgwk4h5Pyfae1TFzW+c5jqqthdHSnY2OQakoAYulfUF2DpAD5Tm
 MhBODyk9Vc1dFFDBQKW/0AdcB7S8WncP+z96aFqcyoiwwqB5M0UuAn9c+2GMYE5hXKjrsRRLGrD
 3+teVj/5smngdjWPwaByivVQjEXIv9aWa3bl5ynRPbjF+Tzh9qJQbGBpbg94UCWmbPw4berpRgG
 Y1WlRWdV9GImizufoKkxH+2O9igo1ZFiNZBDK6xZ+DWkRJo6wKPGw
X-Received: by 2002:a17:907:2908:b0:c52:3341:b4f1 with SMTP id
 a640c23a62f3a-c566e42eaddmr185361466b.1.1797415265755; 
 Wed, 16 Dec 2026 02:01:05 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f17920sm62937166b.84.2026.12.16.02.01.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:05 -0800 (PST)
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
Subject: [PATCH v13 18/33] usb: gadget: ci_udc: move to the udc-core
 registration
Date: Wed, 16 Dec 2026 10:59:44 +0100
Message-ID: <20261216095959.2079218-19-anders.roxell@linaro.org>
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

udc-core has its own usb_gadget_register_driver() now, so drop the local
one and the matching unregister.

ci_udc has no probe and no board calls into it, so there is nowhere to
call usb_add_gadget_udc() from. Take over the controller and set up the
queue heads from usb_gadget_udc_bringup() instead and let udc-core bind.
Without this udc-core never sees the controller and gadget stops working,
topic_miamilite for example. It still builds, so nothing catches it.

udc-core calls udc_start() when it binds the gadget driver and udc_stop()
when it unbinds. ci_udc had neither, it set controller.driver from its own
register function. Add them and keep that assignment there.

udc_stop() now frees the queue heads and gives the controller back, like
the old unregister did. So the next gadget command takes the controller
over again in usb_gadget_udc_bringup(), and the gadget is only added to
udc-core the first time. Before, ums after usb reset used freed data.

Tested on an i.MX93 board with ums, the host enumerates the SD card as a
USB disk.

Co-developed-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Co-developed-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/gadget/ci_udc.c | 63 +++++++++++++++++++------------------
 1 file changed, 32 insertions(+), 31 deletions(-)

diff --git a/drivers/usb/gadget/ci_udc.c b/drivers/usb/gadget/ci_udc.c
index 53796887dac9..9291cf9e61ef 100644
--- a/drivers/usb/gadget/ci_udc.c
+++ b/drivers/usb/gadget/ci_udc.c
@@ -94,8 +94,14 @@ static struct usb_request *
 ci_ep_alloc_request(struct usb_ep *ep, unsigned int gfp_flags);
 static void ci_ep_free_request(struct usb_ep *ep, struct usb_request *_req);
 
+static int ci_udc_start(struct usb_gadget *g,
+			struct usb_gadget_driver *driver);
+static int ci_udc_stop(struct usb_gadget *g);
+
 static const struct usb_gadget_ops ci_udc_ops = {
 	.pullup = ci_pullup,
+	.udc_start = ci_udc_start,
+	.udc_stop = ci_udc_stop,
 };
 
 static const struct usb_ep_ops ci_ep_ops = {
@@ -1139,44 +1145,15 @@ static int ci_udc_probe(void)
 	return 0;
 }
 
-int usb_gadget_register_driver(struct usb_gadget_driver *driver)
+static int ci_udc_start(struct usb_gadget *g, struct usb_gadget_driver *driver)
 {
-	int ret;
-
-	if (!driver)
-		return -EINVAL;
-	if (!driver->bind || !driver->setup || !driver->disconnect)
-		return -EINVAL;
-
-#if CONFIG_IS_ENABLED(DM_USB)
-	ret = usb_setup_ehci_gadget(&controller.ctrl);
-#else
-	ret = usb_lowlevel_init(0, USB_INIT_DEVICE, (void **)&controller.ctrl);
-#endif
-	if (ret)
-		return ret;
-
-	ret = ci_udc_probe();
-	if (ret) {
-		DBG("udc probe failed, returned %d\n", ret);
-		return ret;
-	}
-
-	ret = driver->bind(&controller.gadget);
-	if (ret) {
-		DBG("driver->bind() returned %d\n", ret);
-		return ret;
-	}
 	controller.driver = driver;
 
 	return 0;
 }
 
-int usb_gadget_unregister_driver(struct usb_gadget_driver *driver)
+static int ci_udc_stop(struct usb_gadget *g)
 {
-	udc_disconnect();
-
-	driver->unbind(&controller.gadget);
 	controller.driver = NULL;
 
 	ci_ep_free_request(&controller.ep[0].ep, &controller.ep0_req->req);
@@ -1193,6 +1170,30 @@ int usb_gadget_unregister_driver(struct usb_gadget_driver *driver)
 	return 0;
 }
 
+int usb_gadget_udc_bringup(void)
+{
+	int ret;
+
+#if CONFIG_IS_ENABLED(DM_USB)
+	ret = usb_setup_ehci_gadget(&controller.ctrl);
+#else
+	ret = usb_lowlevel_init(0, USB_INIT_DEVICE, (void **)&controller.ctrl);
+#endif
+	if (ret)
+		return ret;
+
+	ret = ci_udc_probe();
+	if (ret) {
+		DBG("udc probe failed, returned %d\n", ret);
+		return ret;
+	}
+
+	if (controller.gadget.udc)
+		return 0;
+
+	return usb_add_gadget_udc(NULL, &controller.gadget);
+}
+
 bool dfu_usb_get_reset(void)
 {
 	struct ci_udc *udc = (struct ci_udc *)controller.ctrl->hcor;
-- 
2.53.0

