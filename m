Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950EC606A321
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vUMfnFaF;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jfXYtR2O
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6F84A410D4;
	Wed, 16 Dec 2026 11:33:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YUw6O3CoRqmT; Wed, 16 Dec 2026 11:33:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A6BD6410AE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420803;
	b=jC+NSgloVR5v7jnSlXv41463tyKwrYs/o4qcHO5Jk+CAZeWqDKnkCbfqhyRRsOVb40AA
	 f3hvqSrOFk6Jy8dRSsLVX+8tD0pNBsAMuSxa4BqXqqYuKOYZj2RGs0ej74MKoQ6xhAMKP
	 R7WeQQN8YrdsTJtNnbSLkJjjjSM6JOBATStAKy7rjvSKU3WLeKxo3j/baaz+JwX+8Z2ER
	 QHVaFEq8rDEo2wKygkBV3xeoymlJngicDehXPCgq19NiLcfp02v97OFcF31JCV8685AzF
	 8cLY6R5gN71cXjflQOY7/8x+WHpYDx4pQBuOFm0iJU/S88Ng4HPb838F/3kLDryIVXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420803;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=WP5pwwX8W0g0LY/Lq+YQ38anw+6i/EXfaaBvCMvlsx0=;
	b=OWpI0GC6Gpv0OdX2YM2AH60GNTL6seyVl0+5r5y51wBM2iHi+kQ2L/oJJSYE4ZSyvvUJ
	 VnH632wNLOfiei98z0QszL8K3k5grjFdgjCuURlUT9moHUo4kzu/xKqCSjvRGfankKbAM
	 ov0JoEkS3ig3sqvgXURqLe0EEA+ZDkY7cyh9hqYnVKN6IoxmuexVE6ne6R8kkNgPe+60p
	 FhQ6y+CQBkVKHyZkvYMjjLaNzlvBxrCNrTnJLX+BXs6dESjafMtLwV2q1KvqwzonuERuT
	 TIXux01c+u4kV/iOw+78NhgVRr4DQnsLP06Ls7vWwAgWZyyXeOl1Ysr5GpQPmfUBEUA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420803;
	bh=WP5pwwX8W0g0LY/Lq+YQ38anw+6i/EXfaaBvCMvlsx0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vUMfnFaFMtVx+5e+fyTEOj5ZsHD4aThPOQANh7brD68PKtUVFaMcaJzvF6rNCyvZT
	 vA7uW2sfAe20owu1fBiMqi9AASzaRi7QM2HhF5Ac8QBtOBfcSsBcfMhSXbbB0QslbN
	 vHXnt0HDimSiLADwtwfMKZ6AQnaR1buu18YW6xVDefWZItr/o7fkpaKdGjH00YMRO/
	 KV8Wadk+u+LrIytl+9cW0oyQD54FxPatmzWG35o74SiMLzvV15NiZ1OlvlQWsmd48m
	 yH1UDHvnlZHJN8CwQ8PJA6YO3t8MsCXC98domnYHZ0dX+ngVjPyXnI0FPMc7lpD8ae
	 JNl9FJll9JGKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A6BD6410AE;
	Wed, 16 Dec 2026 11:33:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 986E1111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7E7A740BD6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 42hE5VXNbqXk for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:00:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 971A7406E8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::530"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=jfXYtR2O
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com
 [IPv6:2a00:1450:4864:20::530])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 971A7406E8
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:10 +0000 (UTC)
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6ba863fc3e7so182885a12.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415208; x=1798020008;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WP5pwwX8W0g0LY/Lq+YQ38anw+6i/EXfaaBvCMvlsx0=;
 b=jfXYtR2O3FBDLuLRAuAWnoXaXRyMPAGnZWXGqDjo+PnTYdb5P9erK+tyTSdDx6Dg4Z
 IQ7pLjCe6qTq/e4L3vC+89WlwAJmDnPEkn8tUzenRl40W0z0PFrmfrdQ5o4fgE/cuf/n
 zhqSwIf/AEUxnk0xGN6js6k5LyBYnX85Rw3ze/YDMNW7GH2VFtEuIxpKFLlDICPv88pG
 re45M2b1bNHckiCzW0Osvx6nBKLk1fbJGA1Kwps+H4itY/wHOGlbIDl/jq2HM/Mv/7jN
 H5ZmXQJQrNYxPzi4T8Q+9s/fcgVKRyMLkRJhH/K/uJbrfjUs594rphI1NuB+k3p9TCmS
 UViQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415208; x=1798020008;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WP5pwwX8W0g0LY/Lq+YQ38anw+6i/EXfaaBvCMvlsx0=;
 b=GlqlvuBAUzKOMaG7g8m0nNB0H5HeDB/bpvKIFbl5aEmuse2O0TdxpL4E4YWhWr8LtW
 Vu8j/UMXGEJm7NTLWNWrHxqq23bz756J17tuHWhABdAzX6sapAEJbXNjkC8KlYuyJvrM
 uBvtkEJLJpot9NRsUEoKWXU6InofrIRPeADUUz5JkaocNnhrALysPkZSX2Pb0WOvSkRH
 MVQgI+It/FFxlTj43AgJEUn+Ngm7f3Tm/UDmMfny8dIXDEyHqI0bkVCyl2MTqQrMfUt+
 ReUNlCMeTORqZ87hprNBYhnBbb6UCZJK7QoFVty10NX6z1l388tKvbd7vnISZesqZsrO
 HTMA==
X-Gm-Message-State: AB4q+uGNgMUgc6smqdcCtNI/QxLzDSd57ynD/7B2B1QDNK4gYYN3+pc1
 azJ7omt3lkv0uuBmofmd/BS0y2vxV7pH2IfJS/9Ed5oOIWNxgV7jO1fCzvzbIfm+G8x499FTpfK
 aMj3T
X-Gm-Gg: AZFdTZcl0GkRSWKodN+e7XRS5KTfZ6zKMH+n6LMwA9O1Zj9G33ABLPFu8RHaYZyyfx0
 aRljQYG0HHcZqmC1yjcDMKDrWQQ0uWvy0fPtO1cTobNhzt8uvOOEuYugrglZ3XefZlgFxHOEp0D
 1gs50znZ7Scp850ph+eBAMmSMtTMKsevJipu42eIgcYpl8IIQ02cR7dr3yzkz9ImO6SfzEB09vj
 pJF5rLcnpDUCfqTh8Zv6DQupo8XWRzZCBcQCIc48/nCsZapwzKf+GFtxEaxDpYMdnI5btrBXqbW
 w8iZv9RVTwUCdcfOrOiUeoSsgyMsQ4QljN1s4YroTuTi9zb2HpORvRP1+bzVrQsVI4IapsWBtfm
 sov8qDJ0xFw4LFZvs6d4eIjICywQSZfxdeRAHe8MjU5wjFN6/ruxYW7LBr3x+2Pf5JJf9X5KXlK
 RX70iVPXOSSIjBUV7DstBL2UJ8QJx3LpRhZGEVk70oUjJc3Ar3xINGpmkj+9uraIPJTfvuqZLyk
 C3WOkk1WII3lf4ymvSW7Hlda1k4FkCZisqge17uSwTnYiov/JjIgH8SCMfgFitqaJYTh6oVmFzW
 xK3vbuGbuc5q+QktyFxfE4uNwpW3DGsRtbRSnrXt6Ep8YqMGVGxhh4irBD3s4p+Vv3QbIeAm+QK
 biedWRONN/G69ACRCiPpzs/JzJEmXgQU=
X-Received: by 2002:a17:907:c96:b0:c55:8a64:d325 with SMTP id
 a640c23a62f3a-c566e200c79mr188962266b.0.1797415208470; 
 Wed, 16 Dec 2026 02:00:08 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e90714sm63123166b.13.2026.12.16.02.00.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:00:08 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut@mailbox.org, trini@konsulko.com, ilias.apalodimas@linaro.org,
 michal.simek@amd.com, lukma@nabladev.com, alchark@flipper.net,
 jerome.forissier@arm.com, dlechner@baylibre.com, anshuld@ti.com,
 sjg@chromium.org, Thinh.Nguyen@synopsys.com, mkorpershoek@kernel.org,
 love.kumar@amd.com, quentin.schulz@cherry.de, s-vadapalli@ti.com,
 Anders Roxell <anders.roxell@linaro.org>
Subject: [PATCH v13 01/33] x86: asm: io.h: add rmb() and wmb()
Date: Wed, 16 Dec 2026 10:59:27 +0100
Message-ID: <20261216095959.2079218-2-anders.roxell@linaro.org>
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

x86 has dmb() and mb(), but no rmb() and no wmb(). Drivers that use them
do not build. drivers/usb/dwc3/gadget.c is one of them. It calls wmb()
around the trb setup.

x86 is total store order, so a compiler barrier is enough for normal
memory. The kernel uses lfence and sfence here, but those need SSE2 and
galileo is i586. dmb() is what __iormb() and __iowmb() already use, so
use that.

Reported-by: Marek Vasut <marek.vasut@mailbox.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 arch/x86/include/asm/io.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/x86/include/asm/io.h b/arch/x86/include/asm/io.h
index 1390193f09c7..bd6c3bbfd2f3 100644
--- a/arch/x86/include/asm/io.h
+++ b/arch/x86/include/asm/io.h
@@ -241,6 +241,8 @@ static inline void sync(void)
  */
 #define dmb()		__asm__ __volatile__ ("" : : : "memory")
 #define mb()		__asm__ __volatile__ ("mfence" : : : "memory")
+#define rmb()		dmb()
+#define wmb()		dmb()
 #define __iormb()	dmb()
 #define __iowmb()	dmb()
 
-- 
2.53.0

