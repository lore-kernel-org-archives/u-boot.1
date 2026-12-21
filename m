Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E72D606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QvZTdOpn
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 81F2740596;
	Mon, 21 Dec 2026 14:25:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MMKwvuScn4Pi; Mon, 21 Dec 2026 14:25:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 24D6A40575
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797863105;
	b=afpba27v3nSnMikBFohUSQfR7BjBXlA9+6LRGhuB9d+DXtQg+uBnKhbrJmyJe/6Tl5tM
	 T/Cd0sxuqLZhPM/usSD0NOI9VaRpxBS780TZQdpCQ0uqFz+Zl+pr1kfnS3/j1cJX0FYmn
	 ZLSfmPGQNXNmkB9RttsALNp0zK9hyf9v2+C2ZrmyBDBHUTcvwimBmbqgOtDVixFnAsOxk
	 9BqgUh+w+5uPIHccObkLJZD3hxcxU3W0ICpfMFrJGB5XkUbWNDX5/74D4Uszdt1S8r7DB
	 wTLeBk6nZhMqvOM/Vaj33mBh1crTiRfZ3Aoejw+wse11FamkCL+YrK2d1nb/hZ0z73w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797863105;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=V6gjdrU7nA7zpO9ne9yT6nxpgc/3a4B76tJPz3TMNtg=;
	b=VFUt7nKvKF1day05orQq0UmRM/H/6zgYy+CgIZGMjSG97wLW8jYieDQwx0v8FHkun1of
	 coT3J1NDa4q4s+0m9q9i3e3ueCp43LaXFeAvvloh53c3TZpXs/VcM8tnNpjFfOZe6I9BC
	 8V25UBoHzsWnJrwEf113xNqFf9Rsns/44GKEz/vZrTydFCWoSsIcpVPXhvMry4lP5/2Al
	 Dmo+sldRcFUFvWKCTWZpm8ntS2tgeC0ZYlBb8gqUPCk32MrQxKJ7MShzrL7NZ4dLniAVs
	 jU5dDDB0bJKkmk9TEdhTycsfpiRpshGbYZJUTHBE4Ok75hxVGIcgX00ERnsm8SAfw+w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=fail smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797863105;
	bh=V6gjdrU7nA7zpO9ne9yT6nxpgc/3a4B76tJPz3TMNtg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=QvZTdOpneURBeJQDHYRJATsI2CCUj4yDapllkpfMmDMhN2pIf114bH0te7g3hn9hl
	 2b9TX6cj+dd8WPMt0u4WeDeiISNWS6uMHxYAnNRL1MsQ7KRDCKaalXoj6wS0Rof3HT
	 go8Pi/M1zlkXhEwHIICbBqxjhq7G9oS9GW7zThOFUIhnowzhtqZlObANQaPhLaVykF
	 MEry168G6RANvL+WqtATg/sj63pxZ+VJJSK1NgQembyI+VqSnpGtIV+xQDNC6F6PZ/
	 q+Mf2CQf/+RvNEd/urD5zwyrSR8iK8ke24LVnNe3LN332Oqe74HVjPt3dv0w9xTXei
	 AeDoocOt+CSTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24D6A40575;
	Mon, 21 Dec 2026 14:25:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 983A8D3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:57:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8946E4056F
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:57:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8CEt-5pV6GS6 for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 11:57:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7E1E24054B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=wangyang25@otcaix.iscas.ac.cn;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp4.osuosl.org;
 spf=fail smtp.mailfrom=otcaix.iscas.ac.cn
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7E1E24054B
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:57:32 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 54B27847DF; Mon, 21 Dec 2026 12:57:30 +0100 (CET)
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 64A838056B
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 12:57:27 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=wangyang25@otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-03 (Coremail) with SMTP id rQCowACHE18dFClrRvqSAA--.1435S4;
 Mon, 21 Dec 2026 19:57:22 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: u-boot@lists.denx.de
Cc: rick@andestech.com, ycliang@andestech.com
Subject: [PATCH] riscv: andes: declare "t1" clobber in {i,d}cache_status()
Date: Mon, 21 Dec 2026 19:57:22 +0800
Message-ID: <179785424226.688048.15066412820960874764@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowACHE18dFClrRvqSAA--.1435S4
X-Coremail-Antispam: 1UD129KBjvdXoWrtryxWrW8Cw18Gw4rGw4DJwb_yoW3CFg_Wa
 1xK34DtrZxt3W8CFyDZa4rWw1UA340vFZ8t3y7XwnFk3y7ZF1xJ3y2vF1fWF45CFnIgan7
 t34xtrW8Jr4jgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUIcSsGvfJTRUUUbqAYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
 6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
 IE14v26r15M28IrcIa0xkI8VCY1x0267AKxVWUCVW8JwA2ocxC64kIII0Yj41l84x0c7CE
 w4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6x
 kF7I0E14v26r4j6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE
 c7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62
 kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2
 z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4
 vE14v_Gw4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
 67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MI
 IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E
 14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr
 0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxU
 gq-5UUUUU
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In arch/riscv/cpu/andes/cache.c, both icache_status() (lines 100-106) and
dcache_status() (lines 117-123) execute `csrr t1, %1` without listing "t1"
in the clobber list. Add "t1" to both inline asm statements so the
compiler does not keep live values in t1 across them.

Full U-Boot board build was not run locally.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/riscv/cpu/andes/cache.c b/arch/riscv/cpu/andes/cache.c
--- a/arch/riscv/cpu/andes/cache.c
+++ b/arch/riscv/cpu/andes/cache.c
@@ -102,7 +102,7 @@
 		"andi %0, t1, 0x01\n\t"
 		: "=r" (ret)
 		: "i"(CSR_MCACHE_CTL)
-		: "memory"
+		: "t1", "memory"
 	);
 #endif
 
@@ -119,7 +119,7 @@
 		"andi %0, t1, 0x02\n\t"
 		: "=r" (ret)
 		: "i" (CSR_MCACHE_CTL)
-		: "memory"
+		: "t1", "memory"
 	);
 #endif
 

