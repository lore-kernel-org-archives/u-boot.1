Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B3A606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AFH+TjbX;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MuOr6zhl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3597B60F4D;
	Wed, 16 Dec 2026 11:33:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bSeVQnsqS0FN; Wed, 16 Dec 2026 11:33:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 160A960F63
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420807;
	b=DH9KEn/ltpbVCB4c4eyk104iXvKBuhjYgZD+udaZ563qAIUp8t0TbirOXPdoeg2P/ksr
	 M94HIh7N3UoJeG3iC7ZxcLUJAIVLOqRG8f/uY4HM3vltUbhJKSy/Kfsj1abinRYWy/gYR
	 wIKF+ZZcp2UqS2TUJTKAh/mb6uurHTXyu3glEcOAemB5AlP5v5mvJ2ea9dE7NYA5VjKNF
	 ZouoCsjKKQG856Hw1GadAurIi6SBN0fvfSzWhTOCbuDk+Sd2uu9GTEfuL36p3bLj9/1tB
	 SWoXcTlPhzBEy73nrwrHBjBVjoMFM36RFm00SpxctNvwMjurk5/aJ9qP09+JJp9xKAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420807;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VUBPW7ig7aM4pWG0tEvtQ1s3wh9wRiYMNQPoCOpp3lg=;
	b=Sko2wHqKrgQ/kexz+ID0hA8h6LEmOCAaLRZLMw5P21YT8IZzcgJn+wMbEXK3UDbxwblp
	 X2p2A8kUgDP+ymx+8oOVH88I8Y+WFO67mDCn1r78ZHOUzaVJ0jyUBC4QHKDxYbi4YvuDI
	 el1bm6t9eT2rqm0++T82DBwHObbNoGiMttcU63NbFqhn+YbrBRMgCty4/ByFBgRf85lm7
	 Q2WgvPIy62vz21upW34TM4s6hy0wfD4Y23sYOgp0ujbTIjFNljr4F5Mm4E72jTHuRqMu0
	 YegwyIEwGf29AyqKvQnOzIiKDxlVeAdgSfb88+8vO163MajqjN5E5zP6w+eOmTeOiWw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420807;
	bh=VUBPW7ig7aM4pWG0tEvtQ1s3wh9wRiYMNQPoCOpp3lg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AFH+TjbXXEGAUa5fdthRtY2vXg5Lds6pcbM007eO7Lu9OoOW9cLbR0XibFY+/NP0J
	 aBxAKWPGtEiQBXH0au1fpXmvjCtgAZtDj+9KIQCTqaDhQ3SWaYEXQBYzm9yTo5hbIh
	 Aax0tJB+atxpAGLtHFb+KYswzuSaq16NdQTAxihp0sXBntF2v1bBDMrUhUoxkSlhA+
	 gW6x3MZxViHjYPfeWwv7TqbaASeDGhG+mX/5Ic/cj1hANEKhi704iZRMYYr1nskj4V
	 0r4A3bh5NMpsDgJvGy2QXuLejqc4i+2AjjjxdqM/lCuTFrCPUK1BNESFqX+5lbRMLD
	 orkVYv40UsSKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 160A960F63;
	Wed, 16 Dec 2026 11:33:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C64B94AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B7ED840F3A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FYS4SicRj4wF for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 10:00:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D104040EF6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=MuOr6zhl
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D104040EF6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 10:00:13 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c5571d448b2so23118866b.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 02:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797415211; x=1798020011;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VUBPW7ig7aM4pWG0tEvtQ1s3wh9wRiYMNQPoCOpp3lg=;
 b=MuOr6zhl1cEgeEMEk31d09KDqnbtQy1eABDj7DRcCxvw0itAoJfm9raj+tV0h2Rc5b
 vTwAPm9+CBytrKrXkRLfDb7X0QLJoITQx+bczc3V/niFRdOgnEplUT3RS4CK3BO/4GQt
 mc9P1h/+Sx7QS5BNRu+xPNxXAkjjtiMYD4osST9uxFRPWkqbvY0SzALi1/ePb2YQ6qNE
 GPJSSFe4VdHuFtIixya1GXW5V+xc250qdHhlgOkBjM3Vsbz8mb9OhGeH25TjnJJaNZiy
 jT74yn6DYSFUD9aKTAlVrQkIAxsE/XC/cLK5wZc/oSPr+3BwiPnW6ZVKTiPm003XovH/
 ZNfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797415211; x=1798020011;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VUBPW7ig7aM4pWG0tEvtQ1s3wh9wRiYMNQPoCOpp3lg=;
 b=AbuYv+43xY+9md0TglEkfbaOpBQakKLhVH6D3ACuNkkXVQGnSbEamYrkdkAjtpbjDl
 zWoyh9zPY0xV8/98uoQirVRWyWLl96eSAt24VmFzPYV08PDl3JwpbPY2SfIutyFGrB4Y
 CLtBZExTC6sr5gQS8BSXVgVxYnrrtThFmmdYzYaT2MwLj0O81OdL/LTNJEWF9Xx50c/Q
 sSVUoybygBuzd2LU5ZJ2D7N4PwtvK6S8davxO4dvW2sSkaOXmgEBKDRUt2ntRszwz7Dp
 bNyl1SNcBsb9np5kMQ1Yh0/jwgHJEgv5KteZrcjHiqR+qvZJId1q3pEzb67sB5Rae3Ur
 bZeA==
X-Gm-Message-State: AB4q+uE6PSP1/s6dgBfFqdyQ3Fm+LdOE/DIQ6Tgaz+VYg15PNsnkTngQ
 XtN9MHYjq5r7Qd5fn3S6pFpwahQlqPhNFsxMTFeKJiZN6RnzNroE/VsD416snEKZxIPhfGYx9u8
 nmsRo
X-Gm-Gg: AZFdTZdV9hMjk/Qprx09o7WFbzw/sgEfTPj2idI/aesixy31goeI+L8Z5PSOqnVaQMf
 wsxqfRxWtOSl1lP8lM3Mb8Lm1kMAYZBE4XF9CLO2657B+vp95xf063Vko83yjTyYxF0mKp1+5YH
 N7AhBUi56jmKupJ60k26bGyW4MmFZ8VHayo6C/a9tasOTJx4SuaNDlF8uKPRWfqVXe62luH8sUx
 T5uqtLXZufzj7TaoEexL5L7hGoSOU7uMqeNLrgNnl+vSogHlzC7w+130AFEIzCCb9TgCNl0V2rb
 wDWgQeS+eQZf8U7kasFqjpUs59i8H08WVagX/gsOo8OImOHSejnZn+yacInYuBawtFvGK98LL5O
 tV3IWzGkGALUOBh53ZiS26bvrjnwevZtpr3m9GAR+/xYPXj4O58igmMYPQR2AZVmpmdMJcMjyH/
 vC2ZHGfj1inbyx49jIG3AFYwB6MM12sJw0TsoWpm0y9i7xSBlIwYOuKIBMM0ct8dvgRJvV53yUE
 5ovRt0hFo3U5Oipec+16XIR2Ub1YfamkpzEb6aYx+FeSnJFO0qB4PmrNB3xIz3fHcaJ8sw6T6Na
 20TeB0x4KVE1D7dMBwRwSq4/kYIwykaUXKRpIT3LhwLJR77btkKVqvSfu9WtcWdS/1XbFvMgaMW
 Vq/x78YoAPESNoisTOfLlVjNwGHI/CHFchtvB8JuXiYMb8K1hoXeh
X-Received: by 2002:a17:906:52d4:b0:c40:5ee3:8694 with SMTP id
 a640c23a62f3a-c566e75a968mr198508466b.4.1797415211150; 
 Wed, 16 Dec 2026 02:00:11 -0800 (PST)
Received: from monster.taild06a60.ts.net (c-85-229-7-191.bbcust.telenor.se.
 [85.229.7.191]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670e90714sm63123166b.13.2026.12.16.02.00.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 02:00:10 -0800 (PST)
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
Subject: [PATCH v13 03/33] reset: add reset_control_assert() and
 reset_control_deassert()
Date: Wed, 16 Dec 2026 10:59:29 +0100
Message-ID: <20261216095959.2079218-4-anders.roxell@linaro.org>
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

The cadence PHY drivers and the resynced DWC3 code use
reset_control_assert() and reset_control_deassert() from Linux. Add
them to include/reset.h. They call reset_assert() and reset_deassert().

They return 0 for a NULL reset, like Linux does, where NULL is an
optional reset. The DWC3 core calls reset_control_assert(dwc->reset) in
dwc3_core_exit(), and dwc->reset is NULL in U-Boot, since the glue
driver handles the reset.

Co-developed-by: Jerome Forissier <jerome.forissier@linaro.org>
Signed-off-by: Jerome Forissier <jerome.forissier@linaro.org>
Co-developed-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Jens Wiklander <jens.wiklander@linaro.org>
Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
---
 include/reset.h | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/include/reset.h b/include/reset.h
index 58574b983f66..0e25fc60d445 100644
--- a/include/reset.h
+++ b/include/reset.h
@@ -519,4 +519,36 @@ static inline bool reset_valid(struct reset_ctl *reset_ctl)
 	return !!reset_ctl->dev;
 }
 
+/**
+ * reset_control_assert() - assert an optional reset signal
+ *
+ * Linux compatible wrapper around reset_assert().
+ *
+ * @rstc:	the reset to assert, or NULL
+ * Return: 0 if OK or if @rstc is NULL, or a negative error code.
+ */
+static inline int reset_control_assert(struct reset_ctl *rstc)
+{
+	if (!rstc)
+		return 0;
+
+	return reset_assert(rstc);
+}
+
+/**
+ * reset_control_deassert() - deassert an optional reset signal
+ *
+ * Linux compatible wrapper around reset_deassert().
+ *
+ * @rstc:	the reset to deassert, or NULL
+ * Return: 0 if OK or if @rstc is NULL, or a negative error code.
+ */
+static inline int reset_control_deassert(struct reset_ctl *rstc)
+{
+	if (!rstc)
+		return 0;
+
+	return reset_deassert(rstc);
+}
+
 #endif
-- 
2.53.0

