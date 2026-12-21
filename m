Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D128606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:25:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QN9AjSlR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A63A0405B7;
	Mon, 21 Dec 2026 14:25:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DM9aLef7UXTZ; Mon, 21 Dec 2026 14:25:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BC9DB405A6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797863108;
	b=BXqUyZv9KGaAkMAlskbzb7DsvaSHnBDGU6gXJS8HBOkJdxYXy4k5ubCrmbr/WKyOQ9Ea
	 fusBS/bpLmUIqC0jw6GOfl+sw+bG9L7tR4P2N193ykXh3SAg4uvAexA3r6/ESl+ZGWCTx
	 yq/CzJiZ3c9zL2gYfOekOyAQpkPQpV1U66sfzA0et1tNvhc7PhPaU7qqj6o2hcp5YVPbk
	 dMgt3cQdLg0cL8e2H1h8u3Mx7wGUHDLKy6Yw76wSWFka80dwsnoKRkmQxQX9lS8Fqb1RF
	 kPEZc59xK6hq/yc0vvHrINN1LHKcRtwWXwd/8yo5nWv7nBGp5fOO7Z4voUW8zS+qRyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797863108;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DXDsNBecWG5NVlIiCf91siUNzspVC/prLwO7gnd21SU=;
	b=DNY11b6OiiyFt/ojN8THuAYlGsx5SmOKegBFp2QfCFtEj/m2FcSPuJ+gBHh9qgCqElqU
	 wAnoNzx5zGGbmvPSgT5WVFPzDGkIDgcFcX4kNgkSSRaT67WMr9Gmbn/7UMZ3Rj4UTlNuS
	 MSBNA2o63HzjPsv035BcluAnzt4BCOYXJlIXWxXVcKfRDX3tkSriiBtipyZ+xS0OOdWH+
	 QNN9wxdCURNGWhlVJt8+ZCEtRQt80ocMcWjXylh+I55NsU8DTVCfvJMj+wC5ex79Fszj5
	 1CTfAIISJQogLEU7p7CBMc/6+PpEfbXWb4vureq1E8NTIyz5kfkAKxDW0/hvptu80ZQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797863108;
	bh=DXDsNBecWG5NVlIiCf91siUNzspVC/prLwO7gnd21SU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=QN9AjSlRedQkqDSZTCmEPidXPORwG9uQbL46OQfP7RSZZhI9ash8mVjgfGHRQ3H8M
	 PfllCQVPXiy3pCjpJ9YZN2k1lYRasG9KaQCi2EaoE6W3ER8GEmCORtagziaEIM7Ffi
	 WeOkwQK/eCToO2LciAc7BQRXzDRZamecehsqySNjTzqCqHFX3bMz1fU/sLYIyu8IdG
	 ukdJ9v1M+sILx9zhhhgVU3LaCHTKacbK+3H6qVUfXHLY/kXStm1wQs1PpS40y549LB
	 DJla7lhzB2xAdYK9QqnqmCwkNVVUvYsXiQvlwmSLg5359NOTEPFXuxcg7+0dz9jAKL
	 PfaESEPiXKFYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BC9DB405A6;
	Mon, 21 Dec 2026 14:25:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BC1AED3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:57:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A205180AE7
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:57:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nH_ZWftTVi2H for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 11:57:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 23DDA80AB5
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=wangyang25@otcaix.iscas.ac.cn; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp1.osuosl.org;
 spf=fail smtp.mailfrom=otcaix.iscas.ac.cn
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 23DDA80AB5
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:57:33 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id BAB3A8056B; Mon, 21 Dec 2026 12:57:31 +0100 (CET)
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 2495D83EF9
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 12:57:28 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=wangyang25@otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-03 (Coremail) with SMTP id rQCowACHE18dFClrRvqSAA--.1435S5;
 Mon, 21 Dec 2026 19:57:24 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: u-boot@lists.denx.de
Cc: rick@andestech.com, ycliang@andestech.com
Subject: [PATCH] riscv: cache: declare "a0" clobber in do_cbo_*()
Date: Mon, 21 Dec 2026 19:57:24 +0800
Message-ID: <179785424430.688048.7486743906860609586@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowACHE18dFClrRvqSAA--.1435S5
X-Coremail-Antispam: 1UD129KBjvdXoWrZw48Gr1fZry7AF4ftFW8WFg_yoWDZrc_ZF
 4fCFn8GF93XF4xXanxZr4Fkr10va4Fkr9YqF1xJr42yw13ZrsrG3yY9343GF1rZw4fuF4f
 Wry7JFW3C3WxAjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbqAYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Xr0_Wr1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
 IE14v26r1rM28IrcIa0xkI8VCY1x0267AKxVWUCVW8JwA2ocxC64kIII0Yj41l84x0c7CE
 w4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r4j6ryUM28EF7xvwVC0I7IYx2IY6x
 kF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE
 c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
 kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2
 z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4
 vE14v_Gw4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
 67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MI
 IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I0E
 14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr
 0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxU
 gvPSUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-Mailman-Approved-At: Mon, 21 Dec 2026 14:24:59 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_FAIL,
	SPF_HELO_NONE autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In arch/riscv/lib/cache.c (lines 29-45), do_cbo_clean(), do_cbo_flush(),
and do_cbo_inval() write `a0` via `add a0, %0, zero` without listing "a0"
in the clobber list. Add "a0" to all three inline asm statements.

Full U-Boot build was not run locally.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/riscv/lib/cache.c b/arch/riscv/lib/cache.c
--- a/arch/riscv/lib/cache.c
+++ b/arch/riscv/lib/cache.c
@@ -29,19 +29,19 @@
 static inline void do_cbo_clean(unsigned long base)
 {
 	asm volatile ("add a0, %0, zero\n" CBO_CLEAN(%0) ::
-		      "r"(base) : "memory");
+		      "r"(base) : "a0", "memory");
 }
 
 static inline void do_cbo_flush(unsigned long base)
 {
 	asm volatile ("add a0, %0, zero\n" CBO_FLUSH(%0) ::
-		      "r"(base) : "memory");
+		      "r"(base) : "a0", "memory");
 }
 
 static inline void do_cbo_inval(unsigned long base)
 {
 	asm volatile ("add a0, %0, zero\n" CBO_INVAL(%0) ::
-		      "r"(base) : "memory");
+		      "r"(base) : "a0", "memory");
 }
 
 static void cbo_op(int op_type, unsigned long start,

