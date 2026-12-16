Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C7FE606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WpH86tco;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CPPydMAh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E746B41067;
	Wed, 16 Dec 2026 11:33:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s0RRHcHboVSg; Wed, 16 Dec 2026 11:33:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C5AD941006
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420828;
	b=WS86jfQ4LVf/2cpDhO5rRejBDiLwMDwqLiU3QlZG2UEZxOeXQL7pZpf+sKhxcbWVU4zg
	 0+6++nwvJei1/LDp1Mydl6ZMTYsWYjAdA0ac6LD2j/O3+KjbGpxzFGzTjBMZoLVYDyCav
	 L5K1SUJ2168vl24Ey+IZZbwXAGGSSWG8bxSpgq0j3oh04Dd6ywwTxX5kx2ilwVvHTeGNU
	 gKb5UcCQ+vfQtLLM+v8BV0FBHvELAtWWXqLQIoUyjohopCCc1iWWdsz85+a2+/E21i9I3
	 gDmeK7izRJhfky9eIFSGhWY+bhguHfv+W9ps0GhZqY5jl/IbHg6CTNQj2J8VYKzbb0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420828;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=RJDvLMPmRPtM6VTbYaQF/EhMY5CwgUVLT/3BrFKX/8g=;
	b=NiabkjLNncJJcPbPMGi23mo0iVw9gkkDg5VRCGzZOQTTUQAY1gieLqVD1wDfhLpcrKSr
	 G9z+/u1jHsFGw7Zs3jKL1Ird2FPT0pSlDLNzt2+HRAiQImqMEH5BSZhD7HZQF2/9zcVVv
	 YgPeObYFtZelR3Fz8ho8Ty3qAGSi+oXTR7h/a11HeaZy/Lz7xSjn5x2tOYRvuYS20zR55
	 xC9EAmM4Fen9/46RiAjzLA1nVc9zWX10jt+wtey0kPbVeI+oS7HnfoCWZPY8qaU8tO7gG
	 uvNgvWyCZstpXJkOHbXPl1oknU3VN0yN4C9NfCjd/9ZLu1ORjz8hXJnzBgBCqtzm5+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420827;
	bh=RJDvLMPmRPtM6VTbYaQF/EhMY5CwgUVLT/3BrFKX/8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WpH86tcobNOQlSA9/S8cSDRNvwt94FC/M1BJveXfYKtQ6nYa0WojY6bUx3SUttxFc
	 Ub/zg66XBj286UKwKELp11/HptBVhSlx/GVYiHj/+wq3tRtZxOUhOsm777QsIyerMR
	 quIVHh/WO+hjMcGNB0m5Y9Nq3/bMyDT/UxLpzmnmTKDKEfJ1jwMWgU7rRLOR3scQt3
	 WV6vIbgRl/31QBBGC3ScayVk+2er+rdad+XnXLgPuhSWduV8/RUfwkd4c1ex5uyxhU
	 pe8nmTMoi2MS3GCnIOUuBcHrMFWJVC8z5OjUF5h5zvgnMi6R8uTiZ0Rjo0ENyk3Ymp
	 pOiBav1+HFWXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C5AD941006;
	Wed, 16 Dec 2026 11:33:47 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 107151BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 02C2460E3E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PbUDpVJVjvVH for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 190FE60AFB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=CPPydMAh
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 190FE60AFB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:02 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c557cdd2c54so25112166b.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415261; x=1798020061;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RJDvLMPmRPtM6VTbYaQF/EhMY5CwgUVLT/3BrFKX/8g=;
 b=CPPydMAh5cMSVlL+MVNI0q5ihE/+ip7wgBVF+qpmh+ksyzAWwlVhKaVAsIlMtUhAEq
 0jMEus+3dvxYFAlDrEiCC2YAPRIgR7tvSIxL//yLMGdy/nLJ+Og3VATp6eIMO7vwu0rK
 3IPIg9UT9TdtN6P1hlXqtCVMrhelfmiytM3+YhWNC8UNmP7h7CepE9ct45WggXupwGF7
 OUzku99259NKIHTwXdWvU/BzPkT7WdFh7IKumiruoBOhCQcLz2jGKACHzN6tcNeTahuI
 1rbkuIQVCc/pd9R9N8bhjHngW3KPb6aiJIXFnGgLNfZNanBdZWWAiSUM80JUOiz5NXyx
 wA2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415261; x=1798020061;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RJDvLMPmRPtM6VTbYaQF/EhMY5CwgUVLT/3BrFKX/8g=;
 b=N+MeY9IHS06b97EG5Lhmw4fA/OI+ky/Ev7zSTau7OsVlnkhY757nHM9l7ceC3mpKDE
 J7sf8yzDiP3kj6VNiTLiOidqW42iXQ6oCRmRY2Nt5zlTp0NGlVnsjB2buBq6jUQi50EA
 mn6+vk0PzskShiYP4PuAW7Skv1Q7DHLqbbc5PJqR0KEAohSy9CERDyH2zzSO0URisfe/
 iXp/br64P7ZNTZTP23cuYhAI3L6weN61aB/93wcWvA/ZTQ39NpGk3D08o94YupLfjoxy
 pr8ktNJfT7vWl9onCP6t7PsjfkQ8WmMSGwidDpHlw+hZoLF7VkrRtKBwPthVqe8Lqu6H
 UBpA==
X-Gm-Message-State: AB4q+uEZq7Wd21BxhmHzq6IVX3HLo8ihDdmvVdiGxruJsAZ30mF72jU2
 7Ch+fUu2S75G3amOIdJIZic1ZlYQ2/1kb7O/vsNbTcE9IPyIEx8spBA1RJX2EBOX4/VyMYbXxCE
 UXlRc
X-Gm-Gg: AZFdTZd5GuCIyZTID1LT/A2lvdM+0kq1ouHN+IEDNHBhCpzQxGi2/1HxU31xU+p8P9b
 M0C9AyAGt2oVUwdKQ2ZYEs3CaCYEArBKTiDxgbRR2uKCo5gAofe/rVPp2qZAgwtJNknaoUiKbWU
 yDplTnmhrALLmNXP3dswFzrwTzlC7uY3xbviRM/3JMskUs0a+XmE1KsZWIiI5phPJShRX2neycL
 IIgEXiuHU0qFG7Sb/+W4qksvHAqUytDqO8fv/VOIKc60DvKX2A3NLKq5Mg2q2GRI0qJqP6BOSKd
 LwDz9MjMlOKJeYpLTIz5TuJiB2kt9pCJsCXaypqvNppPgUNF+hcADkwAabh59dNHmj+G7C0MuoE
 7rbUdhttrfyoTy8IPTBwNgXJlQ0TQuoyt5LqnKDGmNVgiY16QCzE53gFxJz/9HozfsGFQWgrYG5
 BB8ywkJyYcBWuXnrPNQfLQjQaVCp+77Z9w7f8hb/rnyiav4PQuuzoNAFjsm0HTvdbA/jVrWqShD
 d5mW4Hs1nYMxGdoXC5KVr+W0AChpazw35YSX9QMZhmqIK6F1bz4jW5s2/UL7lqReieH6AC+mrF+
 LuBTrxw63sP68q86mejxc1UA4fqBEosVIQke4AISbYr68gu/eN1Vz0edaD2aceuLIZe28jsb7U5
 k5s9+fXcnxZC6bgjwQ2WMR/03zu4i4xY=
X-Received: by 2002:a17:907:c96:b0:c55:8557:5a7d with SMTP id
 a640c23a62f3a-c566e41c76bmr193240466b.1.1797415260738; 
 Wed, 16 Dec 2026 02:01:00 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f17920sm62937166b.84.2026.12.16.02.00.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:00 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 14/33] usb: dwc3: ep0: flush and invalidate cache around
 ep0 transfers
Date: Wed, 16 Dec 2026 10:59:40 +0100
Message-ID: <20261216095959.2079218-15-anders.roxell@linaro.org>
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

The dwc3 driver was synced from Linux v6.16. In Linux the DMA api keeps
the trb and the buffers in sync with the controller. In U-Boot the ep0
trb and buffers come from dma_alloc_coherent, which is just cached
memory, not coherent. Nothing syncs them around the controller dma, so
we must flush and invalidate by hand.

U-boot did this before, the resync dropped it. Without cache maintenance
the controller reads a stale trb and a stale buffer, and reads back stale
status. The device answers GET_DESCRIPTOR with garbage, so the host fails
to enumerate with -71 (EPROTO).

Flush the trb and the buffer before the controller reads them. Invalidate
the setup packet, the status write back and the OUT data buffer after the
controller writes them.

Tested on BeagleBoard-X15 with DFU.

Reported-by: Anshul Dalal <anshuld@ti.com>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/dwc3/ep0.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/dwc3/ep0.c b/drivers/usb/dwc3/ep0.c
index e81404e11405..f82c0f7e6dec 100644
--- a/drivers/usb/dwc3/ep0.c
+++ b/drivers/usb/dwc3/ep0.c
@@ -55,6 +55,9 @@ static void dwc3_ep0_prepare_one_trb(struct dwc3_ep *dep,
 	else
 		trb->ctrl |= (DWC3_TRB_CTRL_IOC
 				| DWC3_TRB_CTRL_LST);
+
+	dwc3_flush_cache((uintptr_t)buf_dma, len);
+	dwc3_flush_cache((uintptr_t)trb, sizeof(*trb));
 }
 
 static int dwc3_ep0_start_trans(struct dwc3_ep *dep)
@@ -812,6 +815,8 @@ static void dwc3_ep0_inspect_setup(struct dwc3 *dwc,
 	int ret = -EINVAL;
 	u32 len;
 
+	dwc3_invalidate_cache((uintptr_t)ctrl, sizeof(*ctrl));
+
 	if (!dwc->gadget_driver || !dwc->softconnect || !dwc->connected)
 		goto out;
 
@@ -857,6 +862,8 @@ static void dwc3_ep0_complete_data(struct dwc3 *dwc,
 	dwc->ep0_next_event = DWC3_EP0_NRDY_STATUS;
 	trb = dwc->ep0_trb;
 
+	dwc3_invalidate_cache((uintptr_t)trb, sizeof(*trb) * 2);
+
 	r = next_request(&ep0->pending_list);
 	if (!r)
 		return;
@@ -874,6 +881,9 @@ static void dwc3_ep0_complete_data(struct dwc3 *dwc,
 
 	length = trb->size & DWC3_TRB_SIZE_MASK;
 	transferred = ur->length - length;
+
+	if (ur->buf && !r->direction)
+		dwc3_invalidate_cache((uintptr_t)ur->dma, ur->length);
 	ur->actual += transferred;
 
 	if ((IS_ALIGNED(ur->length, ep0->endpoint.maxpacket) &&
-- 
2.53.0

