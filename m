Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C624606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pD6wXWtP;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HIKN8hoe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C85082140;
	Wed, 16 Dec 2026 14:41:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id muz48i2AVA1c; Wed, 16 Dec 2026 14:41:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D03028211A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797432064;
	b=lzz4Uy7Z9arhktU2goA+NAfGcMTu4vCFhKzkRT9sbLO1/aRKWVWP0/H1HR0HaJ9j+pDc
	 uhLqM4p+LZFmekO6MkJuqq/RhrkR42K2pLrj/CWZjbYYig7jLXH1QHJEvDIy8SZNcvK2j
	 NKB7t7cPqM3Ri7sTkjWS7phABiAww+JxRC7D0JTR3jR/IxsJlMMgoQCmfQQcdDcF8kmoo
	 tRTzRbbxLGom0eM0iBlVFkb9J0XYGA5jasgbEEnmZVCf/pLWn/U898m3TGGK04N0z0DZk
	 CvZdlJpv2tFPbd//anrLG3XmGWdcSdmQ3OtYfFaytd+vBiFWyPf+N38Lmpjl52vqzdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797432064;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=OOPWJahNyZlOcohImmCTzUa9f565xWy+bQAh07RZSN8=;
	b=sC55cORzik9VUqIBLRTK2aqlW/MyL0gh8Q4c30d3ITSLK5qJOwzyTCfrpLdok+CfowDi
	 5x7bUJ2z4d0IKzKkNmQJYe99LzuOhzEnw/mkiPP9iuBMAzjSYjlBYOjcU5Ca3TnBUrMLT
	 ucmEw8Zl+qogE85RhXRenuiBMivtb4ZQhqRTCcP/UHqUE66XHe3XBkziXnGbqkfs4gPZN
	 Ok5YzYxX/zUI1lc3h1giWgki2idE3Dd1znba+4BF/OT4MD5dJvKggC7twQZNhmVUHj3CR
	 lEu6LOX/anA3aqK2qz0/EepI2BcfyL7YeyxtsvW4AxA/AMfJl+74rmHpUuVLEJ2x8gw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797432063;
	bh=OOPWJahNyZlOcohImmCTzUa9f565xWy+bQAh07RZSN8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pD6wXWtPS5m6hvabhjtSBEo7dlH99Lt3Lp34VRd0kJEti01CK9Y9kmdwYCx6APjZS
	 yF2eOsqR5qIbZRPODpAvQKmYa4ywxMEUT3z4KFeLBM0cd/Eg+ogJ7GQTmquS1WPqAZ
	 i/ZflcoEelxHpGd/dJfD7AgAH6VKO7yvLjP78eC3wdAM/IjMBPMoDWZYyxP4MI4GJv
	 UHnt9vmVJgB3fyb4f/GmWISmxZWzS8lF3em2jRTQKaFYSM28oYk7uSAKBlPv2vnlW7
	 z+eq6SYxMUA6UbrJlmU1ZMNoZiKeop4K94s3XVvGfvKheySFi2ArVCH8t9hjxUawDz
	 5L/hk2YKzE5FQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D03028211A;
	Wed, 16 Dec 2026 14:41:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CC22111
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:41:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 52C0060884
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:41:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m0bz61iikQec for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:41:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5520960809
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=HIKN8hoe
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5520960809
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:41:00 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so1654102f8f.2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 06:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797432059; x=1798036859;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OOPWJahNyZlOcohImmCTzUa9f565xWy+bQAh07RZSN8=;
 b=HIKN8hoe7JdQUlixlg3G34+Kg/SwFzgavIfgVWEWxNgOnhaHl9nYaxfW1cBUvbqPsc
 BxVTt10ca0WZWWQum/8DFeaY83md+BG7hyIpD7jRbItNodcPlkKKZnmPhl+QtLrbNTjz
 1pv+cYe3x9qC3oNioJS0wbqDKfP1umnhSIYBaeXJq8qerbLvZ34XUtSKcRUVR81pnc8r
 ttusVzBXxx8Z5WKKprpzGkuR5MJLcgaQTi+3qQQgs8Zo7a1KbU0IOcK7TH++Xm+b2WG8
 IYHcQ0Dq1wbZiJUwIp/9bLY9XUT7KzaeBUPpoMcVlvnab+3VEp9WOsHCVPQi2i5gV4t9
 kkdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797432059; x=1798036859;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OOPWJahNyZlOcohImmCTzUa9f565xWy+bQAh07RZSN8=;
 b=iDd9F/9Pgu+rxgCRvLOQqi/u6s7Zvrt0ZkdDhdOxuga/yNUvCQhG8udPAgMG9/0rIR
 wS6VZaI2iEKrWpVX/en+tv+HD+/kpAmM3XLRwsAG3iot1XRn1HnAR1nfgj1/fJlgs2UH
 bSwFb3qXRRM7TZ/0gi11KWXYhQn2wQbtNNlW2UkT9Lb0eTA0p5KhN5rasBPkgmpeb4ku
 5h6oWGOl9EwiLn36Q3Tsvmtd3uQixHPWd8iTYbbHe7GDXHgl7U3E+4m54TRHN/8ZBn7u
 1FR5hV2mzk1UoNwOGPdvTIxd76CDOnKZNgAnwVX4IquQ033kkqGhqSbdMt0EfLbrQLr1
 md9Q==
X-Gm-Message-State: AB4q+uEBKBzaeB3vUm39dIqmGyFZa7nfnBgGFRagukPjTlgpc6k4zKJ1
 Z6l1PaQtOB/xlznshghmeimRafZvwUz21cHxQbvp8uki0mTHNkvzuabuP+FrBMURrWE=
X-Gm-Gg: AZFdTZd9DExvCne5hhF4cRnpVFoSHDOvT9mmn6BHwTqpzKTIozr11XL7Wuaj1zJ5NYt
 7L7SjLpi8aWsvVo3/eIMfI+eR98Yata5DGU1vuAZ6+/MwU7bSby2dRWHwgaxDYlwF5465pxT4hO
 eA4Zd1YI8wIGohy1t3a9HM7iPlqJPRpbTpDIw2WEqdBIzysjrvGBJqklnFyaYQI5KcKd5RrhdO6
 tJfNsMdogFjX223S9zDQAF+b+0cPKkQDUGATyxDMTvc1QzmC1HxXsjwRD4Q6eReogiV83htM+/W
 EMRj3n55sXLBMq2NxZ37FAI2Di7eUgwEu6vDRSmC5ie94HTXyeXQm6HDX/EZGyuwfGc04Go5TQE
 IpRVWdgq7y53prTbYu6jcBxqKhLgsrKH6tcbG1tQZXFtPsApt3TjuZoQnUCbu5YUXZTlFbLxiGS
 nxWTPd1Na/F/Z1b/ghIOaaQtZklpeqcrLeQC7MKJoVwMF2Q+vlh9LPMa1NaaEDQ/OIODjdxODXc
 qQ0cThUZLjQseWXa7ltS52e4xMI/FssQtkjnaDqCv1/LjWP6jiQUrerHELfeuSKHAIYja/jVCSe
 qJzYbrOkVQ2BQ9xa8/d+/Jy5NoZbs91jp964Q2Zf5aeZ9wg8k8s+RSG3Akt+JbFwbrvA8k0aM6F
 Eb8OlU1/nrrgqX7piHZOL3xMOZTX6VAm7I/EEuRx/guCWbxaqryX8/H2Be378acIaBw==
X-Received: by 2002:a05:6000:1869:b0:4de:e73b:d356 with SMTP id
 ffacd0b85a97d-4ea5c231625mr6081271f8f.26.1797432059012; 
 Wed, 16 Dec 2026 06:40:59 -0800 (PST)
Received: from [10.1.5.176] (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb7a0f44a1sm571994f8f.16.2026.12.16.06.40.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:40:58 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Wed, 16 Dec 2026 15:41:29 +0100
Subject: [PATCH 1/2] cmd: clk: Sort header includes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-clk-dump-display-error-v1-1-b8e6df0e7247@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sort the #include directives alphabetically.

No functional change.

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 cmd/clk.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/cmd/clk.c b/cmd/clk.c
index 3c816a41730..43be9294676 100644
--- a/cmd/clk.c
+++ b/cmd/clk.c
@@ -2,12 +2,12 @@
 /*
  * Copyright (C) 2013 Xilinx, Inc.
  */
-#include <command.h>
 #include <clk.h>
+#include <command.h>
 #include <dm.h>
+#include <dm/device-internal.h>
 #include <dm/device.h>
 #include <dm/root.h>
-#include <dm/device-internal.h>
 #include <linux/clk-provider.h>
 
 static void show_clks(struct udevice *dev, int depth, int last_flag)

-- 
2.56.1

