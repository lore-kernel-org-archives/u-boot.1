Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44192606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FLY5laQY;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QvkjfN8Z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24E6741130;
	Wed, 16 Dec 2026 11:34:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z-E8yfrT9Sqg; Wed, 16 Dec 2026 11:34:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 203DE410C0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420844;
	b=jAjgh0WEUwAa1v2kBjd2HRdyjo6wyyIwrEm0bGT3D3LjAhhJdHJ+8Y2Teuo877nyP+6x
	 SYtkiXpYYAVkJEUGYPW65ij546+L91mVGVdm8ECxQYFvqJK7Kv7C/utInyUCP4Mu63+1M
	 EiYPHJ/m9x4vsIcwLjH5uuzq8ffn0c1XwnBeIlTzpCjCnThtZ+7Tj7TK7LAyJpeVHCEMA
	 SKOpgjh0NriePmanfQo49dl0lWTJlDs58MHO373dlB1z7jSFsX0oN2wBzl6vr+j75P1xW
	 GIgji4efP+3hih4GOhC/LMbBdO6bzNE2I+ML4W1ih/SMgc+z50zuF9i0yxQBHZjr3Sg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420844;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=m74K57aRohJYqYLJOZz3SHbV1NLzrx7im5oYCzLZJWA=;
	b=N42Qfmly33wR3XMH47VQs4n6353clVhZZQVoJjlAmS8p/AfOtz2GFQSGTbt8VlGEnx12
	 Ju/53ggqui6QxTgeR8iAnFANaXQdn0VxhHOYXzwXNIWzXzDcgRdSHmlRQV9Pv8f2/wv5Y
	 Tnrzs7MUVrvPgScJ0zs0wZrCEveRuwlhtKoK7AsFia18hsWuDNjPvppukxcwD+aD/fv5O
	 eAwiYRvwji6uOHt2GrwufwizqFHwm+50WywNzZXNKlF+BGXll4zcH28tT1cmOGae9GVYa
	 2y3WCfgact71gIPf4P5ctPLOpamJYQjghqs5Pmgp+L4dQxRSEiuVt6fPEOboTKz1jwg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QvkjfN8Z;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420844;
	bh=m74K57aRohJYqYLJOZz3SHbV1NLzrx7im5oYCzLZJWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FLY5laQYMQoDj2IeHchOB8eJI/Y3cRCzirttzFqGstdIbnCCtptmdPJrkU1aXnhQC
	 wObAIlxuwUCAk2BgysYD7Leq+cmQACHP+5vZlKH2Lsug3u52U/OxDty9m6UDVnpdIs
	 ueGmd32HiQWpcSxqp60VEc01Tl4JxS9y4qpT0ghUEhIGh+1b78DlFFbcJ3wWQywRc1
	 pR6vFtK4PxJzwpGeb96RXQ5IRVS1w+htWN849G1RMMkKFGcAF+gtH+ddZ3AvIDWVH9
	 +deRrLfUrQah4yTSx9HP2bdCJEBpKshMPjl7rUQ5VOHko6DNXhsjFS8QpgKV9CwIip
	 aSAs0n0QKozNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 203DE410C0;
	Wed, 16 Dec 2026 11:34:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E7AA4111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D92E940F35
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id arb7ApqTXJRl for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E08B840EF6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=QvkjfN8Z
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E08B840EF6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:46 +0000 (UTC)
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c566239dd09so18960666b.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415305; x=1798020105;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=m74K57aRohJYqYLJOZz3SHbV1NLzrx7im5oYCzLZJWA=;
 b=QvkjfN8ZvJE/acXWK/cHy3J5kWVqO+1d1nETfbfQfc+3WGxQc33ZMZ2HjyEde+dY3A
 wadGefGTZr0wy0MlYMAcXYCksaJSGSrw6aDUJCXq2gUrpko6tVE0cTKLG9nNmAUAn7mU
 utyo0nzxCQdKHw7NtUTq3HwHoWd3FVI9MQwp1lnBWvsTewaVW413BDz/ptSfh9wrd34g
 ++sMCcdyvfiHrsQyku2WrZenTivMFDf/ZYKR84qI2BhKyM+ZgrUXTBkd2J1r1n5qIaI0
 qwRYbbRVnYE+KkaEf4EErMM5212DW2DGzGypfrkGKsDO7/PikY5kLhw9RIrJtHfu289a
 Xp+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415305; x=1798020105;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=m74K57aRohJYqYLJOZz3SHbV1NLzrx7im5oYCzLZJWA=;
 b=VsvagOiHsVuz9dkZk0v12kQtYY9w/pbDUd+7e6xclQgPUlec6/6SEQVsC1tmPJ+rWd
 CpPhVAxYMF11nxNLQIjku/xUI9Db/0GfOnEEGEXgQWsedKyvpqUtp/A/1X8L5KxtkVyD
 4nY5gU4qNzIzToBojwyoKjsUBLIvUAIBwssNdGLWbxhDe5tZUwg9V3x9wWFT5xyxi+ZC
 nITvlKXPOZpHeLX7GlZ1edJ56nCdeOkabGFCbFtY7BEtW6hgkhRpaJg2wjkKgxw+R/jg
 rlO5Novtyvh8EgTtdVku4Z8uI4UqYidCXkA+gRTT/gsdpYBpzg6MMGkpNvRdMUvp8ev9
 v9BA==
X-Gm-Message-State: AB4q+uF03wgM13sLK0zNiP6qj9/bKQ1t9dp3ONqaJ94zR8qfdXzfLGQy
 /YK9NOhl5/HfqiZg9sL+t8jxzU2iFIF46MD12U41r94q4fp81PJ/AisNLOjCfwPFow84cYC5NUA
 e9xSt
X-Gm-Gg: AZFdTZcoTT82MLU0zPSaAcDtHFn32WDayRxlVTtWa77Gjt9amYyn01shi7d+haZp/76
 ewJmmm83XHolTyI7+NU/TYMR6S3s5GPnUQZWP6mDzGDs9xsRikJ/x7Xb+CqyQIpJp+yz6Q7uziH
 nAohdieKwT2I9id7g61mkxhQyU2OHCJa5LjrT3o758Vx3bEtLko2DDSxTwjn/5bKw018MMJeRvc
 NQ60IMwUfmn/7wYlB0X9DG1femgtCzTHiSbZKVnbSUIpx3Bz4x+cZCo/SiIQD5Mon4DUHqRnmFa
 ClJ5f24vKbiECp7VmY27jmiSiNe//G1Nr78Yfq/6FbIv2m9ieVxpEorapj6LfHwo2WawWnP2ur9
 9qf+tUL+eQj0mxcjLWkFJZGGZo9CPwVohY4zz1sxT4WEnhm4aGfL4tZR9XhG6qSS9XTTMBQcmbZ
 BzqymewhoUS9p/HOoF3h3tTJQltS62shxB8kywEmKOwbfArVUV77+nnK/GEAJiNjC/Vi6ejqaEp
 ZvK8i7gDRqXpdkUy6G5Z2heNNmTWrHRmmx57Q6fFT7w18chPxmDpAWetaOWbkDAxv9T3klG0c+X
 QP6vXLGXUTZB8SDZEjajT0uWOyybugFkbYHxC7JNIHnXNzwUnUu6OHCQs9H+AZ2Zuj4eXU5syF5
 6Ln7YPn9LhChrgoJLrAWvWXYyU8wxs+E=
X-Received: by 2002:a17:906:af7a:b0:c51:3b84:6fb8 with SMTP id
 a640c23a62f3a-c566e753d25mr184297266b.4.1797415304583; 
 Wed, 16 Dec 2026 02:01:44 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1b43sm63479466b.41.2026.12.16.02.01.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:44 -0800 (PST)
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
Subject: [PATCH v13 22/33] usb: gadget: at91_udc: register with udc-core
Date: Wed, 16 Dec 2026 10:59:48 +0100
Message-ID: <20261216095959.2079218-23-anders.roxell@linaro.org>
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

udc-core has its own usb_gadget_register_driver() now, and it only
knows controllers that called usb_add_gadget_udc(). Drop the local
usb_gadget_register_driver() and usb_gadget_unregister_driver(), and add
the gadget to udc-core in at91_udc_probe().

at91_udc_ops already has udc_start and udc_stop, so udc-core can start
and stop the controller.

taurus and smartweb call at91_udc_probe() from board code and there is
no udevice to use as the parent, so pass NULL. udc-core only stores the
pointer.

Co-developed-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Co-developed-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/gadget/at91_udc.c | 56 +++++++----------------------------
 1 file changed, 10 insertions(+), 46 deletions(-)

diff --git a/drivers/usb/gadget/at91_udc.c b/drivers/usb/gadget/at91_udc.c
index b3c780a4e35c..ee2af2d699ff 100644
--- a/drivers/usb/gadget/at91_udc.c
+++ b/drivers/usb/gadget/at91_udc.c
@@ -1435,52 +1435,6 @@ int dm_usb_gadget_handle_interrupts(struct udevice *dev)
 	return at91_udc_irq(udc);
 }
 
-int usb_gadget_register_driver(struct usb_gadget_driver *driver)
-{
-	struct at91_udc *udc = controller;
-	int ret;
-
-	if (!driver || !driver->bind || !driver->setup) {
-		printf("bad paramter\n");
-		return -EINVAL;
-	}
-
-	if (udc->driver) {
-		printf("UDC already has a gadget driver\n");
-		return -EBUSY;
-	}
-
-	at91_start(&udc->gadget, driver);
-
-	udc->driver = driver;
-
-	ret = driver->bind(&udc->gadget);
-	if (ret) {
-		pr_err("driver->bind() returned %d\n", ret);
-		udc->driver = NULL;
-	}
-
-	return ret;
-}
-
-int usb_gadget_unregister_driver(struct usb_gadget_driver *driver)
-{
-	struct at91_udc *udc = controller;
-
-	if (!driver || !driver->unbind || !driver->disconnect) {
-		pr_err("bad paramter\n");
-		return -EINVAL;
-	}
-
-	driver->disconnect(&udc->gadget);
-	driver->unbind(&udc->gadget);
-	udc->driver = NULL;
-
-	at91_stop(&udc->gadget);
-
-	return 0;
-}
-
 int at91_udc_probe(struct at91_udc_data *pdata)
 {
 	struct at91_udc	*udc;
@@ -1540,6 +1494,16 @@ int at91_udc_probe(struct at91_udc_data *pdata)
 	/* Clear all pending interrupts - UDP may be used by bootloader. */
 	at91_udp_write(udc, AT91_UDP_ICR, 0xffffffff);
 
+	/*
+	 * The boards call this from board code, there is no udevice to hang
+	 * the gadget on, so pass NULL as the parent.
+	 */
+	retval = usb_add_gadget_udc(NULL, &udc->gadget);
+	if (retval) {
+		pr_err("failed to register udc: %d\n", retval);
+		return retval;
+	}
+
 	INFO("%s version %s\n", driver_name, DRIVER_VERSION);
 	return 0;
 }
-- 
2.53.0

