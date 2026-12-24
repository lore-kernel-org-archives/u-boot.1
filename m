Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048B8606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 10:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kCZAUXQE;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XEnCKFuN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D10E360BBC;
	Thu, 24 Dec 2026 10:50:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PKkgb34Bziik; Thu, 24 Dec 2026 10:50:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C156B60BC2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109433;
	b=ftBcsPjZvLFlGTgVoUHSnJleqEYYhGl3UEscxdrp+PhAnBkG57nfjGqc5VEoRbAckex7
	 7T5Rf1WMVpErHfVvFPhR7UMyIIegI/TZGOwHkSjEupZBcJq4AfEaxIC39Ed24+MUgkeg0
	 fSuwncgj1zIhpPfzimGwVkMJ76EVEqQDMIo41svTl90egDWCK5wdXDONiZak0UghFLqUg
	 NCKfS6ypWQFe94wPNQlDwXFjP/uWE5qYQARaREAcIqtgFvUrIfLZMLBwLYqybBB4MmK4M
	 q4vGSnrTnufEf6lkrkuUcLUXnjbZfgQn9CHY6SNeuiB8xgup5ZXGz+DsA+ttgYKbZkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109433;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=roYk7BfYfSYTRD3f3s5kwmJkJL/dnxlOf3AgFvnNi98=;
	b=N6JIhA/ordjA3Rej3FISQT7vcNe+P9ZF0veQCi6syXFVK7WFn7EGXqXZiGKxffFhB/u5
	 nGUCUPpVZCdBrE3spoLQb+qtwttOCM/pZthcuDQKpqGKQZX9jYxQQJgUeH2OCxn4Gd60l
	 mYlOz5CZaT0bZt40GUFSLFZ7WNFtnoJBW/4IrNjeNtbmQPR7zHXTn5gJ7F6dv/bZdjqsd
	 ku1Nb+FsAUZRBeIG0eTx6eVMex1L7MTfSexewlwsEGcKLxjxcGnzcRjGn9G6+bX7344YK
	 i4V90rzWM9yawg6YChUeaknKxN66OLR/H+oVtOd9+D1X5nqZ8j37zpgOzZLqAuHu0Mg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798109433;
	bh=roYk7BfYfSYTRD3f3s5kwmJkJL/dnxlOf3AgFvnNi98=;
	h=Date:From:To:CC:Subject:In-Reply-To:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From;
	b=kCZAUXQEBEI3ZfIhExPHPiqYIoeWpKmOyroLLF2/3fowGqIRU9SOAW1TEUuKfrzAZ
	 RIk3x+p8W0PditRj9W1rYWLwLCmodp8860P7GB9Bc4iF2Fhsng6MgqhCtP84mrBKVX
	 Udr7esrQMtZmYqUVIwj2Ohs/2fhKTPYYWSqTthxOK5hEr3VzH5Ul5Mwz3ZzYq2gXu2
	 K7Amcl8FxM0XcZKEKnUIw8xt81kEtFNuHUDg99uvSokUvd0BR9LLTtmWH3g/4qRDF1
	 TUiK4f5WM3jyMDLOiINkcj/smoYqzFoWonJO3DMczIQK8nWuiul3oG665ojq1X/CGF
	 W0syd2PmvzsSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C156B60BC2;
	Thu, 24 Dec 2026 10:50:33 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 53C496C
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:50:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 345C54042B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:50:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N6ipSIUyD7dV for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 10:50:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 973B54008F
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=bradley.morgan@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp2.osuosl.org; spf=fail smtp.mailfrom=linux.dev
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=XEnCKFuN
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 973B54008F
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 10:50:28 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 97724847DD; Thu, 24 Dec 2026 11:50:25 +0100 (CET)
Received: from out-220.mta0.migadu.com (out-220.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::dc])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 5AE878056B
 for <u-boot@lists.denx.de>; Thu, 24 Dec 2026 11:50:18 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=linux.dev
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=bradley.morgan@linux.dev
X-Envelope-To: u-boot@lists.denx.de
DKIM-Signature: a=rsa-sha256; bh=pcvbkHoCyWmUHW/upyFSb6gcsGePQ922WPMQk7KELJA=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798109417; v=1; x=1798714217;
 b=XEnCKFuNfD6Jzn9BVbLdEiFBD5GVFmwqv9BUhbDBWHRxpFKPzL3UHA+SFcvzGy9AS6XR2oZU
 K93uFsq5OPBTMtVGjawyjGNncUAbGAEfZAdyjkUEw+uj+oYjXnn5e3VqNV2dYnJRnumhjVAxGZR
 +cOD1zNzL+dsD/Qh+hZZD3Yg=
X-Envelope-To: u-boot@lists.denx.de
Received: by smtp.migadu.com with ESMTPS id 9368245908cad245;
 Thu, 24 Dec 2026 10:50:17 +0000
X-Mizu-Trace-ID: 9368245908cad245
X-Migadu-Flow: FLOW_OUT
Date: Thu, 24 Dec 2026 10:50:13 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: wangyang25@otcaix.iscas.ac.cn
CC: u-boot@lists.denx.de, trini@konsulko.com
Subject: Re: [PATCH] powerpc: add "memory" clobber to MMIO helpers in io.h
In-Reply-To: <179785280886.659214.14119953994309310702@otcaix.iscas.ac.cn>
Message-ID: <8D5B5EB8-3CAC-47A5-A304-FB068645CE7C@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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

On 21 December 2026 11:33:28 GMT, wangyang <wangyang25@otcaix.iscas.ac.cn>
wrote:
>The ordered PowerPC in_*() and out_*() MMIO helpers in
>arch/powerpc/include/asm/io.h execute sync/twi/isync but omit "memory"
>from their inline assembly clobber lists (unlike Linux's
>arch/powerpc/include/asm/io.h). Add "memory" to all ten helpers so the
>compiler cannot reorder unrelated memory accesses across MMIO barriers.
>
>Not build- or runtime-tested on PowerPC hardware (verified patch context
>against current main).

oh. Please build test what you submit 

>
>Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

Why didn't you CC me?

>---
>diff --git a/arch/powerpc/include/asm/io.h b/arch/powerpc/include/asm/io.h
>--- a/arch/powerpc/include/asm/io.h
>+++ b/arch/powerpc/include/asm/io.h
>@@ -183,7 +183,7 @@
> 	__asm__ __volatile__(
> 		"sync; lbz%U1%X1 %0,%1;\n"
> 		"twi 0,%0,0;\n"
>-		"isync" : "=r" (ret) : "m" (*addr));
>+		"isync" : "=r" (ret) : "m" (*addr) : "memory");
> 	return ret;
> }
> 
>@@ -192,7 +192,7 @@
> 	__asm__ __volatile__("sync;\n"
> 			     "stb%U0%X0 %1,%0;\n"
> 			     : "=m" (*addr)
>-			     : "r" (val));
>+			     : "r" (val) : "memory");
> }
> 
> static inline u16 in_le16(const volatile unsigned short __iomem *addr)
>@@ -202,7 +202,7 @@
> 	__asm__ __volatile__("sync; lhbrx %0,0,%1;\n"
> 			     "twi 0,%0,0;\n"
> 			     "isync" : "=r" (ret) :
>-			      "r" (addr), "m" (*addr));
>+			      "r" (addr), "m" (*addr) : "memory");
> 	return ret;
> }
> 
>@@ -212,19 +212,19 @@
> 
> 	__asm__ __volatile__("sync; lhz%U1%X1 %0,%1;\n"
> 			     "twi 0,%0,0;\n"
>-			     "isync" : "=r" (ret) : "m" (*addr));
>+			     "isync" : "=r" (ret) : "m" (*addr) : "memory");
> 	return ret;
> }
> 
> static inline void out_le16(volatile unsigned short __iomem *addr, u16
> val)
> {
> 	__asm__ __volatile__("sync; sthbrx %1,0,%2" : "=m" (*addr) :
>-			      "r" (val), "r" (addr));
>+			      "r" (val), "r" (addr) : "memory");
> }
> 
> static inline void out_be16(volatile unsigned short __iomem *addr, u16
> val)
> {
>-	__asm__ __volatile__("sync; sth%U0%X0 %1,%0" : "=m" (*addr) : "r" (val));
>+	__asm__ __volatile__("sync; sth%U0%X0 %1,%0" : "=m" (*addr) : "r" (val) : "memory");
> }
> 
> static inline u32 in_le32(const volatile unsigned __iomem *addr)
>@@ -234,7 +234,7 @@
> 	__asm__ __volatile__("sync; lwbrx %0,0,%1;\n"
> 			     "twi 0,%0,0;\n"
> 			     "isync" : "=r" (ret) :
>-			     "r" (addr), "m" (*addr));
>+			     "r" (addr), "m" (*addr) : "memory");
> 	return ret;
> }
> 
>@@ -244,19 +244,19 @@
> 
> 	__asm__ __volatile__("sync; lwz%U1%X1 %0,%1;\n"
> 			     "twi 0,%0,0;\n"
>-			     "isync" : "=r" (ret) : "m" (*addr));
>+			     "isync" : "=r" (ret) : "m" (*addr) : "memory");
> 	return ret;
> }
> 
> static inline void out_le32(volatile unsigned __iomem *addr, u32 val)
> {
> 	__asm__ __volatile__("sync; stwbrx %1,0,%2" : "=m" (*addr) :
>-			     "r" (val), "r" (addr));
>+			     "r" (val), "r" (addr) : "memory");
> }
> 
> static inline void out_be32(volatile unsigned __iomem *addr, u32 val)
> {
>-	__asm__ __volatile__("sync; stw%U0%X0 %1,%0" : "=m" (*addr) : "r" (val));
>+	__asm__ __volatile__("sync; stw%U0%X0 %1,%0" : "=m" (*addr) : "r" (val) : "memory");

well, I had a lookie, the code change *is* right, BUT, for one, Tom said
you are drive-by LLM, which isn't good, and also, you said in your
description that "so the
compiler cannot reorder unrelated memory accesses across MMIO barriers.",
and I had a look at that, and there is no scenario where that actually
happens, so nothing is broken, so i don't think I'm comfortable merging
this change at the moment unless you justify things more. 


NAK.

> }
> 
> /* Clear and set bits in one shot. These macros can be used to clear and
>
>
>

--- Thanks!
