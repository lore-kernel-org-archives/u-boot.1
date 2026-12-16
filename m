Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06526606A32E
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=netg+aAW;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cm0b0qfv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D65818228F;
	Wed, 16 Dec 2026 11:34:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qDrWO6enQnhf; Wed, 16 Dec 2026 11:34:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8921E822FC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420860;
	b=FkW/dTTEh31c5pWqdj6Q26e/ZVLWdGJz2G+SqyLH97pwi47cuvUftY8fucMnPDkolT5C
	 TkAcrjqezSIDWgOUHATzoTYhhPKx4TcOqYquhW7nB0Nrp2m6aFmN9Y60wyWmacmdxkicA
	 5RVMcsrWTYjUmKEheNAQ7OZKOmcD1w04zlY4BfjdC9OlLRUl7RkreJAqi5R0qdVhMkJgP
	 7P02t0ebPMeldH1yp9DKpLcQVo6Mx3sSvkqQY5tb4IOUbD51Utn+fJ4vsBBxBOBFkhB03
	 k4sHyzSrhKDb8Uemtn3eAJHsB7PN8htg63YKJJLttqbsiRHgWQK96fmWr4a2zbt7GDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420860;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=T+tlimA3RMLnpdLyxNIk8nPlCVrdAhOF5LzuNtE7mY4=;
	b=szPottbDldTO01X9C3B0RJhD7jE82B6sFY+NsJwIZMvYiM81zCWLwpRPuEBf1BtkWcPb
	 ese/T2PstsUBGHZK91IpKTlzRelCMj7LQcnFT9AjcyIGMA30nw7g6d9Bc2wrfhDvethx0
	 WuYodUY27GLFbGdeGaJFQ9EcMjuPssTMsZGIPwOee5QvtoRFMuhMWNcrNkPdnK87f87Pi
	 I7CEwzyrcNYSf103iZcgwbHszBtYn82t1eOMTrh5x5aEmAX8yXu6ZLh9n0P0LXpNBJ+zM
	 eMU6wVp8Kc4o1niGFHOAe+UfGvWe0ka6G+dB3QWxocLIQznde9KDrUJwF0+GHlrMUSA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420860;
	bh=T+tlimA3RMLnpdLyxNIk8nPlCVrdAhOF5LzuNtE7mY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=netg+aAW7PxlAZgZtjUqHSzhM+dLAJA8zR6beDfrz7gUYJMtH9ZFUXEO0Uo6jM5uT
	 ZLLAUqKy3XIaIi2aRjtJysouh9nHSzXW97kLlIvMy0lNFU13w1RgbPVxqfQtau6F+/
	 wKXg2IpOrftSu1zMhVRGQo0A4Q5n7UxToKylYNCwPUh3aC16AdXsYrqU89e+VulzK9
	 jWOKZsnZpmRGle0WSuOaCpFkhU9wfDRULpUPmcx+IQZR/EycsdNVaEzfOTAUKPbPZA
	 ONVcOi4Zx3Ag0stMl0twumfRWOfl2ibCYC/EnEi2oDY9acZz9dHN4ZtYzKPLtQ2qUC
	 EwlJqmy6pZmqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8921E822FC;
	Wed, 16 Dec 2026 11:34:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BDDA54AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A3F93406B8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tXWzlHcZlHtt for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 82513400F1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=cm0b0qfv
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 82513400F1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:56 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c5664cc0120so18543366b.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415314; x=1798020114;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T+tlimA3RMLnpdLyxNIk8nPlCVrdAhOF5LzuNtE7mY4=;
 b=cm0b0qfv1X7t/HHcd5sTH1BswJEL1uwbzE2AdN9gvdwJfOgtz1I2qpK4wSa4E7wAID
 4HZiIKet0Qil0fKn5IcX6KVi09aQXqFs1ikw2ZyYDk2jecEQ/gE0y0hUGBUqk+aXUMPk
 Y9gpzsvLN2KcMiAoBPdnTVWJwCj7/rrwwMFx/NqeyDNXtt1ie8VaybRf0DS7iRTi8JDk
 y2k65Cgidjg57WiSqrJ2LnOTnNZHXF96+Wy6X3b7iK10KoEWbQLG7AhZUuZtny17csC7
 03B49NPE356bAE03FpO784rzjOHPMhF8NEkQR6e+NgD1JQOt6HIM6bJ1ISjnvPHVgtP8
 /63Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415314; x=1798020114;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T+tlimA3RMLnpdLyxNIk8nPlCVrdAhOF5LzuNtE7mY4=;
 b=tlgxKm+MaTAQD3itgC8ZBUqJRiFhD2Rsprt+mXWfuWUzD/DrlR/6eFfBBFbuf9UcJo
 JOg7rpq9HSu5tZHuK0cNVISSDXg8Xo77YBeLuWyfMXXcG/+FOQ8NjH4B29RjR2M/8RlV
 3REFPgqOFr+4eXg+4vawxKJ0BhDx25sAninx4YI7tG3S9vNB+s2oNKo35A4e7VyIrPYf
 RuABKyinknWrG80ggcvVeBotl8UYY31A/5S/JQIwpUZ38g/8TPMYnHFsL5FYFWDY5XOs
 lhqKsEmURLs1S7f8+YWZ7rWsnojdVOi6SCFfMo77qpZtJv9dwEVEasF2Qebl/3JhCj4Y
 XY1Q==
X-Gm-Message-State: AB4q+uHG5noHM7Wmbgx1eYslO8Q9M49SNN4E3gcfi7luLHUOkeo3J4HM
 RTGcBwJN/B+T7nnkhTX1JVA0y6mMsUqCqQckNsak/tDCIAye4cNKLJOeh/9JDmKCO2ZHMq6+2L7
 j8ju3
X-Gm-Gg: AZFdTZeKjFZ6htSdDNvolf5WAEwz6hCBaQ38aZMf+ia1vthZCdbopkxTRbwsjRLRCoW
 sRwDnTEUTFAsxvAoWVG5qJfEaZwWn49MDUm09auq4HinJNwhwyl6t+uUJZzIYfDfmWhfxg5c5wc
 FapWkaPhRerYmLrGEkQ/7Xg+nJotOfNNIut+JXYYCP3yHRoyVdXR7QzucEgyYqRg2/xxnML/vdD
 IJ0kOSbqSgFLAD2MXLw63Uz+MXIfaS4FU+HFQcO51ABQpUpkYe4tBYYTyjoRi3sNgTeALPxJ3In
 xcTxeEWYKwDjqq9YEcrHG6S+u+hBc+lk0L5v/7xoi03tk8S145npzFOC3Xo7Zc4hZIDZlxoLAV9
 ZJSKTi1dX7s+r4HnEAthCb+tB5V4C13HmKK/p7WW6wnebmrKtduz2It1uLO3hlohcxQXcK3Ltus
 JzjWd9IWqhW6NJL7tffGNH8YfaN6rShoFBTZAXHRE4N79Y8qMyQZpTZiAW0ZXEuC4dHi10X33+g
 2NyRwEurYTu2C+66PVCGTbUZKIIUJSKl/5ancnzCNAtdqcevcaiXmno5jywDUv8zJi3WI4TB1U/
 1D6oG+QGnX/zEIk923r9YtiK3g6ZrTFKmfOUoucOJVF6GEWqwRZ/QJW0DBGNtwXxA+UGOYCVw2R
 IWwnwhLtSWb7ETl4LgX2XWWpT6tpQefw=
X-Received: by 2002:a17:906:410:b0:c51:8bf:9f22 with SMTP id
 a640c23a62f3a-c566e750a14mr183449266b.2.1797415314217; 
 Wed, 16 Dec 2026 02:01:54 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1b43sm63479466b.41.2026.12.16.02.01.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:53 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 29/33] usb: mtu3: set endpoint capabilities
Date: Wed, 16 Dec 2026 10:59:55 +0100
Message-ID: <20261216095959.2079218-30-anders.roxell@linaro.org>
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

mtu3 already uses usb_ep_set_maxpacket_limit(), so only the caps field is
missing. Without it usb_gadget_ep_match_desc() finds no endpoint after
the dwc3 resync.

Set the capabilities like the kernel driver does.

Compile tested only.

Suggested-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
Link: https://lore.kernel.org/u-boot/87v7az6l03.fsf@kernel.org/
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/mtu3/mtu3_gadget.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/mtu3/mtu3_gadget.c b/drivers/usb/mtu3/mtu3_gadget.c
index da633faae7b2..f209bf47d073 100644
--- a/drivers/usb/mtu3/mtu3_gadget.c
+++ b/drivers/usb/mtu3/mtu3_gadget.c
@@ -591,10 +591,20 @@ static void init_hw_ep(struct mtu3 *mtu, struct mtu3_ep *mep,
 	/* initialize maxpacket as SS */
 	if (!epnum) {
 		usb_ep_set_maxpacket_limit(&mep->ep, USB_HS_MAXP);
+		mep->ep.caps.type_control = 1;
+		mep->ep.caps.dir_in = 1;
+		mep->ep.caps.dir_out = 1;
 		mep->ep.ops = &mtu3_ep0_ops;
 		mtu->g.ep0 = &mep->ep;
 	} else {
 		usb_ep_set_maxpacket_limit(&mep->ep, USB_SS_MAXP);
+		mep->ep.caps.type_iso = 1;
+		mep->ep.caps.type_bulk = 1;
+		mep->ep.caps.type_int = 1;
+		if (is_in)
+			mep->ep.caps.dir_in = 1;
+		else
+			mep->ep.caps.dir_out = 1;
 		mep->ep.ops = &mtu3_ep_ops;
 		list_add_tail(&mep->ep.ep_list, &mtu->g.ep_list);
 	}
-- 
2.53.0

