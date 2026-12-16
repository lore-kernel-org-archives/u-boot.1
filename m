Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDFD6606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yX5TRiMA;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iFSBJF4p
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C944441110;
	Wed, 16 Dec 2026 11:33:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pmn9pz9CTjgz; Wed, 16 Dec 2026 11:33:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 166204110F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420832;
	b=DdYryKrxTtkXIQhTzD4jMrW0ZMX4xJf55kHFgv+qJuVAUUHsvV+tUmlcIA02x5DxBoON
	 WHLZOtWK5Q+dChzKDM5+SNfV5VmktKbcEuWE+2jCeMdiSLvKkvg54GZJLBCOXXpTpTh3Q
	 VS75ZeIFgaRodLSQyRNmAY1kMXquR1qWfSAwRpaa0dCG6lkTpOLvHtL5RgGv7EsCAR3+k
	 idnUnI73Lz7s0rSgTASiudQUjLHcQKgd5ejKsfqkrMQ94H3LcWAcgmdQu5uokMdp9TPhg
	 ZKoiaiITwVFpPJ2bMXA9E85g4hRX5+++O2vkNfG5aV9Co6rGFhL/J3jWaK8KouMb7SQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420832;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=RlNxowmgiSvLvxl24Zr0mB8r9TECJtXOmcNnJ+IIzuA=;
	b=JQ53ix3y0/4Hx6K8VcHDwgKXcvaBhh6ezY5djFp+b8rcK2DlHySCmN6iMf8Bdqj6WSx0
	 ZsS+XPn8/6NBmSiuhspTkT04ojuGxven6FMf1cyKogfcMKzZ4YWCd9IR1hOXjNihrNF58
	 Isvb0NKG/NVXdErv58CdGXRWVaexSSJEJ/isx4789RdSQ81RjHyY60+t6U/M+IlvFi3/B
	 IMb6ey1zi4vmHKQ0fZS6vTh5+top3lOYHaJ75TlOhigUJpXDQ8Cc+5EU8Atr5VGuWfAk/
	 VRq/2WtW6eVLKXsZR5wZRgyoDfDu6wrapxHroVCg2cUD342KeyGA5IPZAfnCCrVMgAA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420832;
	bh=RlNxowmgiSvLvxl24Zr0mB8r9TECJtXOmcNnJ+IIzuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yX5TRiMAWadjDAw/BCGQpvk2oCmf5OXcLEM3FQ/g4gK0OmB7749i8q9jkxsCvOH7U
	 fjFJfSJ7/9hD7DHbj6N5nY4Dino7E0x0lfmPRrJik/EAyfa5KFB3GPZ7czoDCr+2sG
	 z6Hk1u5s+jjtTo5GVZirc9R+12PzvaiHNg/BhLhQFLdlotRn3OOaiOuZyff1dK+Qw3
	 JTxDeG12cowtZfvYawshOlm1CULMt4BcFK+RNpo5gKDi3u9iZYTJg0XHgmIWP388zq
	 xJ/ZaQdCJA3Uxe4zJaFHnmRkYGMIvpsQ+Mxck/Eedb/CTqIDmcbJXQ3H80yChC7F7c
	 SFFrtLxvx/i0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 166204110F;
	Wed, 16 Dec 2026 11:33:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A4FFD1BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8ADD4406E8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1S9lnn5G713j for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:01:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org AE5DF406B8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::636"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::636; helo=mail-ej1-x636.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=iFSBJF4p
Received: from mail-ej1-x636.google.com (mail-ej1-x636.google.com
 [IPv6:2a00:1450:4864:20::636])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AE5DF406B8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:01:06 +0000 (UTC)
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-c5254be2db9so19205766b.3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415264; x=1798020064;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RlNxowmgiSvLvxl24Zr0mB8r9TECJtXOmcNnJ+IIzuA=;
 b=iFSBJF4pPYqseeHQZrZYEjCl9193+V/VkH2JQWUGSwk7ick9mp2vftLreMJZ9n/mVf
 xr1pKpym0lRfFD02Tw7kOzP4roJXDPLoTv10NTs/EFAMtXdusgZN9fWDwyfBNVGLVJ2u
 Nheaz/32J1xPzLXAM8udOrpDckZQ90f1UB06OR65BNlVT7rGvDosyXNd+65ORFpkJoSU
 mkANNhnCIobKonQyqQ1oq31U2e28F+Nu0j85OocGA+GCKKmXS/T+RWW9NCtVatJPT4iJ
 eQ4CrhqwQvdjWHqgREJFPt2QjdrYUiOBbcin4yPbW1zHLV841hjpuet0tYvrPykvdIKX
 ViUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415264; x=1798020064;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RlNxowmgiSvLvxl24Zr0mB8r9TECJtXOmcNnJ+IIzuA=;
 b=joaj50kHUSrMBLmkfyO2dAiYxpg9JLbVZrteiZWCybuqUIL0KkVsbxaNS5JG3HANyR
 uc31Tsa9FQIrAcwwhZdG5kBNkIoru+7SBRwMf0j/rFq7SM4k3IBuvPdoIynnwcD8l/Sp
 JWNWq9WR5MPr/rD7f67fu82yHES8BQC/XHgp719FCBs3eLxuGH7MYe1m9ki3yQyZS2qu
 IEtayr6wph/kP04s9ahk7+Ni9PCAEw/TsKhe17HK6hfFMr6Z4bMIbpTKZjS1+JaAKfjG
 4Z3XdAXNtDsSSTp5l3tS8IBTmz48pK0k1q3I7NWTlfOcGqm1o3krzoIATvRQvIy7jIFj
 /W+A==
X-Gm-Message-State: AB4q+uHAKQ1L1yVLOk5FN4rHb1K7+t7Yfqv+WcwMHkhptKU+ssCfXQBK
 VHa8EQRd77SPbWY9xKQ2d3uMmC8MfQyWv7XrCB77kaZGxovrLFMhR6xZ/PEfTO+V/ZZQ2bjo/hp
 zZQ/9
X-Gm-Gg: AZFdTZdHNMqesJQA+4zce/8iY4Uz29sYuVzWyBvM24We2RcM2zI74PhRmEw8f/HXEAI
 r6biwcyCNs9/VZoYO27JLhzAIViK/Bxsks/MRnq/IXx0o0JQA1Q3CeFicWBF4Oo9m717l62TAnR
 y3ejiQ+dGsYpmdx8JDPvzrj2BP7Xj6T8mWl4W7BHM3WpkJgQ92SSDU7XCgYtF8x+pJSmQeOfg5y
 dcM1OJ+fMYG6qfneXrvxdRcXEF97cRpIsSQEpOGK+TGZvsVqb1APXb79Ue7SwqBtO3Qag6nzl0h
 bwj/rrkgHUmWfNfqGOqEocxmdTRuEjS0sYMY1nT7R4fgajWKHIii5SIjczmrl5PO2iBWH2Yit69
 aue+SBDd81cSWhYXJEchpDjIb9T1kaNaqyPNcOip/vSCjckwpMVjIKo9IqB8ODcTGS4NPtXbwNj
 hbp2sf4LXJ9pBEKDdj4jKGZc2KqGzhay8eHwu/OSig0wBIua+jBt+NglSHNtgJBJhIdbCNykbZ/
 hWbWzoH9N94PHFYiCLxuOkJsArzuX2r/EsZN+ryycJdfLGp4MEIgNo5WZ2i270IleCiDtSVWIHd
 I1po3zpOQvkuqyt1dTJXIahL4DeCZYgV8IUXgIIco8nmc4Nn2JxY3EnqlEoS7j7CHKXPaYowLa8
 /N7ctvI/oBne1Q9h/KyET68Xe3zMHJow=
X-Received: by 2002:a17:907:ca6:b0:c56:2fc8:4fd0 with SMTP id
 a640c23a62f3a-c566e7893b7mr185529066b.4.1797415263045; 
 Wed, 16 Dec 2026 02:01:03 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f17920sm62937166b.84.2026.12.16.02.01.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:01:02 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 16/33] usb: dwc3: core: flush the event buffer after
 allocation
Date: Wed, 16 Dec 2026 10:59:42 +0100
Message-ID: <20261216095959.2079218-17-anders.roxell@linaro.org>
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

The event buffer is cached heap memory in U-Boot. Without a flush,
dirty lines can be written back over events, and the driver reads
garbage:

  dwc3-generic-peripheral usb@488d0000: UNKNOWN IRQ type 1935630945

The resync dropped the flush. Bring it back.

Tested on BeagleBoard-X15 with ums.

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 drivers/usb/dwc3/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 40bff1400ceb..18013720fc7f 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -306,6 +306,8 @@ static struct dwc3_event_buffer *dwc3_alloc_one_event_buffer(struct dwc3 *dwc,
 	if (!evt->buf)
 		return ERR_PTR(-ENOMEM);
 
+	dwc3_flush_cache((uintptr_t)evt->buf, evt->length);
+
 	return evt;
 }
 
-- 
2.53.0

