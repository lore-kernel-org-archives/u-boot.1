Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB47606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 05:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=O3pHx9k4;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=OGMoAKo9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CB64E4064F;
	Tue, 22 Dec 2026 05:58:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B6uiloc26X2u; Tue, 22 Dec 2026 05:58:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7CF5940576
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797919119;
	b=bFMaMbvnfqu/MobGTelbDiXyl9P/ZH529fmPb9I3dbFCzxruiCV9KvNcYqDf7dAQyylA
	 k59GxHIAlPbB+oawB63KVTMJDDRvl58jLg8jUGusTMRutIS46+8bWsqWTeY6LPITOmYQy
	 uMjucTbXY8JRDjbgBttvuT9EOcpROqj+diFak/oNWOFGvNzHDFZ4K7QIhXOKsIPKxA4e8
	 wAqixYOErpKLJtUp3LtFc+EZsoMujawcPLf1hf90rUcFjCd0lguXJO6u1QmvFsGGTMFLt
	 /222KXV4bgT3RJmXPxdc9IBEDiYX2iLyKuoB78atiZz2AeMRV85UkKRdEEA//NON5vQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797919119;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rUNfkm5mAmBAiQ7kp+IsAVDTUxp/L4LOmfPUW305E80=;
	b=a32jQCU4qm47/sVCIxMJvCOI3oHLDfRnwwW9QtkmWwiPmExjwKsbdGKnQWPwKAdNi82W
	 09hB8777AnTCpvS+UC2/PAZll+HRwRa3bDwprFAh3GqijztZo9udkdEbp7aPPp/nc59ui
	 /1UEgfaTl3fvcI/lT81368aq6Yop9gdHk0IpYqf4VbdZP/kAVzymblKiXR8jvfQnIXQ4h
	 1z++1y1bhnD+b75Hhaj9Xd//1vqFx3e/FdN1rVKf5C3vzoCWGkrwYH0E89JDf0w7cy9qV
	 UiwQ5prDd1sY1efw6NnElv1lvt1LZ3Heo8VeyVcg+UxgLlfWsR4lYhEvEDG5ROuErrw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797919119;
	bh=rUNfkm5mAmBAiQ7kp+IsAVDTUxp/L4LOmfPUW305E80=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=O3pHx9k4Jtphj6N3R5uarcTbUse9dHyCmdI4+9eIJKV4/xufLokQD5fgcsGxHApDg
	 OrkVGR8AIiurO+wd+ahP7bUCjkA7nwW8N3j0W+LU2F68bmzC2lMkDgQRrPIk1BDuRi
	 FA5RXXe3wMZy8eEDtfdiHBf0T4sZLpXNRU/MDJK5EdYdrf0TC/w67PUPHI9YJsZlbz
	 nW/Oe4cTCJjd4jTHHK6pkihfZTpzU9xrKQAQLOLhZ+HLjM6A29hyub80SFUE/UYENq
	 bP+KJZGobL25wCqxkmcFoSs664YD8pA3jA3lMc8sF/X8ztWDarMXlMFI4H3H1TrkuV
	 wG9VPuH6NFh0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7CF5940576;
	Tue, 22 Dec 2026 05:58:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 140013DB
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 02:20:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E54F7606BF
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 02:20:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1F6Tfv0tGdyP for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 02:20:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E670F60669
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=54.254.200.92
Received-SPF: Pass (sender SPF authorized) identity=helo;
 client-ip=54.254.200.92; helo=smtpbgsg1.qq.com;
 envelope-from=goumin@linux.spacemit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=linux.spacemit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com
 header.a=rsa-sha256 header.s=mxsw2412 header.b=OGMoAKo9
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E670F60669
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 02:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1797905827;
 bh=rUNfkm5mAmBAiQ7kp+IsAVDTUxp/L4LOmfPUW305E80=;
 h=From:To:Subject:Date:Message-ID:MIME-Version;
 b=OGMoAKo9sMtf2ZyDTGwI2zygL9yeheOZYQ7zc89HVci9w56wPj4vnv5rMVPCqKyfG
 r4Ahywltd8pjKa5mUufV4QUqJMXX/NEUTQ4AfV2ays86V/NsPvh0djtsKgQ3yACZcm
 PvbCBEI3YkaZPnOom2aDkG9A5ZtKSaU1FEjh+ty4=
X-QQ-mid: esmtpgz11t1797905820taa3bf4f1
X-QQ-Originating-IP: 2awbORYwDkR8Iu14wWbgUg1k8L9au1JM3qa03uGvA+0=
Received: from work.tailfc8e48.ts.net ( [8.209.212.3])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Tue, 22 Dec 2026 10:16:56 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 11572207739283442902
EX-QQ-RecipientCnt: 11
From: Gou Min <goumin@linux.spacemit.com>
To: u-boot@lists.u-boot-project.org, Tim Ouyang <tim609@andestech.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>
Cc: Yao Zi <me@ziyao.cc>, Anup Patel <anup@brainfault.org>,
 Bin Meng <bmeng.cn@gmail.com>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Chunyan Zhang <zhang.lyra@gmail.com>, Gou Min <goumin@linux.spacemit.com>
Subject: [PATCH] riscv: reserve whole cache lines for coherent DMA
Date: Tue, 22 Dec 2026 10:16:56 +0800
Message-ID: <E28E24CD48480152+20261222021656.3122380-1-goumin@linux.spacemit.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz4b-0
X-QQ-XMAILINFO: MZRLa4oz4SeNSgVDLnJUzGZgnecBwxIYG5/tRrgmUyXu1ow1Jq9bHNXp
 TuPlckeLKmXRMnD311KToICB1p7+e40pHKmNyFn1HTVxMURpIiTOfCjVVJ0VrxSPAUvmd6A
 SJeuZvF3bfygApJAU+dYqM2BUGBCSwaCL/Pizpqn+eP8C6eNSaWM4tVl1RbBXz+UMiVhERe
 ZNgRJHybLGMeYMHiWr001FhZyK0Cnx4Ejrhac9QjA2BtPG9vZTbU1OyL0EhBD+PI1C9Opt3
 CoPX5fSE6FuKemFBypGhaaMZp83pZH+verusjjH1kDY9tsEnOrl7xreJUazJPfkuFIgFVJg
 bTvLv/51v8UFYIOnExLiGA1xf/Ng4w35JnFn7p1UkWDAz2E3II38j44pHGTVNUqTeZAtRDv
 Y3fgl5nAnCaxoGUOfvufBcOEOJgaS1DanZbpMV3cE/QXmo/3c6uvUKvfgIsKffwgbqM+xp8
 4c1pboTJ5+HInKH8Cu6awavqsSipKuRUSPByfV8x3WBaDHexs1/yjLhGG8v2Tq473Q/BcC6
 91yCfo+YwdzBjmia0AWB8F3BJR9x58b8DPnxdeybpNL4jKDZ1ZstCYUTtusWfDanbD/DxF7
 m+jQ+6IWNOlui1ohFpSLC8j7uAaCnVDUIqmS5XVcvOo4gqGiKWTiXUB0UPv3t7k8/E6sC9n
 aj1ZXBf1rGyA6S0AaYedH397IDxGJP6rE5h6NhsMzKYnGTYgkLRfunD67j6XdgM5w6vDNoz
 R+T62AVBNp9zoqbHBTIzjGdsQnPMH1L4m8BB8b02qC8qnyT3gSTy1HBlI73lvSyqpSPjZbZ
 G6h9lTHJsH0r03xnLsxJmii381vckC7F91hBeD15LjzmRSX2zLcz1yAg9iA2uGHXTX6JLM6
 wpi44RoLEDqfyT/uRLITA5IBSotoC6WSLZyUaItZYAw1s3hAXH9YogfcQXDnkqZKonB8YeC
 VaRcv6ouSYzhwejeDJxctFwqxh8tXyMk92jRGI2wKTDZfHVBEAiv8jalBXPhLh3jPS8ltCi
 FonAcanAsmarIKDtt0I9XVcxQhDoumveYYvQlVdjoQ+2XPwlU83oMtJ0uA1t5HmAsxEC6Zy
 XGARiweicSU
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0
X-Mailman-Approved-At: Tue, 22 Dec 2026 05:58:32 +0000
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

Aligning only the start of a coherent DMA buffer can leave its final
cache line shared with the next heap allocation. When drivers allocate
small structures such as DWC3 gadget control requests or EP0 TRBs and
dma_map_single()/dma_unmap_single() round the length up to
ARCH_DMA_MINALIGN for cache maintenance, invalidating that line can
corrupt unrelated adjacent memory.

Match arm, sandbox and nios2 by using malloc_cache_aligned() to round
the allocation size up to whole cache lines. Reject lengths that would
wrap on alignment and clear the DMA handle on failure. Include
<limits.h> explicitly for SIZE_MAX.

Fixes: 70b8562dcf03 ("riscv: Add asm/dma-mapping.h for DMA mappings")
Signed-off-by: Gou Min <goumin@linux.spacemit.com>
---
Tested:
- Build verified with zero warnings on spacemit_k3_defconfig,
  spacemit_k1_defconfig, and qemu-riscv64_defconfig against
  u-boot/next (05e298ee342), plus host UBSan allocation checks
  (cache-line rounding and SIZE_MAX wrap rejection).
- RAM-booted cleanly to the U-Boot prompt on SpacemiT K3 Pico-ITX
  (Zicbom, 64-byte cache-line / CBOM block size).
- Verified on SpacemiT K3 Pico-ITX with an out-of-tree runtime test
  calling dma_alloc_coherent() and dma_map_single()/
  dma_unmap_single() (DMA_FROM_DEVICE): reproduced adjacent heap
  corruption before the patch (len=8/16/32 reverted to stale DRAM
  contents) and confirmed zero overlap and intact adjacent
  allocations (len=8/16/32/65) with SIZE_MAX wrap rejection after
  the patch.
 arch/riscv/include/asm/dma-mapping.h | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/include/asm/dma-mapping.h b/arch/riscv/include/asm/dma-mapping.h
index d0cc5d7c775..5aa75258693 100644
--- a/arch/riscv/include/asm/dma-mapping.h
+++ b/arch/riscv/include/asm/dma-mapping.h
@@ -9,15 +9,21 @@
 #ifndef __ASM_RISCV_DMA_MAPPING_H
 #define __ASM_RISCV_DMA_MAPPING_H
 
+#include <limits.h>
 #include <linux/types.h>
 #include <asm/cache.h>
 #include <cpu_func.h>
 #include <linux/dma-direction.h>
-#include <malloc.h>
+#include <memalign.h>
 
 static inline void *dma_alloc_coherent(size_t len, unsigned long *handle)
 {
-	*handle = (unsigned long)memalign(ARCH_DMA_MINALIGN, len);
+	if (len > SIZE_MAX - (ARCH_DMA_MINALIGN - 1)) {
+		*handle = 0;
+		return NULL;
+	}
+
+	*handle = (unsigned long)malloc_cache_aligned(len);
 	return (void *)*handle;
 }
 

base-commit: 05e298ee3420b4228be1d991f4d19bd052fab73e
-- 
2.34.1

