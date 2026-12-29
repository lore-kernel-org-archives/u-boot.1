Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF680606A693
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 17:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nuEZSC5u;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NJZI5izP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD815404FF;
	Tue, 29 Dec 2026 17:27:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3EnpqDtlvqp0; Tue, 29 Dec 2026 17:27:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EABB140500
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798565239;
	b=KOzPWbMMlCWigQSqvjWx4vD5M8OsBdfDfs+eqPxH38f7Bs0oG5CnMr71CegOeBf7iyta
	 XSCaE79xe69Qs2LEuoX6B6jXcCoFqwho36ZyuzNC/kgurfj+JNGRHsGawjFMRfeGvmlSe
	 y/F6aKs7B8NC8JWTHFkdFqPTmNeeL8BJZFnoGfI2jpd3xrF9xma6Cb7w5MyWu6O0ocgjT
	 IJ5Chg0ChtLYR0NF5YWOVeydkhdC214pzvo3QHnJKp5YqE+tFOj5w4XgA/5NsWoK2A8WA
	 eiGOZ1oP1ugjWfO1MJIQjzGkUu0R7ywQVW6E2t5JAfblXiURo+mbslyowx+9wJUqR5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798565239;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YfUaZxJ1BjyRgCGTjzQTn0YY/VNLe/2NcS0gRWbz+NA=;
	b=CupEJrJG+ojKYaHjAXzvuqTjsxR2k3uuvZMphrRIBglVr0UeW3hEXQK00A5oNHLwBV8p
	 HPcZfC3pNHGYxW4FMywWfCVDyzgWX0q+IjQmE6iJ3C6ukKr5sA8mJ9X9Zi8juQ3RjtHAs
	 xFGb+KpCGXp1g4s8Ah/I88TJ2YoT94zroQNh3TbMKTjsm0l07fK1pg30v+Wg1OIHkaA//
	 rtFFvKOSph6qGaX74PiAzax2de7Ye9ahvlcw1e4hO9qr1cUlAScxEFfekNDI8iPPSpiyz
	 Jb/Rew3Uk5C46BjUwjnaziCpcoJIRAzWNkSNDhrVlDhH3MoCEnGhQN/ishI2K/nynPA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798565239;
	bh=YfUaZxJ1BjyRgCGTjzQTn0YY/VNLe/2NcS0gRWbz+NA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nuEZSC5uuheS67Aa8W3xpbEQTng2R41avptkWKC0BnR77UKu1NlOqHMdeNx2ICvop
	 icNP2sJP4RI6wi68G5luN8zfCehCTOksHIMdKdlh37deeY38IcxH/OrwTy7n4t4/2X
	 MkN+Ib7C5ym3MKESx2Y/FlJOPGhpzl9iEe9+rxcIlYgYbAHmz7Qd4nCUClqppbff2G
	 tGc4GMn7H5eFoVMAaJ09V1e6oujUp01CRlV5UAJTGkQr6wYeNVMc0NzajIj2OPa6wt
	 aXgFTJMsXZnw+nYXUE6gY/zXQa/1EJ/HQMGx8Ry9cfhvTV1WhTQuArT1nMs/IdV13V
	 JjOglR/TL1BHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EABB140500;
	Tue, 29 Dec 2026 17:27:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 099BA2A8
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E3946400BC
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cvmw4pGqsS78 for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 17:27:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3FE8A401CE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256
 header.s=google header.b=NJZI5izP
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3FE8A401CE
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 17:27:12 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4f151f8c807so3577043f8f.3
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 09:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798565231; x=1799170031;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YfUaZxJ1BjyRgCGTjzQTn0YY/VNLe/2NcS0gRWbz+NA=;
 b=NJZI5izP7hCYK+WtuCi8Wn8UMErFqU46Pg00LDfqhrID9Lk25B42OlRYZrond5T9oK
 8wS1fuqtmnuUdzzy8lRqfAYkGpwOr4k/3NAcrqypKY723KscpcVqiJ0cFWDuhSGRA53Y
 wdH1GULyajsiwlWf4MELqRC0k8dlVnjvhZAef1x9N8nz2EglJmM3m4hhoLPOynJMbKzV
 UvWqGtBt/6QcwAXvfPPLn/wOoXv1DaihxWKUaSL3sdXSvUlfK5WaG238m11NmmP1aKn5
 eucaT90u14evYvwpUYNaZPgcDk8xK5GI74fO5zat7ag/GHaa/FNMDbddE0bdIcWJ9hyu
 RaUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565231; x=1799170031;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YfUaZxJ1BjyRgCGTjzQTn0YY/VNLe/2NcS0gRWbz+NA=;
 b=T2jFgFdMyAiEiYBxMdvefLjzRLCswj/dNkHg6IUVWIaB4aYUwdoQoZPHq6KBF1gD30
 4kXh/pb7ohXwd16e8tYFqIi2qOVSHcmvpc9aL0LjENUPfoA76T/MfpnlYEYN8rxTQ4gD
 xsMYqBQ/xGnHXAZtA2/l7RCjht9FCnYd3w1msoXUJWdY12rZCYozo8qIkk7GxA7iCmU+
 yy4qgED9f1AuvEbd/TFl4MYcZ1Q5fSC4oqBUwrHGlH8UXhxwQbOUv3zxGEYBEhQCxtad
 aUvHDkjsLVG9w5szFD39qoGbYKy91Pw/eUFMl2E0v9yxag9N/HKEjtAa5JlE4dZSPFJ8
 bqQQ==
X-Gm-Message-State: AB4q+uETpN8CNMZt43i6VrjDFVFNuP708rOp/LApSUBizpeIKK7575H8
 UrMn0Pb2cNMssIlz8s+6WmdIBjB2Yd1wEuaErK6SJDlP5nHiwWGS3nOaNU9/db5FA5kljZzmwZJ
 a9qJzRoQ=
X-Gm-Gg: AZFdTZeEFBJzJiwiDN8H2h9cgfyNL6wf9VqrdMbm5C3EGOmhe/vRZsx3D8Pq32NiJeI
 xBlXrfh9Jg5N1nqXINf2EwU1vVcFplB8rwVSiVHriP5Wc5JowIMrZReBP0ByiZjSddgI6QeYz05
 WS6SR/VFzDtGHuP7nRh9fVvPzve+faEz8yCJtcqrnU8GrWnALPFDirf14YFxlsNL1QW5uZ/VwvV
 gpqkVEwoCsqA8NsSaZnBocXolr/Uahos+8m+sfJbeuV+QamI9fidJHpNLWJV4qaoO4F06MINsUD
 jkMKz9MUUssy3jH2JDH/ysw16t9gIJNpml+dgnJ+swhR+TcBykOHrvNyMA7m8Tbkw7bfIsDkJLN
 qqZc+ug3UKpVC2YU7qxB5fJqZUioi3W0/q4i4aGXPDM8zL2ye+xmB0EvHg3KHddGbXcCXDfidLf
 YH+9jWsgl9Obgu94b3W51CAIDAznZDPkZ1NOdly3B7Bi79f23EqhjfT+xB9iupJ6V7w03YSKrbv
 md8JPn7XhP9P7+ZK46dKU9eKwF8mDEku/44867XHFDS3RBKNe+87w0seixlVK4Kg/GdXeQOIf77
 tZsBo4THXnkP5fMyeOI41q74zaKSEidtFp81Q/KlxQkXUwVwYWYjOdm/7NakBpOWZLVVRuLDyu/
 X/DzNVhz+qvB08Qv4XZMkPdDaqUCuK4KG2Jk6Js0czuP1a0MFmzsNvIXJd7/K8rL29nCyj36n4L
 izfaI9kEap3iB3YmCkvcougx43lpQBoiO0
X-Received: by 2002:a05:6000:186c:b0:4f1:53ab:7d17 with SMTP id
 ffacd0b85a97d-4f153ab7f36mr23415634f8f.15.1798565230907; 
 Tue, 29 Dec 2026 09:27:10 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm49439264f8f.33.2026.12.29.09.27.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:27:10 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 29 Dec 2026 18:27:48 +0100
Subject: [PATCH v2 2/2] cmd: clk: Print 0 for clk_get_rate() errors in "clk
 dump"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-clk-dump-display-error-v2-2-45f9c33a416a@baylibre.com>
References: <20261229-clk-dump-display-error-v2-0-45f9c33a416a@baylibre.com>
In-Reply-To: <20261229-clk-dump-display-error-v2-0-45f9c33a416a@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Qasim Ijaz <Qasim.Ijaz@analog.com>, Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798565267; l=1293;
 i=jstephan@baylibre.com; h=from:subject:message-id;
 bh=QJ0mS7Tkb9+1+kymPKo8wGvjx3pHaL9EG89E2O9k8MM=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAgphAWFBQbyQxHwqbCvwEwIl9NQxnNa
 Ewt+3w/AUXP10QAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QH/y8+YXruQ8pOqMJXocgjAZGUVZp3ORE82m3bb1rM3y3PEz1bpsmCeoUMkkCZRoVMKhkEu6sNq
 4iGMvyb87tw8=
X-Developer-Key: i=jstephan@baylibre.com; a=openssh;
 fpr=SHA256:PPc8djUi3lnQXuiRHH4CZ/icbEYOsksrEsOV7pDEmZg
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
has no provider: clk_get_parent_rate() returns -ENODEV, which shows up
as:

  18446744073709551597         0        |-- <clk-name>

Use IS_ERR_VALUE() to detect errors and print 0 instead, which matches
how an unknown rate is reported and keeps the column aligned:

  0                  0        |-- <clk-name>

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 cmd/clk.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/cmd/clk.c b/cmd/clk.c
index 43be9294676..63e27b3a41c 100644
--- a/cmd/clk.c
+++ b/cmd/clk.c
@@ -9,6 +9,7 @@
 #include <dm/device.h>
 #include <dm/root.h>
 #include <linux/clk-provider.h>
+#include <linux/err.h>
 
 static void show_clks(struct udevice *dev, int depth, int last_flag)
 {
@@ -25,6 +26,9 @@ static void show_clks(struct udevice *dev, int depth, int last_flag)
 		depth++;
 		rate = clk_get_rate(clkp);
 
+		if (IS_ERR_VALUE(rate))
+			rate = 0;
+
 		printf(" %-12lu  %8d        ", rate, clkp->enable_count);
 
 		for (i = depth; i >= 0; i--) {

-- 
2.56.1

