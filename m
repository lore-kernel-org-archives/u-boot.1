Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE221606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 09:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CgpJ8Dbt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTxkvpHi
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 263AE80DB9;
	Sun, 13 Dec 2026 09:22:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7ZCc_oqeuF8v; Sun, 13 Dec 2026 09:22:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7E98F80E1A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797153765;
	b=f8SMqECwbSpKfwfkb5yIEEpeaLw0nF8NaiGr0tdig1yCwfWEa+S7GnsDuCI/azR4TNzj
	 v7n5YEbTrsxHgct/CwmLYRrgfKrvQnCynJX7K4qJ1zdO7FQQnXH6xhlUmPOcP8x3Lb0pu
	 Mikskn6bX3u0XF2CcK2y3B0sfYMyc+L0fqWenvYP3/+FIgwZVK1glwbDu2mbqNT5E3zik
	 dIb1ZYdqyH/oPfwggSb2L9WBHEY/LHCi2kxJkRsJcyVrcjb9RKj6C+SOWqTKW/bOECJgU
	 aiCLBH5xwpIcpA4kl4TBDkEzcFIDfMsJZMfn6n6TvjSAnb0/UC2w3wUWCSfpw9zR/fQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797153765;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sLelAh1njBfn5wahDlLyOsxbxtHX/ELlpfJZk2te/Ms=;
	b=Btmw+qvxdTRFWJ3ldWMamKmpdnJ16H30jnBJ5XB91inNiYDs+LVMjrxK4YntOq3n1FPQ
	 ZPh0NqDbeG4jaP0hhfpL1WWDcDkCenzoyfxpa+zQY/VoNo+iqcBcJaTnP35ZE1jZ2uh5q
	 XNISZXkuiqOF1g8Z7GCa630p9tIvXu8mUP2MiCv8xSfRb/4A4IKx2Xa+hOvEcdwEQw+1y
	 YzjXsdXIOgCWqRD8N0TzymjSiDin3NJ2B+6lavtmnBNd8zAtpz+DJ0fal4aPMb+SQv4Hd
	 jGERsqKa+KdnYnUQq/SQKLtng9wjFg4sxQVC31qPjl+fg2PUwfznodejQVMmR0smiqg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTxkvpHi;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797153765;
	bh=sLelAh1njBfn5wahDlLyOsxbxtHX/ELlpfJZk2te/Ms=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=CgpJ8Dbty9SDOLZCGGfv0dn486ney52xIIKFFitGAwJfLVJV9i6srY614H8FwqRPp
	 XyMEVWWeJBVvpBOiJqWXb1dwkHm78tvTy1+13LClWIRbS07ONKKPoLXhqIhuFpDTDz
	 Qgz7e4okihK55j+3oos27b4BQC6RAnLovg6o2I/6Bvv7vybhtKuDYp2ZJgYPIVsbtZ
	 2tX1ahZTiH3q2e67zaueG8MwTkhJudRkCAZdMPD/vFW71L/XzUPXJNy+RuNiIls9xf
	 uHHbJeBJxdPfnczW/rH3IyPeUhtTZqiUB3sYoxYhrkpIt8C3BbfI6u+H0VlLl680ZP
	 kA0vRbA2EBatw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E98F80E1A;
	Sun, 13 Dec 2026 09:22:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7510F92E
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 09:22:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 673D580E1A
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 09:22:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LgSdamZ0NtNx for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 09:22:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8476280D4F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12b; helo=mail-lf1-x12b.google.com;
 envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JTxkvpHi
Received: from mail-lf1-x12b.google.com (mail-lf1-x12b.google.com
 [IPv6:2a00:1450:4864:20::12b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8476280D4F
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 09:22:43 +0000 (UTC)
Received: by mail-lf1-x12b.google.com with SMTP id
 2adb3069b0e04-5c3a79f3793so1686983e87.3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 01:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797153761; x=1797758561;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sLelAh1njBfn5wahDlLyOsxbxtHX/ELlpfJZk2te/Ms=;
 b=JTxkvpHiMjRTWocL6ysY35oRqDZCy5CKvBm464U45BSX8CNosa/MFb21ntws0SlqM8
 DrJdgz2xPlhiR2/OR6jT+SYDJdV3glHw1CFKTOTS1ggz3MWyrXeEouCpTCQtREHBgf9N
 Nt7LKMXWkdlksGrYR5osmoMigT/a/KpNNhqDJLEcJKDlskV2K4JCS4UFdCiyus0VszTL
 QLodVV2Vw+LgNhluQEZMQ3/3NpWZMHEArmcXyIsgUWHXOWuiv+dR3zhMW+7/9TKSf9/P
 Fmex2xa/fQPpNqSVUyuSKQJX3W80Q1HkD0/wAR7OrsMaahYtnpzwUTyBsIDGfq78UFBf
 nc+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797153761; x=1797758561;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sLelAh1njBfn5wahDlLyOsxbxtHX/ELlpfJZk2te/Ms=;
 b=kBCUQoZ/3w4ix8fZeXOg11gEAuDeEloBwB4OSJJgftNlz+C+snIx0hBaXpW14Xg1HR
 HmmrO9Eg4gE9NRO3y27rAzXNWSchFCIpdvQSqgUWqj3e0nDv+sTjD5hRQ4uZDScQvbl3
 pI4zO5RsQ7vAZ4gJima3cBRu1bLIU/4ZvIHQHnwKTHfJ7PDCQ2RRokHbZQ8Qx+v38gwK
 efZqPWy1Iz3EMWh5cGVvgE1evoM4mNjnj0Li8G1DiRjree29QUY0orBBNlIomHenbmVq
 j5u+7x9VOM9OHbTlWl9uKSaNQf9mZxk6fkA1HlkfBKDIooufAUEeD/0E5Haiz8Pgsamc
 vTtg==
X-Gm-Message-State: AB4q+uHmgtoJ+kPxK1CNFKnWQK+rRrs6vZ/G0C/IfYTpPW9qC7n4C40O
 zdxFRIs8/yUSVOEAKL09SOE1nQrd3uj6ZYVpntsjX37v22KzjmsoYPeB
X-Gm-Gg: AZFdTZfs9Rg4gqk/IbsQNK+uW4n27m5kjxy87K2HD94lFuCL0wtVOjLPVNcnS9hfXOq
 mYN7QMJxrud3KHlyCoYUKiTBoM0kq799a64IvawLA1zo8G/MleqAq8JqMnIAyVZ82GapEVVr5Fz
 1zfGSoI5O8qlmxR378PZQEJKtNjMyJ5f/J11tyC3x2uk9KcLhGQoabhUCaPnUw3x1ISSz5QPRvr
 XTlMG43muFyyi7MCzYOBCwhF82CaXP53Ck7aNU/s6VZaWV4rkGwzchQa2hrYdRzemIDBi9ez51i
 zBWwRCDEFJFnIqfQZuM5zTDcexqhpCG/YIDEeK3HjYuzR1+ipo/FBUvpVAdwbIgsCGWuZJGuBsY
 DomV4typHBO2ZOXC+IBkxIrJUFtHtvTfldkJelS/1meNNzEUpMzUkQAUy6cg0E9IPLnuNdM0KhI
 U+UTP3IDObH7k3n/7KDihblNrSVTUs40xECQ/D+B4LYZVcIEBDbSwu11xmgfbpD8wJL50aQMxwQ
 GZLBL6okRsvpVIYNunu88yikcjf3ldU5PKxwG0bGDwNmyWSX5Uwy1R4/rDYcAyMSzmb60rdRD8U
 PrzuIPW9fMTrZphrJCL9fD8VkABtt/KHEKJxSwqXtjuMrmXZT8MhjdOoaiBU7BZ9/TQk10dEhae
 zhih31meo3w==
X-Received: by 2002:a05:6512:340e:b0:5c3:9a01:a2ee with SMTP id
 2adb3069b0e04-5c51609cf97mr721249e87.38.1797153760886; 
 Sun, 13 Dec 2026 01:22:40 -0800 (PST)
Received: from xeon ([188.163.112.69]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaa3adsm570060e87.44.2026.12.13.01.22.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 01:22:38 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Tom Rini <trini@konsulko.com>, David Lechner <dlechner@baylibre.com>,
 Randolph Sapp <rs@ti.com>, Carlo Caione <ccaione@baylibre.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Svyatoslav Ryhel <clamor95@gmail.com>
Cc: u-boot@lists.u-boot-project.org
Subject: [PATCH v1] boot: fdt: Handle already reserved memory in
 boot_fdt_handle_region()
Date: Sun, 13 Dec 2026 11:22:09 +0200
Message-ID: <20261213092209.113995-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This fixes the same issue described in commit 5a6aa7d59133 ("boot: fdt:
Handle already reserved memory in boot_fdt_reserve_region()"), with the
only difference being that boot_fdt_reserve_region() returns void and
therefore does not block the further boot process. However, error messages
still remain.

Fixes: 623f6c5b6ab7 ("boot: image-fdt: free old dtb reservations")
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 boot/image-fdt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/boot/image-fdt.c b/boot/image-fdt.c
index b2065404a55..439b658d8c5 100644
--- a/boot/image-fdt.c
+++ b/boot/image-fdt.c
@@ -112,7 +112,7 @@ static void boot_fdt_handle_region(u64 addr, u64 size, u32 flags, bool free)
 		ret = lmb_alloc_mem(LMB_MEM_ALLOC_ADDR, 0, &rsv_addr, size,
 				    flags);
 
-	if (!ret || ret == -EFAULT) {
+	if (!ret || ret == -EFAULT || ret == -EEXIST) {
 		debug("   %s fdt memory region%s: addr=%llx size=%llx flags=%x ret=%ld\n",
 		      free ? "free" : "reserve", ret ? " failed" : "",
 		      (unsigned long long)addr, (unsigned long long)size, flags, ret);
-- 
2.53.0

