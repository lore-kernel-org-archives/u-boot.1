Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D24E606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AxWCiCrs;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DP1X65Ll
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B9D24821D6;
	Wed, 16 Dec 2026 14:41:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kifF8IIH1whx; Wed, 16 Dec 2026 14:41:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DE9C28217B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797432068;
	b=d30FsQaX3un1ohwG1SzzDnDCDM2EzZmr1UNabcwJ/5zG9PLacItr9pKifwB25JClIy5/
	 pI0Iw+3IO0pNb+6vxkhyGkXKJS1yTeX9Fb0n56tMzxe4nS9hQ3e/wjEflwj7HgdlRuXJk
	 FSqZ58eaFhv3nM2i7N6+JPYats/HSbNZFtm6pQba5lKUC4u7+XlR0Bum7O44z3Ieng/qx
	 Uuc0mWiVSehAsAYH0KqGURGB2O+P54AMGWlRLV+V42JhJttlpMfTAYJ4YjXFXARucKgls
	 4YWaAlHuZdhsL/6rrlXucYRT2K5mNoyAalKUMI5PMDK1fedeeIMb8dM2by73NALvjWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=/WzUi4y6qVWdEjeKB0cpCWKB0e332EgYxBjuK5mACeI=;
	b=riQIcinh9PDYB5AU9EEybL8QN9EuI/buIlMrgbGYdOhwJWJtScLW8OU7Kcn/CKif4cG5
	 Y8E/zYz1jUuZeNSr6QIsP6W1MMfdL2Jea/+AAjGRUPkHoXXmznm7zQJNkkZFPIaO4vWui
	 OKe3BB+ET2h9V7C414/dNyiBkbHwY/HZWXWkNvzhynqc8zPliTqyaRQCNROfeuWQSPq0/
	 Gy82aJ6BfsozhpCyzLGLR3cCMYWOrI6cvpwAv+XUrcyD8L31dK/+E/G+OMgaGNuyTYSA7
	 FphLY/rx9g01uGArf9Ejl5KsGCGyjlKDNTRq5qSu+CaNANtzZ3HimQGa2hS8yagJR0w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797432068;
	bh=/WzUi4y6qVWdEjeKB0cpCWKB0e332EgYxBjuK5mACeI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AxWCiCrsUHTxIFUBckJa+2lkqopqdTS6yH6qDOvBq1TrRLNmSXeeCZT+ZMwA33gUz
	 i0i+WUrjjL7B27UbhNYcE2HYsVq3B2ubJWd51htYGzK6mdXFb5fk0xqTClkdbRNpmt
	 fLM6fDNd4eKXxzmzQ68gZwIv12XhuCtpVSnxxl8lSdNtRGTK5BjwJ0qnskRSMhKAuo
	 9WYnwgfAMjRDmUrkaTXF6cAlN24vf4QD/JLz49oxEBb7lpyD5LtteZcWUmeUee/ahQ
	 cC8UGfyt04MYPXLnY+KqXeQzIeSUM8ORbBwj4UVyE7geWFqQMZjLQlQaxEd4mLezUI
	 vBrloGStL0Dzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE9C28217B;
	Wed, 16 Dec 2026 14:41:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4332C1BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:41:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 400BB40BE2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:41:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2kEjJSjQtKty for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:41:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5E94440BDB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=DP1X65Ll
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5E94440BDB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:41:01 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-48e47347279so1492854f8f.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 06:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797432060; x=1798036860;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/WzUi4y6qVWdEjeKB0cpCWKB0e332EgYxBjuK5mACeI=;
 b=DP1X65LlQjKpBLPI0B4UsUp+xGtZrdDSAESVWepiGB6lqeq2AG7eqWxLdGvqk/7tHl
 bcKMBgPsPqp4gFczw7oN86OuKqPIDR62j9+hVK6nY+qYyxPZ6HhIo6Epx8VNy5FKkXre
 Vco/aZ3IVCNOdm4/zyGoYNvRpzJm4Q2dUIWeH6p5y2t3IIFc/3rpHLjzyQ0yq+OaGCy/
 EcLNOoH4f6YBsio2zD2gJkiMrClc6+UnSVDhj71KP8Fn7ogjDbITdowx6TvRaqsMeL3h
 PtGPXOxHxZAvh8vUA9mIjg2V9lKcsIiCs9uWxEdcnZqsDmpT6vmtxIwTZx4dq74YxzaU
 nwdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797432060; x=1798036860;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/WzUi4y6qVWdEjeKB0cpCWKB0e332EgYxBjuK5mACeI=;
 b=bMeaxy5k7Wx33At+mUiP6zdT01li0eRHU0fyoac0Pveov447Fv9wYk8KczZ5YTh39M
 J6Axe0qHrlBgCidQw1scXODq4w1hlZdn7djPBT6HqrrDbY+JATHhc2j+Dg1Tk6c/L+9D
 4YO7zSMsgiLN/S86Buia4ixbqljC4wnGN1TjD8F7erfsQ0KFVBBKlp5KI2UyhQz+We0j
 DaI5C51WB0Q+dHcYu497TjN2d36VyABloMYkezv5VY+i5MUynYPQ9QODhiO+74wDKWAh
 L248j6IQkP7Ugb6HjXsFCafLJUNIyqM1JrCGb99Q3QZMiJqH8FBnXbVOcQlFPkH76fpF
 ewrg==
X-Gm-Message-State: AB4q+uFuXjODVZ2zoWHOU2BWhTxQv8siPrpS20ePOK3ffO7p/S0g3g4L
 9uugdim5uCJb8WrK+WqmVbB65EA46NRFLrblyT/PDsmVX4YFZlIhLfWPxYkT9RUikYo=
X-Gm-Gg: AZFdTZczYQyIls32rPqUOoaarfL2NEIhrgzXNyfV46aLrNwhxtGqjbB1tVKECN/tSI2
 TwINa2bgcSj7xbBcrqHbjpO3QXBecE4jIUX5xKyJ9O9H7wH3cbWmJUnZ1BcxOIb8B4anCpFGUOr
 skgZ3uV+Ic+0zeLgAR0diFhm22tIEG2TmCSxTgbn09b4TStuE3MedK5XFHZUiJCLjwtS1qyF0if
 /7B8EpRg//1TBo9QzTGk0dqN1XfDRgVVash43n+5jh/mClcpZwyJdm5BdUVneG5SAezj/PG10SO
 2I3oTl37fFD1DM1jshm9PcukDW/pY/DfHoB7b5OGlchKemvRkWvHtr21GZghpL3wo9bAtprNDlI
 Wz98PgRiUNTPbBCbT0a+Z5w3xtTXbmTuc4rVb2lEXB+249dVvQnj1Ts0pSjSyCsOsHbBO9KTP+l
 m13AKDsTmiTFNku7DXUBYLDfc4K7L6dGI1uKFB2ObMsfivHAtWCtWuHhPk+LJBD8owQfrXn6deK
 akXxg0AL/k0Hnzl0vQc0L7C6LYfnE8n2WQskDmifIRdBO3ohWRKnCWcEpU7Y2DBv2Vp7Bl5lb3D
 PlfJfWcSB8QEMAtofInZVZ0lj6l3Q1u8rir01xtlz1mKRz+bAuewRtU5Izd4RCfuNqudKIbqs5Z
 iWCmhRXIP+B9U6wes48jSW71uuXm/viQ3L8OY3YGGAs2K3bX+/RJKta2mljKA9Jjrrg==
X-Received: by 2002:a05:6000:1869:b0:4a8:a1fe:ea94 with SMTP id
 ffacd0b85a97d-4ea7a791fc8mr4989075f8f.3.1797432059744; 
 Wed, 16 Dec 2026 06:40:59 -0800 (PST)
Received: from [10.1.5.176] (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb7a0f44a1sm571994f8f.16.2026.12.16.06.40.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:40:59 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Wed, 16 Dec 2026 15:41:30 +0100
Subject: [PATCH 2/2] cmd: clk: Print error codes from clk_get_rate() as
 signed in "clk dump"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-clk-dump-display-error-v1-2-b8e6df0e7247@baylibre.com>
References: <20261216-clk-dump-display-error-v1-0-b8e6df0e7247@baylibre.com>
In-Reply-To: <20261216-clk-dump-display-error-v1-0-b8e6df0e7247@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Qasim Ijaz <Qasim.Ijaz@analog.com>, Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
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

clk_get_rate() returns either a rate in Hz or a negative error code
encoded in an ulong. "clk dump" prints the value with %lu, so an error
shows up as a huge bogus rate.

This happens for instance with orphan clocks, i.e. clocks whose parent
has no provider, clk_get_parent_rate() returns -ENODEV, displayed as:

  18446744073709551597         0        |-- <clk-name>

Use IS_ERR_VALUE() to detect errors and print them as signed integers
instead:

  -19                  0        |-- <clk-name>

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 cmd/clk.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/cmd/clk.c b/cmd/clk.c
index 43be9294676..01be9e26b4a 100644
--- a/cmd/clk.c
+++ b/cmd/clk.c
@@ -9,6 +9,7 @@
 #include <dm/device.h>
 #include <dm/root.h>
 #include <linux/clk-provider.h>
+#include <linux/err.h>
 
 static void show_clks(struct udevice *dev, int depth, int last_flag)
 {
@@ -25,7 +26,10 @@ static void show_clks(struct udevice *dev, int depth, int last_flag)
 		depth++;
 		rate = clk_get_rate(clkp);
 
-		printf(" %-12lu  %8d        ", rate, clkp->enable_count);
+		if (IS_ERR_VALUE(rate))
+			printf(" %-12ld  %8d        ", (long)rate, clkp->enable_count);
+		else
+			printf(" %-12lu  %8d        ", rate, clkp->enable_count);
 
 		for (i = depth; i >= 0; i--) {
 			is_last = (last_flag >> i) & 1;

-- 
2.56.1

