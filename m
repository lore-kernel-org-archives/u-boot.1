Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF89606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zckJO/2t;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OWleJ0p/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2FBE0822A9;
	Wed, 16 Dec 2026 11:34:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7JSsakXTO-Ej; Wed, 16 Dec 2026 11:34:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7E88F821C0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420853;
	b=gd3G1dbv6w5CjM/jYZ1Hohk4x8afZdbGH3VdyuZ4WImOUyGUAFuf87yHbomrLzhKp7ed
	 84QqvYOxnyz6VpSg7xfkw4/lrrDUWn802wAvcsFngtzRD1LxyHfWDvmTb5L6D1gpeHQjH
	 qVVaRMoe6bXN+lBTa/9PSkg7f1TXcc/YnmJRGHom5aDFw3ZzvzLYxzgbZHIQX7RydvAc8
	 qDY1m1hTSspPc1jsHbQi6LnWuPZcl0Fd/TfQG7Gcp27jSQYYLOoVw3T3VfqrOcmGPowZs
	 0qBvWZ7ItKwGVwrCVt3wz47a8+s2Ih6HSd6uKkUhahdXK+8Qn630dYPZ+k50htkOljw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420853;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=33cEKM3J/a++Z7XM9TGSWj16FwieEgO7bvuinWAmRsk=;
	b=DNPOx2kOI8dE3aFvjBgu3ICMtE2JsxNLfiI6mdbigHG5P3xBfmMhRLxUUgnuALXbq5jr
	 2JIkW5+/zy9XHTMNzhzokb/QqqUnrMuIpEwwUb5A55061ShWQIfLgD8xK1IicHrlGmqwV
	 9ZkWAz5qAQcbRnZdCBHqzcMQ7tsQdMaG5bzb7cJlXQN0MYR424WzRl4Hlw0IvVec92S9E
	 6qk3sXvqcbAUsy8lmgP3raca1q7ta4i8E5i8s+uo52rq4EVEKDlo3/dppVUSNviZgfFP/
	 aE2PPwzor/LF/0fCsO9taEnGDmFTsyQjd5uJdr4RbqVukIsom3qhavMs1yMEKZAOcQg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420853;
	bh=33cEKM3J/a++Z7XM9TGSWj16FwieEgO7bvuinWAmRsk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zckJO/2tN8eMyqEtkMIU42+KhfEIJblVOQ9WYWdeXHHbY7nrM4K/KpVLF8W/WvBf0
	 NsVJV0hYj1l+KBClQukWnoHZuVfDJmJZhovaDD5MdaA7yoZn1FOkmZAJthcDYBZCGN
	 85OcDmeNLvFq2Zg5cnb1VqQV9a7j4Vk2a/P0wXtsIyD9kDtM/Lmg6jmtr9kjid0hJP
	 IoMZF5TP5S+D03U1rBNfjhdn/AWoBegWvWAkwS/RBVNCO2rcltTbO6z7vkzuZbrx8/
	 CX9wYlvUzP0vMjaz8PAIKJP0jxDwt838/J6pDvUAzLdyeHfF5ZIL8kEt0nR81aqQTA
	 layogYEhxNGyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E88F821C0;
	Wed, 16 Dec 2026 11:34:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C5900762
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ABFB8400F1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J8ZA443AAMwX for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 802E1406B8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=OWleJ0p/
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 802E1406B8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:51 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c524ceb14ddso20545366b.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415309; x=1798020109;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=33cEKM3J/a++Z7XM9TGSWj16FwieEgO7bvuinWAmRsk=;
 b=OWleJ0p/FSHv23+TGmOACdD37ojSdkTMk9GbjiPcakcCVl9yL8rnNejfAXDV16kPms
 Z9w4gDO1c56dc/ZmFPxboCLZ0PTDkLjpL4YBsrxRCY4gyxcm25k8R9cXthxlR+f4x9AJ
 4dujj0LRiztFsYT/vSLBg8hi1EI50rDjE9EeaiXr8zyRLjJH0Egw1Pl07jMdJ7bpqCn/
 D2UKXuynHksiYiJQpZkEHIJXfTh86tP8h6Zu+JH2eptb4O57kxmqOSUSaswKYtGKeUQn
 6nuy6wkOBG2keaSTdpc10QtswT3Kna6xA31NYm+iqhLwOTAnTJ3/Aul7wUvjfuNJbpeX
 zLcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415309; x=1798020109;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=33cEKM3J/a++Z7XM9TGSWj16FwieEgO7bvuinWAmRsk=;
 b=l5+sa1ZyFG5cboPw9b+vMft6Js85RrL5TuJWf759/r95Yz6yZ/8RbAZbHMwLJCNHTf
 YekkCrg0nD4gYys4FD0rl2AhTrFUI/HrmIIN4FMHyu89x0iMQHfSKm8HYxNoQoE55KbC
 U17JJ7C5u09aZTGoFd88vCFwbF+ebZtIJTHnCocT2Lk6gCB7WzIRY/d8V2/0MbchPNqt
 2yIHb+zsOGCwm5ycpIgvn2XLrKAAWJxjMcoxw4Fe5NPgAivZFYvIDg3FrM673dr6aRlK
 Sf2sytrSVvBhIM4th5uBquYElZZPOtYt9/EoNsTok6fscA0jgwb8ZGwoB0yM8hlPeBSn
 TEQw==
X-Gm-Message-State: AB4q+uGT6QwHz+g4pkkKh1YgXRjIZCmd4R2ijzrIf8azuYMYNITcJsne
 M1n8zwN29eXmbo157DtjnWAVdGYUo1z36wHww6NfeaMdFMp56Igwv1xjjjkpHLII7k8ctEXeYWn
 Az7S0
X-Gm-Gg: AZFdTZdaP/oLEQGYUs7iQPQGJiTGi6ihVWQgPm2djmefQzjlED8yy50vlQ/31bXnnef
 x9LZVMiYK9va1aVCVvjoPviAiV7MNo1gX2+6MHst1k4YYQ3PTkbKwZTHr1uezpwJ95JlTD77MEF
 06IooBuktiRN3OjAwRTBVgfcWVXlvFR4H30gBRixZfpUtbsCHw9Ve42apAXNqvrP35KxBoHSyDJ
 74pWTtbE/K5ck4UV8ItvQWiL3OSMUwRhT/xRsLpPSl2lTrZ2pWftTJ6i+7SIX9gqUmMDgZqUpHB
 f8gVMcQNsn+kodSXmzSUQFIac0SWZxnh1NjaIOlbzkjxOW9CkQRQ8nX5RhvH3yr/f4cqdBLiOwX
 9VTrgt8NxdbslBpmVvhovw0O+Vi6dsP7f4LX8nggnxXUnGydJOFGBudbnLVrCSS12RlGdVe1TYs
 YwvZ+gFBNaAVPqC1SxUIpidF3ul482o6fmEh4602CCOJlSy/r8yQCaCRN8Nn06dr/8u253SATDn
 NnZJpLKVaFNYYB7lbrgspbQYwj73mW07H/LKEURqcSd1Ufw6KxJS5d368AjK/224waFMS8cvh3o
 lj1kZuVtu51TBwlM3Yuoxd+jxBFdLOd3bGPyOQ8uws36grnd0usDRwJ0xg1tVHtdCP+jM0lzElo
 VFU0uKNHM/cgyKVYVvaZ6EDQTZsSwlhk=
X-Received: by 2002:a17:906:c7d1:b0:c55:8aca:1aff with SMTP id
 a640c23a62f3a-c566e206ae0mr180267366b.0.1797415308715; 
 Wed, 16 Dec 2026 02:01:48 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1b43sm63479466b.41.2026.12.16.02.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:48 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 25/33] usb: gadget: at91_udc: set endpoint capabilities
Date: Wed, 16 Dec 2026 10:59:51 +0100
Message-ID: <20261216095959.2079218-26-anders.roxell@linaro.org>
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

The resynced epautoconf.c matches endpoints on the caps field, not on the
name. at91_udc never fills caps in, so usb_ep_autoconfig() finds no
endpoint after the resync. Same problem dwc2 had, fixed in
commit c5c4cc4c6b98 ("usb: gadget: dwc2: Set endpoint capabilities via
.caps field").

Move the endpoint names into a table together with their capabilities,
the way the kernel driver does it, and copy the caps into the endpoint.

Compile tested only.

Suggested-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
Link: https://lore.kernel.org/u-boot/87v7az6l03.fsf@kernel.org/
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/gadget/at91_udc.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/gadget/at91_udc.c b/drivers/usb/gadget/at91_udc.c
index ee2af2d699ff..a8ca22c906c6 100644
--- a/drivers/usb/gadget/at91_udc.c
+++ b/drivers/usb/gadget/at91_udc.c
@@ -51,15 +51,23 @@
 #define	DRIVER_VERSION	"3 May 2006"
 
 static const char driver_name [] = "at91_udc";
-static const char * const ep_names[] = {
-	"ep0",
-	"ep1",
-	"ep2",
-	"ep3-int",
-	"ep4",
-	"ep5",
+static const struct {
+	const char *name;
+	const struct usb_ep_caps caps;
+} ep_info[] = {
+	{ "ep0", { .type_control = 1, .dir_in = 1, .dir_out = 1 } },
+	{ "ep1", { .type_iso = 1, .type_bulk = 1, .type_int = 1,
+		   .dir_in = 1, .dir_out = 1 } },
+	{ "ep2", { .type_iso = 1, .type_bulk = 1, .type_int = 1,
+		   .dir_in = 1, .dir_out = 1 } },
+	{ "ep3-int", { .type_int = 1, .dir_in = 1, .dir_out = 1 } },
+	{ "ep4", { .type_iso = 1, .type_bulk = 1, .type_int = 1,
+		   .dir_in = 1, .dir_out = 1 } },
+	{ "ep5", { .type_iso = 1, .type_bulk = 1, .type_int = 1,
+		   .dir_in = 1, .dir_out = 1 } },
 };
-#define ep0name		ep_names[0]
+
+#define ep0name		ep_info[0].name
 
 #define at91_udp_read(udc, reg) \
 	__raw_readl((udc)->udp_baseaddr + (reg))
@@ -1469,7 +1477,8 @@ int at91_udc_probe(struct at91_udc_data *pdata)
 
 	for (i = 0; i < NUM_ENDPOINTS; i++) {
 		ep = &udc->ep[i];
-		ep->ep.name = ep_names[i];
+		ep->ep.name = ep_info[i].name;
+		ep->ep.caps = ep_info[i].caps;
 		ep->ep.ops = &at91_ep_ops;
 		ep->udc = udc;
 		ep->int_mask = (1 << i);
-- 
2.53.0

