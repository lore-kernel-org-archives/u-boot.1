Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ECA606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hDok173+;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T0zMRg40
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E15E460FCA;
	Wed, 16 Dec 2026 11:34:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DvybxeRyWwuK; Wed, 16 Dec 2026 11:34:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 411A960F1E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420847;
	b=WS4mHfI3/pn5izVN8LYExGM/BNNznJCfVemolJavyLu5WT/QN+4LB7hpjD1vLvuqhQw+
	 3eYOMhzZT9St+YQPC+iJNDIiVTERWYpSYWOxnaVi9+bJhEVWEK3b6G6JQtcwh50swSJ7E
	 8ehfD9tYTB50PzbvSXvvdRJCF5u7Vg0d/acxukMrUR1Waky35Pb8mkFQZYIHHp4ezI1L9
	 olwu+oWFxBMI/rzhReT11K3MoKnq1VipZ9OhidrxhNpd8hdniOrd4DoNqngEpo+B/sTXL
	 y1BjRV5vSCRwZxDjAins3Nh4XMUKsdfi4ZMJ7oTpyWRt0A9u7HJZ8SyGtKjbNe3h0kQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420847;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=vnjBlR9C9eEOQ4tziP+6cJA1SnEzMY3CZLS7DEpWDJ0=;
	b=fgnVsE3Tk3e5A48cgiqmhpe1IhN5/sQq/IxZDZFim0yBYpFF46Fva/S5YHjpnuTkN8sd
	 4niq5VIp7f/VYFkSjswqyUZ4xlSbJBWW2YAolTqKNPCdQ3HEUHPdkFxRcIqKL3GEsFtzu
	 jWDOQE1T/Lz28U27FO0xvMjwCxiDhjojlseTnumCn6oA5yrcXy38xeZORMXuJPzFTxguF
	 cRtsl5pc0sXSmX6yawlgsopiXmH2kV7uCl4OVVdV5AmTnTnOuzbU+Z1biwQM+SHr1t8Sq
	 jMiRpcAQu7ksEAZxL3Fuiu5UW0NB006rD6JfR+yBRB+5M6SQW3WD8MUNUpaey1kLTlA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420847;
	bh=vnjBlR9C9eEOQ4tziP+6cJA1SnEzMY3CZLS7DEpWDJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hDok173+tCtLXGwQ1F0LJcNYBRfqd4zzKqUV4PQMsWzipG4SS/FviDvOS8rDMk4NH
	 CW9ZdShpxtdqLH6V/yskPzpi3BtheRAPkBILOSSFWbHDq+wJevdNG++9mmiiAzct9H
	 YDaf9OttIGROrmDQ4bwFIy+WAmZoafEGsGAP3/zTEcs+OTPHJZG6+vtaa5j9DZQXpj
	 k049m7PIBlbI3wSKJ64sGzsEueZ1VCv88dXG4d0jCyyEKnbsHIlhGAMzY23bGn39f8
	 mXr0zbEE15Oc1bv+KdC3nh+UbCYkg16/jt8rI7jwW0GXnln9ffu3w7bL5teV26kAYs
	 TxVyk7tOjOvSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 411A960F1E;
	Wed, 16 Dec 2026 11:34:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4CEA9372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4A1CB406B8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L6SGuoiJfAnX for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 300B2400F1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=T0zMRg40
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 300B2400F1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:49 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c524ceb14ddso20544766b.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415308; x=1798020108;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vnjBlR9C9eEOQ4tziP+6cJA1SnEzMY3CZLS7DEpWDJ0=;
 b=T0zMRg406t8Re6+HZ/12UuLELqjdH6PUZwQrlHMr9ybucf3MZehxWNv63TY2s3ccCW
 nt0vnDVPqutN7iCUNqoidj5/rxNd5N/D92e0znSqjjvZzUUNIn2ziKZ390p7rna+uqLJ
 2z/un+qeFcS0L3+UyTbVABjdTDWAqsQWuClPlYKF62gktPgZCBoIOrm3kh7GTn9r4lgJ
 YG+7vKciaojHCYECnnL9p8zRO8idn7OEf6u4YVmlVVXwIWy4pEG+BUmFPrywPg3lRVSJ
 NJ2ROSwris72QLRp7O59XFYPREKR6i7jGCjHTETDzgCHXjMf5zrFtdnMDUJOjNM94bci
 Lr8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415308; x=1798020108;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vnjBlR9C9eEOQ4tziP+6cJA1SnEzMY3CZLS7DEpWDJ0=;
 b=hT9VwJx6vtwRn3WWi2P2OdwfGjak6YxFB4bjJkniEqeumjViGbdQYYcqzU5OdT4JEj
 iGN5uiNniPUNRvBQLaNNSqXquszlBCAbja/2r4/I+jkVI+LJfUS0p6Q0l75CDgh9Cypg
 L4Pmom4XC1SU1uXlC3nrb1nWWC2pE/KflCaDnfH+G0CK4jGy2fMlsa2EeaEBMZrdjC2v
 RvW91fGVLik4PeGy+2PHx7d2cTioPUMaVjSwPYoL1VkAuNNaBimUta3ktTseQ309X1Cf
 7wiV7fD3A0QZxk1JzEZtTpSHoFYIyx9puGgFHHYHjDvWLLMfDXsVqFihPo43EZp9pdbd
 dYJA==
X-Gm-Message-State: AB4q+uGWBKmQLTDF3flpVG5pTySRjmCT4lmMntCsJaDgFizj410ChS4P
 XRF+UvGOUxOqQj6enXY7qPJh1B+zK35O/Fp61be1OdaC0qMZUqmBRFLo46yMO5iyT4LNwq3qXew
 j5Pl4
X-Gm-Gg: AZFdTZeljycaoBvDmuErnSFJ7fB2qWgYUAGZhze6lMX/XE1DAshtCimTdwFfvs9ifS5
 oRnjDp+oNYF8Uw5ewSgcFOew7kiB4oE56uIKOtW6zfJcR7wJXvf8AY8fEWp/jKCD0cqYpZSoRw0
 iogKU8YSeHUJX4wfbMGJola6XHPvzNF6jTiHYB7nRB4/S+7/8OnKSvDtg1zWL6g3v2JA2H/Rf+c
 Q3iCF0GUJCIfgOahPgdmAleiiG1mKuprto68WTPUXsX379nOqaOxwFpfJNMiEe6K4zcQNSBcBie
 cUOVe5lsRzJK1auVRn2lHKoXcs9McAq/s7Alwp8+fL3JZxB4K+5L++k68Tqe2FlujptOB6GdL93
 goDXFJOA840pZcarxDSe/dEdZ1gHwQ/35Xcly1lwR2/nIc8POhsbT7dQ6ZAF04QVYH4Wtj55n8Y
 O22qOhq7NHOpgWFC7nVPkdmngbVymAuKjmIfPKy3Zcw4Mslsd3Nig1DOxxkDdMGMdEchV/kbcP3
 YDLRVHplPmksol2Dbdz+rEjqUFlODRqpiCHxlUy+6+1xrIeFEiRIvYDFbQKJGqO737y/hp+xzbX
 LA+frMbIiqvvXLDb2D4qCjvB7tghFV6Dwbbv7GaxggZeoUsMfqEHOzOhEVCWsjI5hDEoPY+u04o
 LHgtKz1sbD4G5Cl6skri5Akx9ptoluYK4hiS/lrM94CcrNXNFbT/S
X-Received: by 2002:a17:907:994d:b0:c51:356c:2657 with SMTP id
 a640c23a62f3a-c566e73c0fbmr186311066b.3.1797415307412; 
 Wed, 16 Dec 2026 02:01:47 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670eb1b43sm63479466b.41.2026.12.16.02.01.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:46 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 24/33] usb: gadget: atmel_usba_udc: set endpoint
 capabilities
Date: Wed, 16 Dec 2026 10:59:50 +0100
Message-ID: <20261216095959.2079218-25-anders.roxell@linaro.org>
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

usb_gadget_ep_match_desc() reads the caps field and compares the wanted
packet size against maxpacket_limit. atmel_usba_udc sets neither, it only
sets maxpacket, so no endpoint matches after the dwc3 resync re-imports
epautoconf.c. Same problem dwc2 had in commit c5c4cc4c6b98 ("usb: gadget:
dwc2: Set endpoint capabilities via .caps field").

Set the capabilities like the kernel driver does, and use
usb_ep_set_maxpacket_limit() for the fifo size, like commit 6f9c431a2062
("usb: gadget: dwc2: Use usb_ep_set_maxpacket_limit() for fifo sizes").

Compile tested only.

Suggested-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
Link: https://lore.kernel.org/u-boot/87v7az6l03.fsf@kernel.org/
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/gadget/atmel_usba_udc.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/atmel_usba_udc.c b/drivers/usb/gadget/atmel_usba_udc.c
index 4df013bf215f..9771988606d4 100644
--- a/drivers/usb/gadget/atmel_usba_udc.c
+++ b/drivers/usb/gadget/atmel_usba_udc.c
@@ -1218,7 +1218,7 @@ static struct usba_ep *usba_udc_pdata(struct usba_platform_data *pdata,
 		ep->fifo = udc->fifo + USBA_FIFO_BASE(i);
 		ep->ep.ops = &usba_ep_ops;
 		ep->ep.name = pdata->ep[i].name;
-		ep->ep.maxpacket = pdata->ep[i].fifo_size;
+		usb_ep_set_maxpacket_limit(&ep->ep, pdata->ep[i].fifo_size);
 		ep->fifo_size = ep->ep.maxpacket;
 		ep->udc = udc;
 		INIT_LIST_HEAD(&ep->queue);
@@ -1226,6 +1226,16 @@ static struct usba_ep *usba_udc_pdata(struct usba_platform_data *pdata,
 		ep->index = pdata->ep[i].index;
 		ep->can_dma = pdata->ep[i].can_dma;
 		ep->can_isoc = pdata->ep[i].can_isoc;
+
+		if (i == 0) {
+			ep->ep.caps.type_control = 1;
+		} else {
+			ep->ep.caps.type_iso = ep->can_isoc;
+			ep->ep.caps.type_bulk = 1;
+			ep->ep.caps.type_int = 1;
+		}
+		ep->ep.caps.dir_in = 1;
+		ep->ep.caps.dir_out = 1;
 		if (i)
 			list_add_tail(&ep->ep.ep_list, &udc->gadget.ep_list);
 	};
-- 
2.53.0

