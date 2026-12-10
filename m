Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975AE606A691
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 18:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QPWYh7jY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWDXbHsF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 75B6E40CD1;
	Thu, 10 Dec 2026 18:13:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ijA6oJIGj9sT; Thu, 10 Dec 2026 18:13:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 89EE840CC2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926438;
	b=mTBF/GALgOJ8+R8Giw04cbtwG6xGRgidTMRx8uEsHTUBOSe9d7Z93OdSOhLnNb2kupoM
	 1xrDUpAt5jGG0JURFFdmM9HEX5cgnOCTxLHX1jrWle1LTsAg/qQjkO0TxuZYI1qnvxRPn
	 TOPQXHwRMqoCHdCSkCoucjzsyeBcqaX0mecUgMO0y9GXVWTEicaV9vvyMFnQ2XwgJUbfW
	 4lcyjIQVXY4gApHYdr+Ns1h38p2J66aAU6ib1DkFbCW4V6SaUArpp3jBdIS2931kDqpf8
	 z0+VgfvEhP+0DIKVX2IMK6u0bEfXvxbJyJOTyVd2yXdfQ01OhRnd6ckpwwaWkZkBflQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926438;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=eyISSAPSauI+g6bQ36W4QkUxlaEDaaEVoXuRs2VMvuc=;
	b=A+uBencHxQucvkJHuiMWvpRzd5jpRwPKTaSrHTDkRHx08yp7foc+WEB7T54eyzQ76QN4
	 39VdNB9pgpzMXQNKIfw4biS3ndqrgHWdbBio0J8si631y2yh7nq87hyPJYMf362bsrxrO
	 965V9jZICsmIO0aTSQ8zsQYXIS3oPwStWnp+s/d5MQAelO2a2TyQU0qoItvqKzXFAyeUR
	 0ZNAVMRHBT1gGPlFRL0tTliyCsKm5vWYvVmPRjxWqL2deNNN2jKYSQ218Kzc2mOo4Zqrp
	 DUyH3rXMTRhgZCz+cCB4/pjMQf5W2EIGs8+jTFn5dw/OVDrg6Lz45w95gTFWxJO5t9w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796926438;
	bh=eyISSAPSauI+g6bQ36W4QkUxlaEDaaEVoXuRs2VMvuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QPWYh7jYV5dXgCXz8pXWg0kd47zpgllO4Sjw5nOx3mxotWhX4yffQVJIJieBk3KvI
	 BkjneYKE/ZoOGbydtEPy5bSTCa49sqV/bfvIvF5YXl6kyZwUJstPyoGCQPbGx0ZIxi
	 96MNiiOWqf1Dlvu104QBCmFuatNwom40PQ7rvDLU8M8vsC7k4gFuEDhsjmIlpHerm/
	 uTeOVw08ZtTVh2FBWMc1N8O9QY5JOKKU+O6NY+Czlw4VMqbitgveafC5DVvVkyj4Ve
	 rpIgR/sRPId83e4K49B5uuZ7oXHGQN5P0/+x23zQ+7jOXpYEEoCX6YIZ71tAwvDlxm
	 EisGnvbylzfYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 89EE840CC2;
	Thu, 10 Dec 2026 18:13:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 01AAD372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DC250401A1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VkCJTizGQBlS for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 18:13:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3C9D04018C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::42e; helo=mail-pf1-x42e.google.com;
 envelope-from=visitorckw@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FWDXbHsF
Received: from mail-pf1-x42e.google.com (mail-pf1-x42e.google.com
 [IPv6:2607:f8b0:4864:20::42e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3C9D04018C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 18:13:54 +0000 (UTC)
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8e0aee413c2so1363739b3a.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 10:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796926434; x=1797531234;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eyISSAPSauI+g6bQ36W4QkUxlaEDaaEVoXuRs2VMvuc=;
 b=FWDXbHsF8urrR78ldN24dnnYbHTJLv3Kpww9AegD9eBEvsOOsXUAAPfO4z3J2mb3uB
 VGQ5w8llMqX1eh+VNBAZ+dD1CiWoRT6JsIKxeK0E7emmPnyVtgqliL1o4maDllHybmvI
 ubH58Vx8K5AISPxqvfxXNcweLZZ27qSlyhuQCF/sICbIBPM1yOBmIteuXn6q0S3FWLSD
 TU1VcWcnkGuAlybQheKg9XQRLp2WfAKZ0lsistSG9ZnT4hAdikPlQkEaJUuGTGiU1R+3
 Pr63N+elTRj2X/pbitBdBSrQE++3CrlIQznDmTvqYXFfLNBaAa/+3827a17hGHcH/pju
 eS0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796926434; x=1797531234;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eyISSAPSauI+g6bQ36W4QkUxlaEDaaEVoXuRs2VMvuc=;
 b=mpHawxri1lKmfP3LLtzc8IpxrthzcUlQv78wHp7MNIsRyjBZHeEdqQWl0DsyzblHlr
 UNxjtQV3uSetXG8dDl7anpznElcFl1AMYz+wjHtm4YfjG3t9yV/+zlYYNqpZlWSe87rN
 +x/rWY46NqRhsbmZGAIWwBZvMg2WQBZ/8qdTAW5yaHlUm3CNjGp5mfUpf/PO3/avedFH
 kOVmSgtDJhvrK1JAXUwNUk/IR9I6Cuoscpmln9NCxamWC+GgLhFte6UZkPwhcDjzjTq5
 MSnp0HokRtJByQ3rI813Is3c204GOp15XT3TZkcsHQzmZM9Wl5GqFTjrSfPnYPOCjLLD
 6WCw==
X-Forwarded-Encrypted: i=1;
 AL+hErE1d30pfgGYm143hTovIfHv3Oca9EagA+G8fGPU/1QK5pm5S+HGmZAJ+dOArEMV6MmLCYDdEU0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF5OwH6+L5rkNJteJ4p6Tr/3JuFinIksBwW1rLTWld/VeoIy33s
 Et754KzsCTMiW2cUYBNm6qGUIDJbAhzu4jxFzvwAol6iLWret1hiVKnk
X-Gm-Gg: AZFdTZfuTKdSF4VBtYMCicpdNYN2YC4/pN0JD/3JjNsruHJ/6T7KbyHlTTGDLLJrvvT
 WwWyaJbSQTViIqRIVtNp7QJnmxn7hj9oqk258FaygjhqWT8wlocQUrgJDB1y0dlUg7/cjbxt0x5
 F6m68PJXtVJ30DiVzDedaiSDVQmvULQOUizEsRUbaj+9ROANBvCaeKuiIa2XzNbGiwhQn5vs43I
 mUlrbxumRt9PN3NqYFODeeOvZfY82syhX2lfxAPf5QoVe9rdnfVAfJijP0QZZE5CE6mkSJwGDiP
 TP58GWwNC8N7ni5JtwPZTr92Gl+LEXbxZ890PBE7nQblVJbzmA9lXwytQOQry7PhifKpSlw1X/I
 rEURBdlcVuMXrR+nHHY75LLfZILJGiuWy7Vnz6DI4teJDqZO7bHetG7oFAl9/bmBQdWv4+o33Hy
 fnOWV+jqD5Dxq8dYzSN7IMaQcYlBhMTQ+C/SReh2IyaZ4pS4rQjKI8j9XJci/eg4P2BJwmU8nI1
 tqRwYrb9swRaV8TKFXW6ybUVvPS7usnsY00LoLA2RZxiEvw4cbuOkK4BKXAcl4Q6TD1KNcQImRE
 N/QLoeTdv1M5w/IXWvGXTsl+49sCsGIcqqvdZuNlTPTZPjstmK0NzFufw0hh0aYh/7lwa/SwfYa
 vZmqbqiOZFPpryssy73hAZHmfa62PWRFqQ2MKygy8prOt
X-Received: by 2002:a05:6a00:3498:b0:8e3:5b2:6d6c with SMTP id
 d2e1a72fcca58-8e7c69fc3bemr374831b3a.19.1796926433992; 
 Thu, 10 Dec 2026 10:13:53 -0800 (PST)
Received: from visitorckw-work01.c.googlers.com.com
 (55.11.81.34.bc.googleusercontent.com. [34.81.11.55])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e4fcb54a48sm4363619b3a.53.2026.12.10.10.13.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 10:13:53 -0800 (PST)
From: Kuan-Wei Chiu <visitorckw@gmail.com>
To: trini@konsulko.com, bmeng.cn@gmail.com, sjg@chromium.org,
 tuomas.tynkkynen@iki.fi
Cc: marscheng@google.com, jserv@ccns.ncku.edu.tw, eleanor15x@gmail.com,
 u-boot@lists.u-boot-project.org, Kuan-Wei Chiu <visitorckw@gmail.com>
Subject: [PATCH 3/5] x86: cpu: Extend identity mapping to 8GiB in 64-bit page
 table
Date: Thu, 10 Dec 2026 18:13:30 +0000
Message-ID: <20261210181332.2899671-4-visitorckw@gmail.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210181332.2899671-1-visitorckw@gmail.com>
References: <20261210181332.2899671-1-visitorckw@gmail.com>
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

Extend the identity-mapped address space built by build_pagetable()
from 4GiB to 8GiB by expanding the level 3 and level 2 page tables and
populating the upper 32 bits of each 2MiB page entry. U-Boot x86_64
continues using this mapping after jumping to 64-bit mode, so this is
needed to access memory regions placed above 4GiB such as virtio-pmem
on QEMU.

This increases the page table size at PAGETABLE_BASE from 24KB to 40KB.

Signed-off-by: Kuan-Wei Chiu <visitorckw@gmail.com>
---
 arch/x86/cpu/i386/cpu.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/arch/x86/cpu/i386/cpu.c b/arch/x86/cpu/i386/cpu.c
index 09642b2198f..83b60de29cb 100644
--- a/arch/x86/cpu/i386/cpu.c
+++ b/arch/x86/cpu/i386/cpu.c
@@ -520,7 +520,7 @@ int cpu_has_64bit(void)
 
 /* Base address for page tables used for 64-bit mode */
 #define PAGETABLE_BASE		0x80000
-#define PAGETABLE_SIZE		(6 * 4096)
+#define PAGETABLE_SIZE		(10 * 4096)
 
 #define _PRES BIT(0)	/* present */
 #define _RW   BIT(1)	/* write allowed */
@@ -530,9 +530,9 @@ int cpu_has_64bit(void)
 #define _PS   BIT(7)	/* indicates 2MB page size here */
 
 /**
- * build_pagetable() - build a flat 4GiB page table structure for 64-bti mode
+ * build_pagetable() - build a flat 8GiB page table structure for 64-bit mode
  *
- * @pgtable: Pointer to a 24iKB block of memory
+ * @pgtable: Pointer to a 40KB block of memory
  */
 static void build_pagetable(uint32_t *pgtable)
 {
@@ -544,14 +544,16 @@ static void build_pagetable(uint32_t *pgtable)
 	pgtable[0] = (ulong)&pgtable[1024] + _PRES + _RW + _US + _A;
 
 	/* Level 3 has one 64-bit entry for each GiB of memory */
-	for (i = 0; i < 4; i++)
+	for (i = 0; i < 8; i++)
 		pgtable[1024 + i * 2] = (ulong)&pgtable[2048] + 0x1000 * i +
 			_PRES + _RW + _US + _A;
 
-	/* Level 2 has 2048 64-bit entries, each repesenting 2MiB */
-	for (i = 0; i < 2048; i++)
-		pgtable[2048 + i * 2] = _PRES + _RW + _US + _PS + _A +  _DT +
+	/* Level 2 has 4096 64-bit entries, each representing 2MiB */
+	for (i = 0; i < 4096; i++) {
+		pgtable[2048 + i * 2] = _PRES + _RW + _US + _PS + _A + _DT +
 					 (i << 21UL);
+		pgtable[2048 + i * 2 + 1] = i >> 11;
+	}
 }
 
 int cpu_jump_to_64bit(ulong setup_base, ulong target)
-- 
2.56.1.987.g2ec0ab4260-goog

