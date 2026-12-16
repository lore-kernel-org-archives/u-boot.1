Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0337A606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dBZ+Ccu8;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Af5k+cPN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C9F1560F97;
	Wed, 16 Dec 2026 11:34:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XvnN3Yx37Kdh; Wed, 16 Dec 2026 11:34:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B937560F46
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420830;
	b=KByZqMEYQzWuviQ2V3Iu7NJ1UciO/D/SHPGz+MX311k4yLDeGiY6h0iGTsyITRwMsfPP
	 k9MYOnxgddDdfRq91hFF0Qy2FdaRKrWUmmBTwsHrpfIRY1yelRwdXSnlWewQv0Xrlr8pC
	 ipKWWy93vjchXTUonnWx3jg3stXUilZrkZM7bYayMmnpcCSfIqWxa9bzI4El0bGbXOQyA
	 JdpaUhDz/l/Q72NQfyhCexf8s/emI5ZH+T16Fq8b3Yo/LC1L7QWCXpi56qJg6Ht13/sTN
	 Vq7+j0XN4+5Ws8OWwdU5OOt5cxd/g1rnYTCDysH/iw122bfUKOzLIuvbJ+4bNkuxwJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420830;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mV/HAN0pj7nbCIkSCc84l1FyEJ+iIVSntjtw5egmeXE=;
	b=mUbsmi/rjDDIknZHbUVSPpX8fd97gP1/DEl5g0UVE9qgbRHue8NIQUB/UnMubakvn+4F
	 qe5G4pfLLBX51WqjP5Y7Y+j0lGXaSQ0RHXGwtd8vR2M2Nb3IqodZ2r3WcYd9CVnIqiBOm
	 1YMfHG5tcfFeX/UDyC5EA1CvviuIpsmv0v5PgM9DHcPwPWdTpbYQaCFeGkhFpy7FPL7r+
	 KNI/XRhYHKFcy4iy3sIXrMycLOJoVyYYzL8JFrTaB8XiIJK4gCPq7WS9SRvdRL7fLurNv
	 X9Vc3HZZOrpMXdmqa/PsNt8XFLE5qp8//q0v5SThlKLxKydoUHlZQX0lop/oahUn2bw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Af5k+cPN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420830;
	bh=mV/HAN0pj7nbCIkSCc84l1FyEJ+iIVSntjtw5egmeXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dBZ+Ccu8eH04fiUurx/gh0hWNkzk/9G6sNYI6YbE1LZ5gyrj66yrIESNDkk/fNHYX
	 eD6Gg3nsAsWeCXdRQ3cUAGSJtjbP2KWOFyTkZRmK/aMsG3pvhP0a5pC0DR2jbyow6J
	 FDh6SljwxTqZ5M5AhsZxDs46BwZlPApn9boXrLOGxzRlGJrpNhrXHLvNkpCHzQWERZ
	 6rWJShixzeOY73lGcOrrz8IEB4YmXuCRdj8TsbhZdd8BJTahF25PU/FRcQMTwKh1gO
	 xX8b0UMpnRcSZT51W4E5M3QVeALk2w1sfub5cMvicTpZKp4K0Fc+WoOijaOMLfm53r
	 Zx5AWcDn9ooog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B937560F46;
	Wed, 16 Dec 2026 11:33:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 79B491BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5EA2460E3E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OUfUtQoksqmz for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6FE3760AFB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::630; helo=mail-ej1-x630.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=Af5k+cPN
Received: from mail-ej1-x630.google.com (mail-ej1-x630.google.com
 [IPv6:2a00:1450:4864:20::630])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6FE3760AFB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:05 +0000 (UTC)
Received: by mail-ej1-x630.google.com with SMTP id
 a640c23a62f3a-c524ceb14ddso20532766b.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415263; x=1798020063;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mV/HAN0pj7nbCIkSCc84l1FyEJ+iIVSntjtw5egmeXE=;
 b=Af5k+cPN9Q7+QDI7L33lCqdkzvsA9m57pTZqkxBXlh8/gxInMKOF6QSVWb+11oyxuS
 N6W4idYPYDV/SwkXSLogdOKvWM7IShWqFicCIpJu/GQb/wvVu7MUfg7/c+PDQtVXqiv6
 NW/T8/2CxVYKdXRv3DZaUF5sGfcBqYlxhF8hgnnsRSf5Ixgsa7beVizA2lBLkkUQLP8L
 wyWtWVchr2A6XCagxkkCGR/TG/Eua9n6nP80aP055/uYY94VNZhUhd0ojzyQdfeh76NV
 CbBfHffswxp2GKSSyD4QPtVNGZZn68n+AWzJh+D+A6PPvi3BNS+RvYwLsUdOJoKfpbDK
 crRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415263; x=1798020063;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mV/HAN0pj7nbCIkSCc84l1FyEJ+iIVSntjtw5egmeXE=;
 b=1D2Lgi38+G8ygHtdMyisE6rGJfFiEWJJtkI+b0aGFkSIOsafT9GGEMTgOYw/EcFg/p
 VSudoZHJ7c+eRxcujn9tRh6CFqqtaZT6gLGAFo6dJzL7OlpaxnWGHHy8ydC6sOLNkfnq
 NB2IEbvUXx4n/nPXTMYinXNLBgC3U5um4welJzclGE94WeV7SAGlr39wbV9cv3QpaZjH
 /fn3dHaSgPdTCU874CtyKLDL7UyATTQgyZ9wpe83PlH22HJuqZBVBHHoq2s837zDlMZQ
 pZNfMfY50Ums+tD4/IkeFEf5yNyUSWZqHOJJcdmhFEnDsEZhoCPsruwma9PX52FNgPmD
 GIzQ==
X-Gm-Message-State: AB4q+uHa0/lIYcOLueVyCtUVAvPDVAc/wv9iCu1XuY1iNBmoY5VzYJps
 2mbEwa8JP0Zw5MwscC54mCnK7q1RB2/qj9QcudCDWHqtgF+Q2lEMY3kC9lGiP08fWpeatZWZRrV
 J0nF3
X-Gm-Gg: AZFdTZf84jZiyg9bjA0w1a9RLuF2mcaSm+OI0f9YuGYHh0p/Ey+Q7AUF6gCsUFbmQDF
 7uqEPJ5NWaRJoXo3n7oIiE6G9YveDBvw98bccjhjdP5UpdrsLe/CvWfC0XiFjordBRmTavAOzNX
 59MGCZW+gQhwPT60d5qbZjNQU0G92CiawEReT7CZe0ciPyHyH2hgiALFa51aLZFErFAy28KIZsZ
 BtzxNKyRtmTvSezNPa0PYOt5g0RAxhwF9qLmE8EsPmP8DOJh2jrPA+KcRvt5Hqp+7gVWQt3aU4K
 +qKtpWt3yWRc1OdOAH6zbyURF1u1kx5U/YDRQ6I8WP9QktGHfe7YrNfJr5Ge8uJWv0HLDViDN6J
 3vOaE+DihROOSFPjzwf7K5vWeE6uULfGRwXIpVhRPSQtaRs8aNbCjCM/sE5WKWtPufzymifhx6t
 SZUoyP8XnxF2FNNfX5bJN2ZFC2Ac9nCGFpMvFB+fjQHoBJ8Hhw1ikts8cnGnAFyqhupa7uM8Od3
 USwBM4URLRUQGEkg/EC10cqDIzsGGsaAfgIT0vQbtU1tZxGgZ9BkXfLkeOM6/3QhrST0KHBD62s
 tMT9L0R33c9GNg5Be8+sbBQVvVlbU8r/+Ruf+ayg44gMjnXwZevInAUVUByIjemJEFFd7kbDKTP
 GP0okjnddFSyL+rRyKvK8K8OdacU2lTU=
X-Received: by 2002:a17:906:ae53:b0:c55:791f:fe45 with SMTP id
 a640c23a62f3a-c566e61f44cmr166843366b.2.1797415261915; 
 Wed, 16 Dec 2026 02:01:01 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f17920sm62937166b.84.2026.12.16.02.01.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:01 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 15/33] usb: dwc3: gadget: flush and invalidate cache
 around transfers
Date: Wed, 16 Dec 2026 10:59:41 +0100
Message-ID: <20261216095959.2079218-16-anders.roxell@linaro.org>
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

Same problem as ep0, but for the normal endpoints. In U-Boot the trb
pool and the request buffers are plain cached memory, so the controller
and the CPU do not see the same data. The resync dropped the cache
maintenance U-Boot had here.

Without it the controller reads a stale trb and no data moves. DFU still
works because it goes over ep0, but ums does not. The device enumerates
and usb-storage binds, but no disk shows up and the host gives up after
20 seconds.

Flush the whole trb ring when the endpoint is enabled, since
StartTransfer makes the controller read the first trb right away. Flush
the data buffer and the trb once the trb is set up, and invalidate the
trb before reading it back. dma_unmap_single() already invalidates the
request buffer on completion.

Reported-by: Anshul Dalal <anshuld@ti.com>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/dwc3/gadget.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 13f34c41f95d..9bba1c16a088 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -947,6 +947,9 @@ static int __dwc3_gadget_ep_enable(struct dwc3_ep *dep, unsigned int action)
 		trb_link->bph = upper_32_bits(dwc3_trb_dma_offset(dep, trb_st_hw));
 		trb_link->ctrl |= DWC3_TRBCTL_LINK_TRB;
 		trb_link->ctrl |= DWC3_TRB_CTRL_HWO;
+
+		dwc3_flush_cache((uintptr_t)dep->trb_pool,
+				 sizeof(struct dwc3_trb) * DWC3_TRB_NUM);
 	}
 
 	/*
@@ -1385,6 +1388,9 @@ static void dwc3_prepare_one_trb(struct dwc3_ep *dep,
 	wmb();
 	trb->ctrl |= DWC3_TRB_CTRL_HWO;
 
+	dwc3_flush_cache((uintptr_t)dma, trb_length);
+	dwc3_flush_cache((uintptr_t)trb, sizeof(*trb));
+
 	dwc3_ep_inc_enq(dep);
 }
 
@@ -3155,6 +3161,8 @@ static int dwc3_gadget_ep_reclaim_completed_trb(struct dwc3_ep *dep,
 {
 	unsigned int		count;
 
+	dwc3_invalidate_cache((uintptr_t)trb, sizeof(*trb));
+
 	dwc3_ep_inc_deq(dep);
 
 	req->num_trbs--;
-- 
2.53.0

