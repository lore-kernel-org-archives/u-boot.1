Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5D3E606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BORYJWNb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QAJ2deJd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 751AB41138;
	Thu, 17 Dec 2026 13:32:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dFIOBAaRLYFL; Thu, 17 Dec 2026 13:32:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EBA6641125
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514377;
	b=BKe5LKuQpUHun9VH945g+0f7rYwd3ym73ZrW0VpVTTrFtyicTv/Gqt2pulN5+2l1167o
	 kS9Ht48UXd/zisMSOw91JOhrdel/VsJESsEt8QuOizVvUkQm8hLql1QuQgVnfY01CGi6d
	 WsDNWqKDJoy3pdpj/++wMc+rqCpt79CN+SC4bWV0vKo6Pul/9M5gHiUUraPFoklGkZ7rY
	 Fydwy1cm9rBTg7kfCUPSjj0NWLst9RGXmZn/DYNv8Jxy2DTaix8MG0tQKUlcaFVDjpS+s
	 Mhkkt0o5ThzFZ3bURE5Pocy7axPS4ZXIQSaDIIWBMVgRkmc+TZuVuyd0G3WFN64AQaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514377;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PJP44C4YoHHbD8bnjVMmUv8OtLZaco4mb1LQGBwyY7k=;
	b=AZB9E1taJkyA9172ADa5iDEatzTf7qtRGVVuHJeuPfYXyS4Poq1sxXVACQpLqLLCXIdz
	 ZP9zu7FQPzcGJLI7hw9dLYb4/ifiNCn/Z7fhaL2oxh52Ugn+miCvhRW+JiteTxsViJyjG
	 V3JThF9aOS/W+2PukGrORRhiIV12/TfDfpDzrAT1P91aNyKiu9ekioyWqE6z7lLVqZZ8C
	 Yy6MNpwzIWiQx0WramF3TwJNQgoDjC8qFqnWuUYz/Bw9qZAkknOSD21KhB0pxnW7QHRTb
	 bu9cC1RePxtUNYB9RH+m3jIYWAEJ8KwmWBOAWp5RIUa5JiKEKFvriA/BzCGOyEFsW7w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514377;
	bh=PJP44C4YoHHbD8bnjVMmUv8OtLZaco4mb1LQGBwyY7k=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BORYJWNb9f1UoDiOLNSGnlP9/UYz94OAS2x/nPEN3oYBxiZUrj3o1dY1wQX2g2oFh
	 xA3ty7iWlaAvjEMtTz45h3/NURFfD8EY+SEiTCV4ZWtypnanZsamU4qCxJji99/l0o
	 JjSCo4/uNwBJOhiJnN1MZAuciZ+MlHoONuYy/MywFbb4zKlqWSu9IXm/vA1x6Y7zS2
	 x7HGwUQnfV8z72NWEzj7OzjLC4d383ekJ7xU/WD4jv/fqyW/7RWJmODE9S0Ftk8YLU
	 6PI5b7bW+HRIFECsbgJtrUcxnhC7VfE9hI6/KicTCWrVXvvjJX9S8oshWUc5T7wAKA
	 Uu8kZ/RyIxqxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EBA6641125;
	Thu, 17 Dec 2026 13:32:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AD68F111
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:22:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 92DD381F56
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:22:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZS0zFmLSbPt6 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:22:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E1AB0810DD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1231; helo=mail-dl1-x1231.google.com;
 envelope-from=idleassetsd@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=QAJ2deJd
Received: from mail-dl1-x1231.google.com (mail-dl1-x1231.google.com
 [IPv6:2607:f8b0:4864:20::1231])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E1AB0810DD
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:22:03 +0000 (UTC)
Received: by mail-dl1-x1231.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so618030c88.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797495722; x=1798100522;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PJP44C4YoHHbD8bnjVMmUv8OtLZaco4mb1LQGBwyY7k=;
 b=QAJ2deJdx9VZ7C4vu/wU8eFdd2Zlvnww+dD8TDf5Gz48Jgkpk4Efqu5miDDmVyCmZ4
 +qiRNDHsibzkjd1U744Ux/7uaoM2O8jkof5y9EWE5cZsURxnheeYp9lNIjdZKfpVAPk2
 Lz7Z8KFdETT+MQuq4qOxcJf9mNFakZ5sS01/XTAGoWnrbCnXRdx9Mq8l1OkxvV9CaRwT
 qSqLHfqOwJTlKWkinId2hbNxq/Go5HDslAXBdXUXtQ0ZS0iorzwLD36zOOezb7L1Gt+w
 5nQsaNADAZMmoTGRnoV99bzcLjq7/Jy7hAVYSBrcpBYKP78DO9JEAUxaBJnWjqGRWOc4
 dAIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797495722; x=1798100522;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PJP44C4YoHHbD8bnjVMmUv8OtLZaco4mb1LQGBwyY7k=;
 b=XsV31V5quCDAShEwg5hwkVBgEuUETNSDRb3kgBFuYFk1OnMtLhxQulrkVhN5zQQAQJ
 fdLXXEFqHvzKK1Fum7fg4t8gD6QEgo41/GuTudA0yoepy2Y7mSwdDiIQ/1bvuSxLm/xM
 e0uHqFPnmAXeG6wFFuyy1G83astxdzWpI8617wZZDfx5b/+M9uB9rXMYydl5djU7YuD5
 o1bMuH5EtdLTqyNktVvyf1omXagQlBTQZjwDZ/Lwlp17TPqN1wHzMTGEo3ZfT9E/VgNG
 s3SawfJCih+hBesFnUERCa7an/dbpYbVYHNaPRECJ7Pp+ynTQUjFNNNZLupIYHKRAhNZ
 DhVw==
X-Gm-Message-State: AB4q+uHO56jSvzOaHflNgotyEzP78QQGg1YoEWZXZUflbCecT27UZYac
 BoJy+U3S2N6guFMl1E4DLwobMEAXjwjAi+gHO13Wfa4Rk5hUwOGA2saohruwNr8I
X-Gm-Gg: AZFdTZflkJvhxU4BdUk5wwKileyDeV7BUjXOvLjJnz/nEpqVRiAcg4MDJkQK7YKY+iP
 FOxt9nQipBj7zjn6Hze4+jd5t9+q3/03lHMAUSK8TjLfKItQgGs1O6KfnXT17MgnMS1Dd570xVf
 bXzahjz2y57LEr6nNB6aVAXPe40oiHk/OHZmj+taGk0FKY7ZB8UPFpl3bs20dHgfWwfdvFRm+l0
 uh4AsKY8Ehd3Bv1qgmxUlSUzhQPfGH1BxprbbNw+vV3gZ3CZWhIaOFLu1icfR6aeKejb9kcin8B
 S9HBlEZ7ReQuDuLXgqsT6XnyqektODhEejii2ifVZSy8ZjrycURYaTNm4ilRoy1hauuAAll3HI3
 ZeT4qyhiC7HzxzZ187dd33FDL7C7KKsUyvYtvw5NSgIQ1MSHJ71AFuUYyFIo2y7Z4K5t/wjG1xa
 lA5o5Xg6sA6vGWUw2iIL9ciMG7k2AKnyrHdjUhiLxASjBHrZIhi/jiP/pMklgsCjiBzeqSJHqmW
 HYTs8yOyIyPi209gBKWxjGPkPpFyoTV6Edh54xpwKOTTC+YPWQh3oN1P2L8izb8faiboI5WZ39c
 PwbyQ3Gg4esUPAmq8TOTHndsLG12YqGiic0pIA==
X-Received: by 2002:a05:7300:80c2:b0:386:cef4:1ffc with SMTP id
 5a478bee46e88-38a725da9afmr1288287eec.12.1797495722243; 
 Thu, 17 Dec 2026 00:22:02 -0800 (PST)
Received: from [127.0.0.1] ([2607:f130:0:167::6ca2:8fd3])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a682d0sm19679131eec.27.2026.12.17.00.21.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 00:22:01 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
Cc: Simon Glass <sjg@chromium.org>, Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH] README: Remove stray leading space from SPDX header
Date: Thu, 17 Dec 2026 16:21:55 +0800
Message-ID: <20261217082155.4032-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 752c37698745 ("test/py: Shorten u_boot_console") accidentally
introduced a leading space before the SPDX-License-Identifier tag on
the first line of README. Remove it.

Fixes: 752c37698745 ("test/py: Shorten u_boot_console")
Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 README | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/README b/README
index 080274f28d39..b73207e7b31a 100644
--- a/README
+++ b/README
@@ -1,4 +1,4 @@
- # SPDX-License-Identifier: GPL-2.0+
+# SPDX-License-Identifier: GPL-2.0+
 #
 # (C) Copyright 2000 - 2013
 # Wolfgang Denk, DENX Software Engineering, wd@denx.de.
-- 
2.47.0
