Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D0A606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nkHT88fu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4195840538;
	Mon, 21 Dec 2026 14:25:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qi2cPn-m5HUd; Mon, 21 Dec 2026 14:25:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 292C940560
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797863103;
	b=JuMQZl2GwR8YxVRn+YlNJnX/wqnyeIwt7LR4pTrGTImbAcQQtBgzofdH8rVMJauh/b2J
	 jMGIfjve2r/4WzLfk/qJ5b4bz/h3hVzOtmg8k0wbjVE5aww7dyJ+iYvKJqd6uMvik0WZk
	 H7QoYpuYwXMAOaiAmGjdp+N52ZplMA7HKoeiCOXSLERv9GFqgLNQt1LDzDbghvtG3XlTj
	 1FszI6Wkohju+prG6vONiDn7nTvbqbNU2CLo7OPwigV38GhVBbEUu5zq8yr++++d2hl7E
	 DXF8nkfmoNNEygiWWytK+kDfOaDMAu5R1TJj3EUQS7P0RICKS/E0u/CQdkWT+EsE0xA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797863103;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=apQWxJ72mQaiIcClp3xw96Z7spNMwy9+MCPYxQW/2NU=;
	b=saAS2A0qLyI8rS+Ji8zPweYmQevCww8TvL1rVtPhrf6SKq1252zfbze/IQ4umZYztI4n
	 MyEw24xD+lA6kS27+JjYKPBKLjPpM8LynfSXTGz9O5+HspxvXyCK0VwqZF1tfS1YKVvnU
	 CIjHwhndAaTOfzbZ97jGYGayEYzWhjvgtQiNKI0A3J4fUApi4gYE7EE+Nzwl863dfvnW4
	 hO9a6KxMqTs1wZfJejFJ1+wQ5LCVO4sqVUcAQfP9sD7WyqOxfHK95kDCOdMkwJrmG6xD6
	 srUGR3qEmDluVmz/st7DzAb795ok+ufIlrbiyBjkikM+g9+BmUHXgoCbRJJvW8nCIeA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797863103;
	bh=apQWxJ72mQaiIcClp3xw96Z7spNMwy9+MCPYxQW/2NU=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=nkHT88fuleOek7/ONY6yZlIsIBlFdXyFxZosZvNLS2cpi/vsIL+PbwJZ1zgDzHD5e
	 /woILdChzqIVfH43am4583wMKJFd6ntar3W7d6+OKDTexBIqD3U0E4mkq7R0YKtA5b
	 Ba5WqpieRheLjPxUBdS8CYY00eNs8Q6PFx+HxbvSDmkXVpnT8OMaU4o1r+pSvkNxOC
	 4cfmZjdE7R/e4NdmWh++ZQUzt9iHH/IRb+3Il8sOeiszY5NUCyMol2f5dWRvP7iNvn
	 uhY4rhldDaM7mRS+CNyoBwAaBgINuEgHwRTfMN5cm1i2Kcui1GwnjGxOClp9Fvi0EN
	 6Npubt0XZsQog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 292C940560;
	Mon, 21 Dec 2026 14:25:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 175D1330
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:50:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F01B860674
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:50:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dZubWgv-eZ4A for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 11:50:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 329A860629
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=wangyang25@otcaix.iscas.ac.cn;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp3.osuosl.org;
 spf=fail smtp.mailfrom=otcaix.iscas.ac.cn
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 329A860629
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:50:19 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id A81BB847DD; Mon, 21 Dec 2026 12:50:16 +0100 (CET)
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 921D78056B
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 12:50:11 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=wangyang25@otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-03 (Coremail) with SMTP id rQCowADHU19nEilrw+OSAA--.5973S5;
 Mon, 21 Dec 2026 19:50:06 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: u-boot@lists.denx.de
Subject: [PATCH] powerpc: add "memory" clobber to MMIO helpers in io.h
Date: Mon, 21 Dec 2026 11:33:28 -0000
Message-ID: <179785280886.659214.14119953994309310702@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowADHU19nEilrw+OSAA--.5973S5
X-Coremail-Antispam: 1UD129KBjvJXoWxCw4kZF15GrWkZrWxWFW8Crg_yoW5Ww18pr
 WDK397Ka1vkrn7Jr97Kr4rXFyfKF17GrykXF9xur4qkF1DZr18Aryjyw1qyr4UXF1rZa1j
 vFZxCryrWFs3XF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUPSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28CjxkF
 64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
 CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E87Iv
 6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
 AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0E
 x4A2jsIE14v26F4j6r4UJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4
 AK67AK6r4kMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8C
 rVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUJVWUXw
 CIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x02
 67AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr
 1j6F4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI43ZEXa7I
 U5K2MUUUUUU==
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ordered PowerPC in_*() and out_*() MMIO helpers in
arch/powerpc/include/asm/io.h execute sync/twi/isync but omit "memory"
from their inline assembly clobber lists (unlike Linux's
arch/powerpc/include/asm/io.h). Add "memory" to all ten helpers so the
compiler cannot reorder unrelated memory accesses across MMIO barriers.

Not build- or runtime-tested on PowerPC hardware (verified patch context
against current main).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/powerpc/include/asm/io.h b/arch/powerpc/include/asm/io.h
--- a/arch/powerpc/include/asm/io.h
+++ b/arch/powerpc/include/asm/io.h
@@ -183,7 +183,7 @@
 	__asm__ __volatile__(
 		"sync; lbz%U1%X1 %0,%1;\n"
 		"twi 0,%0,0;\n"
-		"isync" : "=r" (ret) : "m" (*addr));
+		"isync" : "=r" (ret) : "m" (*addr) : "memory");
 	return ret;
 }
 
@@ -192,7 +192,7 @@
 	__asm__ __volatile__("sync;\n"
 			     "stb%U0%X0 %1,%0;\n"
 			     : "=m" (*addr)
-			     : "r" (val));
+			     : "r" (val) : "memory");
 }
 
 static inline u16 in_le16(const volatile unsigned short __iomem *addr)
@@ -202,7 +202,7 @@
 	__asm__ __volatile__("sync; lhbrx %0,0,%1;\n"
 			     "twi 0,%0,0;\n"
 			     "isync" : "=r" (ret) :
-			      "r" (addr), "m" (*addr));
+			      "r" (addr), "m" (*addr) : "memory");
 	return ret;
 }
 
@@ -212,19 +212,19 @@
 
 	__asm__ __volatile__("sync; lhz%U1%X1 %0,%1;\n"
 			     "twi 0,%0,0;\n"
-			     "isync" : "=r" (ret) : "m" (*addr));
+			     "isync" : "=r" (ret) : "m" (*addr) : "memory");
 	return ret;
 }
 
 static inline void out_le16(volatile unsigned short __iomem *addr, u16 val)
 {
 	__asm__ __volatile__("sync; sthbrx %1,0,%2" : "=m" (*addr) :
-			      "r" (val), "r" (addr));
+			      "r" (val), "r" (addr) : "memory");
 }
 
 static inline void out_be16(volatile unsigned short __iomem *addr, u16 val)
 {
-	__asm__ __volatile__("sync; sth%U0%X0 %1,%0" : "=m" (*addr) : "r" (val));
+	__asm__ __volatile__("sync; sth%U0%X0 %1,%0" : "=m" (*addr) : "r" (val) : "memory");
 }
 
 static inline u32 in_le32(const volatile unsigned __iomem *addr)
@@ -234,7 +234,7 @@
 	__asm__ __volatile__("sync; lwbrx %0,0,%1;\n"
 			     "twi 0,%0,0;\n"
 			     "isync" : "=r" (ret) :
-			     "r" (addr), "m" (*addr));
+			     "r" (addr), "m" (*addr) : "memory");
 	return ret;
 }
 
@@ -244,19 +244,19 @@
 
 	__asm__ __volatile__("sync; lwz%U1%X1 %0,%1;\n"
 			     "twi 0,%0,0;\n"
-			     "isync" : "=r" (ret) : "m" (*addr));
+			     "isync" : "=r" (ret) : "m" (*addr) : "memory");
 	return ret;
 }
 
 static inline void out_le32(volatile unsigned __iomem *addr, u32 val)
 {
 	__asm__ __volatile__("sync; stwbrx %1,0,%2" : "=m" (*addr) :
-			     "r" (val), "r" (addr));
+			     "r" (val), "r" (addr) : "memory");
 }
 
 static inline void out_be32(volatile unsigned __iomem *addr, u32 val)
 {
-	__asm__ __volatile__("sync; stw%U0%X0 %1,%0" : "=m" (*addr) : "r" (val));
+	__asm__ __volatile__("sync; stw%U0%X0 %1,%0" : "=m" (*addr) : "r" (val) : "memory");
 }
 
 /* Clear and set bits in one shot. These macros can be used to clear and

