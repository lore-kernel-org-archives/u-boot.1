Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F80606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 20:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Aoh5dwWn;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=nXlQ/r5/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF84480B89;
	Tue, 29 Dec 2026 20:10:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id baO35nz0malW; Tue, 29 Dec 2026 20:10:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 21BA580B7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798575030;
	b=DlSM781hU0X24JgqkXGNKzHyuMO0Ovs8MxmbM1fg9qoz8oiRm5+hYkEqHJtziWdPPLUl
	 UrI7zt8GHBHJjh0lB0vfkd9spYCfurwXv9tpOosANkoBIGc38NPIoWUbQsQEYYZGg34fK
	 y/venrpldnpfhOOP6yw7w8N2whh1YbsfJEjsrjnlbvk/AyBjW7mWFbx1JYthvVa9mC7cE
	 L8OhKXW/YQmo20PZI0RcI4NZ4gelywT0gNc0th7A8wB3IIuq0ptcX5mLIcXsiF7RSocIy
	 1WjXrdxzhzDEeLjp6MuDaJpbXgpEnM+QvrpTVuSf1VHM9J8Hdhoj9nhZlvKBkxlVLqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798575030;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=vXpd/Jb6aLK5On/SQBujZ8bWk43RybNaXVobaiBsves=;
	b=a1Gfd3oNyob9HRYZ0kLs7nMCjK3Qbx8uSQBV5N7qXIDt9sf63FuovM/3DZ1W9W0DeOk9
	 Ydeg56xB6m6pwmf+z6bYUDFVmRk0N+Ibvj/vo6M7SHhuqRtjF0hGulaVI8zsVLkPI7a7L
	 hrH+hf8iSHsFoQ0/qVYAjswKkF5kIjQruu43/xA9Z3zo59k6+BHjMnEv0Zzezp1Ys9H2+
	 wWfFqvbxcmQXce3mKq3CxXiZKLjH7G08L1SrHUAaZHcUdK4exDl2xWaSQg6MNwFwiPV+3
	 ft2EzqR1qd8ggbZQ3+dY7GJscUipCAtV6JPCj0aSo+AUZOEkHsgz0MWKm63SRYi6ubg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="nXlQ/r5/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798575030;
	bh=vXpd/Jb6aLK5On/SQBujZ8bWk43RybNaXVobaiBsves=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Aoh5dwWnJOajF+/OQgwhtzUZwUpu+yLEuKFyJVjk9qaVevhU8WGIpntRYvUekPt9x
	 zt09+QhYhiVmMJ8BTuyx8gomLln07Kalk8kOfl2ZEoVpkCnksVmiTtH3kDARG9bU6o
	 HccI3V5UZEguvbvUKz9xjaKvwm3e5pUEJtdgQAFdjJxTo5kWz6TBVzZvULEyreAPsM
	 GNg6lYbcCX88fdeKDnfPPdPDhtZWE8ldVHtXA1zhhPUbNfOMkSimkZamXwX0WHYPVF
	 En9mDwZdCfT3wSMoCSsEy5q2AGV4FERIMRPxABw4lnPNWt0Nm708lwThcwpxKh8Nk6
	 GpgnOrE3TWpZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 21BA580B7D;
	Tue, 29 Dec 2026 20:10:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 854E63E9
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6B31B80B42
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GzldSaTzZQ6f for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 20:10:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 84A9580B40
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=nXlQ/r5/
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 84A9580B40
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:10:22 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4f16b07fb09so1450507f8f.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 12:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798575020; x=1799179820;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vXpd/Jb6aLK5On/SQBujZ8bWk43RybNaXVobaiBsves=;
 b=nXlQ/r5/Gz3lENJS03GJJlAwQPQTocIOGtms+pfV1RgENRH3qVLBtZdeyUOcEXqK9M
 Y3CBCcrjEJRzPQ3+42booFy1OFeQo0CX+HDb5DQhwF4bG9bjCDm7vr0rm/pVTlxMVPmn
 XKf5hHogGyTRL9sm9Md6I3zFuAxVZY0mY/fRE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798575020; x=1799179820;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vXpd/Jb6aLK5On/SQBujZ8bWk43RybNaXVobaiBsves=;
 b=we2GdE8vrvNFzXNvtSRAcsLVQHlsqosSNn2QuIVuN5pOOhCth3K1IOiPCOPu9UMBv+
 9NAzOj6CRPqOyWxfzwFKkmnPdVxUfI5rbRMfval+ikQTdQFEHEdowMF8TCdSSHTmvHqY
 onxvSCp3Yqu//DPLG6mCXknKx/u0D01FMc82d54z3CTMJTeh+o1kDKY1zdRZTJ588cjb
 Of1+aJCWDUEzIOmYPZ+Gp4y4p6jxbsGTneZEhTQ1+wIe1dw3Pu7YURzAyogZmrWGkkP4
 W7j5foO4Of7ngHtwe0bMgcvBVkVienuKqwLpcTixCXgVUo6tqdHgD/C4MoGGQR3DTUjc
 UYsQ==
X-Gm-Message-State: AB4q+uF4U7YalipPh2tCAAxjUsGx6E5Mt3rQxNbGnz2zNrlCg9EoqJaC
 +bWfV4B4juWUp4nrR522zrLTFcU97xAr6QC+eXRuC2w9kp6xs9m+Jj15TAQVeOfWBN0yyw+3zm7
 iGhESYAk=
X-Gm-Gg: AZFdTZfQon4XrALEpe/7V7+SLj7pKTZaC/XpIxSs6Kn9su4lBtMnczlbvVoo8+gOeB4
 TiOh+6qEO4gvIbgffrDpm4/ojw8fgph8A81DnctwPgo2Wh8DUHk2UvZ7FBgTsL5UjmM1CsgMq9D
 nrEqaJQHGgLfkXWwJmRfOGsKmlfF7gRNswLcaWEHfxxXLTqwPuGi5y/pI4ob/6s5jzOUbEwUcSL
 J74+btLnTg0E4fNyN0iO+dyNXHN6+0gap660LQl98kmtLnYmNBuxWDU1NxT4OkDbQqevxhY8GKk
 qxRbSuaoYs556paFbxTTCTCP7pICzV8ZNmLxc52PqGh+ecO5JnaIwrTht5zeHw2O+PPYN4g2MCF
 fi+vMqft5DWwzIuvEmgVGaRXnQlzOVNVI7JdC+ZmwkztvlF8VbwpKfw93BIHnTPiJ75cNQwlWKa
 tl5W9qDqcDcHrwDc0waZSUa/CdYlNBNDbYwp+kB7+TVR6Kj7drURm4J8gkaTQ2CsZM/WAz/yp8v
 IzoyvAFQ3PMLgZhzv2tkg+XCoKKi8DVi+mCsYdNj8M3Wa/cZqVhWgdSVr7dex3YRhb2QxA7dCDI
 nW+lVvxpjZ2HoB4SDEZG6BzsPc1B9BbtrAnBVcakYFf41qv2drzcIPywFBVVL4/kJ1V+/B8uYDC
 lGTuzhCLboGNUqcBjXyXViMVktJSqPMI6IPKYSzQuGtzVYGtnH48MwItLCPdqruMQ5HkV2w2wTb
 CA5SYsi5/9+dKEskNV8UO5upziZRDhQC/c56Y0P4CDce1z
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id
 5b1f17b1804b1-4bdcf891323mr359553835e9.9.1798575020467; 
 Tue, 29 Dec 2026 12:10:20 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcec99e9asm495423445e9.10.2026.12.29.12.10.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 12:10:19 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: u-boot@lists.u-boot-project.org
Cc: linux-amarula@amarulasolutions.com, Fabio Estevam <festevam@gmail.com>,
 simon.holesch@bshg.com, Peng Fan <peng.fan@nxp.com>,
 michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Lukasz Majewski <lukma@nabladev.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH v5 7/7] clk: imx: pll14xx: add 63.861 MHz entry for PLL1443x
Date: Tue, 29 Dec 2026 21:09:49 +0100
Message-ID: <20261229201006.465386-8-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
References: <20261229201006.465386-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Add the rate needed by the pixel clock of the Sharp LS068B3SX02
panel, used on the BSH SMM S2/PRO boards.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Fabio Estevam <festevam@gmail.com>
---

(no changes since v3)

Changes in v3:
- New patch

 drivers/clk/imx/clk-pll14xx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/imx/clk-pll14xx.c b/drivers/clk/imx/clk-pll14xx.c
index f9fcec18f9f8..7ed7faa4e9cd 100644
--- a/drivers/clk/imx/clk-pll14xx.c
+++ b/drivers/clk/imx/clk-pll14xx.c
@@ -89,6 +89,7 @@ const struct imx_pll14xx_rate_table imx_pll1443x_tbl[] = {
 	PLL_1443X_RATE(519750000U, 173, 2, 2, 16384),
 	PLL_1443X_RATE(393216000U, 262, 2, 3, 9437),
 	PLL_1443X_RATE(361267200U, 361, 3, 3, 17511),
+	PLL_1443X_RATE(63861000U, 255, 3, 5, 29098),
 };
 
 struct imx_pll14xx_clk imx_1443x_pll __initdata = {
-- 
2.43.0

