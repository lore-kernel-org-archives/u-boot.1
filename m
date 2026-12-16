Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82844606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PWW+Qiq7;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fRyNLn+m
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C65D60FD8;
	Wed, 16 Dec 2026 11:34:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XxT3PH4KjEWO; Wed, 16 Dec 2026 11:34:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DDDE360FB8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420856;
	b=EJYQmr4sGm0ggzp1wirxKHolq4dMmWavuOZod4JaHhQhaRJsYf2UDPavRLhC2Ed/T9Ic
	 vwG0VCDiYnLj+ZXiZeQhTFl69N/eEHs+7mdfboKD5dT0rfa9y/Ue7G7yMGef2+Yt6Hvhp
	 DtRzj5JAUKP8nS9228wA3ZxLee6XQGmrodqLdklqIfyGEnQmmjr/626UQrqMieaLWO1dc
	 EPYcJPJ3UgUwm5Hg0/EyykPtj/FDF2ZPr/TGDbSdX6PlKMLyif1p1AUXig0dCsAmvrjoc
	 wMZEUWUe4AnpvqpEz5VZqpRt4S7ESry5EsHXj7Z1Z8n0eiWFye0FimsbyClGmVKIjlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420856;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=fMwwX0wjaGbPfILTlAay1EU0VhwLuv+VN3wxeP/afWY=;
	b=oxRpEVMEGhWVTQrAtofsD6OEOCQXC991p+ZPjtL57i931qpFxFJW69rgK9G86GD372/Z
	 AskrXMcqsF1E+I4wSv8uCwRWuanz0l0+l39PllIz4DCTJ5BvFpINReVmkI0ohkhkulGZ1
	 uHXTW1qcSpeX0L7fUOy1KkNjLy8ZzfyBoMc6W7sNHAR3MjyVvJW2vSi6AICOQVpc4g4xE
	 LiQwj7h3t/1bQXSqBLRidfb8t0gz8ijTtXXgj8jYeMFzObipvncDfL22FwLt9iTLDf6Lq
	 H1kmo2Ovms9gw+jHpbWA8DRQVGTV/1fbN5L5ZJ1rhrvfsrnlTeIpFaAogDodBCDMGuQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420856;
	bh=fMwwX0wjaGbPfILTlAay1EU0VhwLuv+VN3wxeP/afWY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PWW+Qiq7VW06MHjiKVvkBmVZudxXwf0eZtwDBrNtIIk8N6Lh4ltUgy6RBc1F4rckU
	 X7/tQ54RdzuMDsYwvLKD75+TLwcqJroJkRGMHuVx3nIgK6IRBR5hb0JvOSmNs4jNlA
	 oC0whRWnWC94G4WXJBXGp9+I18seURY7MJlLnfCdTAwWROAa/oeKeUlcNEa9vA5F0i
	 g4hTPYvCA3rvGk3r265hjDQl4jhkuIYiPBnff+OmrqxX3tXI3fDwlwjUbxPkMRtGwK
	 8T71jztZ4m1BIQHD3GWBczJ+KF5OfLtxv58b0O4d52SUoRylVN8Eo/Uo1PFmdI/X8f
	 jVfWrp6zqYXQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DDDE360FB8;
	Wed, 16 Dec 2026 11:34:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 24FF01A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 221DB80CCE
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y1LzdTYqEM7B for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 01FA180D5C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62e; helo=mail-ej1-x62e.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=fRyNLn+m
Received: from mail-ej1-x62e.google.com (mail-ej1-x62e.google.com
 [IPv6:2a00:1450:4864:20::62e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 01FA180D5C
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:53 +0000 (UTC)
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c524ceb14ddso20546266b.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415312; x=1798020112;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fMwwX0wjaGbPfILTlAay1EU0VhwLuv+VN3wxeP/afWY=;
 b=fRyNLn+mSW8eTsyHvH0Vutpbi2eoucNmS/qMv7woJq5tfN6LViq8I1/olZ/SgWn5AH
 Dsrj5toX3oFlpmNSw2YhS0v7PYX4VSHYEAypsQG+6VIjAhn5fjE65Z78VmWxKtKK95zN
 Bh99ZtjkQ37dRE1yAjL3pU222+NX6EU5ZmTly7/aoqpmRyV5REMJGMpCCplI8fiWeTv3
 P04Ebkl7xuSu4KbvFHNxC4HNK0gqMMrujKljCajSsvKtBDZBQnlM/Y2vQar+JxOswNJB
 w7mHFe8O31wf/payUk3K1ubnNJ02yF5dIlQsX9bMFj6Ipd5HNFoHJHkSOtu5CgeiEclp
 sf4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415312; x=1798020112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fMwwX0wjaGbPfILTlAay1EU0VhwLuv+VN3wxeP/afWY=;
 b=BjZLax4z7mrCrgwpKvtvPOTjCWWVj1A6Bub4uEoja5TB0nDqjOpdbE8KexX4Ssh5MK
 krmVajnPSQkT6QQB2YkUPNkNfQXS4dx++VQ26ZUzIp5OzNs3YSgP3/is634hbHkHMLDF
 mjJg0Jetq2NTfFp/8CGuK01/q83nhRCzwQziU37SzLD0rPR8rlhiWZxnezyZGjynFRke
 O+o2xLugNGLyKaJ4nyLnra4a3dUuZORoZE+RFhrS33adgNRhOw92pmDbobNR+76ukIR3
 ZrwVopmgSOihOcw6xCnMSYvvQORvfcHf+LXz4yOJwJW0Ygk67YIZHoDYFuyauAxYPnIi
 xOPQ==
X-Gm-Message-State: AB4q+uGutHbOY0V0Gf8sdMobOj01mXbg1ntQBwUCiCoaCUhVPN1hKixZ
 +MM+MGpJOwK8J6lDpdsWRh5Csv/m7l2P5zp6oeDI/vM4ZFfqbehX7N1B2xvds2yiaBefWfoc/N5
 42CSy
X-Gm-Gg: AZFdTZebSWCRAquGPHJpERU3/wrnqCE45DGisvNcuNHi2Os2zoZKcXJD/qr2Yv6y4L1
 yIMo0raKwaWnVd2K1etEypkKqrnNldzg+1vdOVaAaPulVXWgp0SdS+3lD6UX5ylaXFwUqS3KlpD
 9Q57BkK7fZ8mzpKSbcJ/8ZI/qDY6qYYjRtJaM9g1yLPQjuqjnxIvCq5kTS/0uto8Jnqpg6OhKeL
 ijNQqHPLBIhWXYOScYpO1qapw9AbkIz7p48TeYSS4M8MkN+YjcNtLueuLIjHPJmMZVZw1AWPC4W
 ZDhewbatb0HANVGSSRy+8wzfVClVtB+elwXY44uHJvhaj7/BJbr+TjCMmEYxFkue+yVYpHmzu2E
 QnVmo7oFvR+c//Mbl1VDGynhgCRUAmVm3n/JdwsTAUiBDnwuwTifIg6lMTeTLSrRpdY4IysQ/WA
 cIs/YKU9JSZwoom3tRDjSIWNxNjjGywBd7t+6WnkwOrykERwx4AAxUb5+ERXOTykvxHt8lP0q6o
 FhofBSB3rjw8ozJhK0QAeeybDynBkFopM+T1EX9QetFu9XrpuoKHVV2F1B/ywUAL5a8CvGlvyyI
 ynSfgWak8M1ykUbOVrwAfybtBfLHrfppnYbUocgv4WATSECoFLFz5GVVlXU/Wj2ox3RL0GXzqKO
 /l27LlaVihuRO46WmYLFnPWRZTNinL3Y=
X-Received: by 2002:a17:906:2814:b0:c55:71e9:cd85 with SMTP id
 a640c23a62f3a-c566e432953mr214774366b.1.1797415311511; 
 Wed, 16 Dec 2026 02:01:51 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1b43sm63479466b.41.2026.12.16.02.01.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:51 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 27/33] usb: musb-new: set endpoint capabilities
Date: Wed, 16 Dec 2026 10:59:53 +0100
Message-ID: <20261216095959.2079218-28-anders.roxell@linaro.org>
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

musb-new sets maxpacket directly and leaves caps empty, so
usb_gadget_ep_match_desc() rejects every endpoint once epautoconf.c comes
from the kernel.

The shared fifo endpoints need both directions, the others only the one
they are wired for. The kernel driver already gets this right.

Take the caps and the usb_ep_set_maxpacket_limit() calls from the kernel
driver.

Compile tested only.

Suggested-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
Link: https://lore.kernel.org/u-boot/87v7az6l03.fsf@kernel.org/
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/musb-new/musb_gadget.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/musb-new/musb_gadget.c b/drivers/usb/musb-new/musb_gadget.c
index 7daff5850f19..cb55f9ab458e 100644
--- a/drivers/usb/musb-new/musb_gadget.c
+++ b/drivers/usb/musb-new/musb_gadget.c
@@ -1841,17 +1841,32 @@ init_peripheral_ep(struct musb *musb, struct musb_ep *ep, u8 epnum, int is_in)
 	ep->end_point.name = ep->name;
 	INIT_LIST_HEAD(&ep->end_point.ep_list);
 	if (!epnum) {
-		ep->end_point.maxpacket = 64;
+		usb_ep_set_maxpacket_limit(&ep->end_point, 64);
+		ep->end_point.caps.type_control = 1;
 		ep->end_point.ops = &musb_g_ep0_ops;
 		musb->g.ep0 = &ep->end_point;
 	} else {
 		if (is_in)
-			ep->end_point.maxpacket = hw_ep->max_packet_sz_tx;
+			usb_ep_set_maxpacket_limit(&ep->end_point,
+						   hw_ep->max_packet_sz_tx);
 		else
-			ep->end_point.maxpacket = hw_ep->max_packet_sz_rx;
+			usb_ep_set_maxpacket_limit(&ep->end_point,
+						   hw_ep->max_packet_sz_rx);
+		ep->end_point.caps.type_iso = 1;
+		ep->end_point.caps.type_bulk = 1;
+		ep->end_point.caps.type_int = 1;
 		ep->end_point.ops = &musb_ep_ops;
 		list_add_tail(&ep->end_point.ep_list, &musb->g.ep_list);
 	}
+
+	if (!epnum || hw_ep->is_shared_fifo) {
+		ep->end_point.caps.dir_in = 1;
+		ep->end_point.caps.dir_out = 1;
+	} else if (is_in) {
+		ep->end_point.caps.dir_in = 1;
+	} else {
+		ep->end_point.caps.dir_out = 1;
+	}
 }
 
 /*
-- 
2.53.0

