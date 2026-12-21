Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E04A606A333
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wq8UXUmh
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 326E440531;
	Mon, 21 Dec 2026 14:25:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w4iJRBOcWwdq; Mon, 21 Dec 2026 14:25:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 774FA40538
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797863101;
	b=eNEDt3VZQXFr+f+R+l11GFoK6xepMp3pd9O+JdQut/0JdmHOqeJzIspiu0yc2zZCXL6L
	 RwfAn3vswvQKqJ8bTqcKp+ymyR9kfLHFfrU8ZIADUvOCp0KkQyXb0E95+fdaxD9oinSsH
	 FItcfu2hQNYtZ6hArROJJdrFtPCxT46dryZfk3dpyFat6vEpCnKPdXtnc5tK2/j0Wp5pz
	 qFVMkjM67ccgzaXqm7y7BCrA9OCdxEOBpdNGWqfOpRKh0ZxLl8AZqmsk1gXgmtH0EVyrk
	 hYaRF23QoKSXQGcku3Ll+84c6trP3rBGPRLqV7NkBIwvv+sCCnvQHlYEwHNPg4yLfTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797863101;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:From:To:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo:X-Virus-Scanned:
	 X-Virus-Status:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jNNphjYtGrjj85dl3oxyIdyV1UuE1mnIAhj/B//e0h4=;
	b=jv43goWTy668lJ3HMHMUhQ660VQhW/Oqa4gu6BAe4lRTKsOMxGad5Lb6ginIEnR4H3fe
	 MA79CJeH3YN7YhRGzMya6KqGmJpU5A3bffU+cVwanIjUkrkff1rcwkvZgS98zfu5dFnE1
	 ZMcIO7V5+XwirGVY0iVaV+RvTYN9rg1Zg8HgmBjt8D4z5pOugDzyoMBQFxHyGd7iRUOyV
	 kO90hH4AkxJGtbrfa7PzyjM+BB/bLMiBmR7CbwirzQ58MyCDBH8Qag0aoPrkUgC3/F3iE
	 YKiwA79Ga3M8YN77E3biOhPdPwQPkWfvX13MoqJhzCpXNqW8nh8vl/UPYDAEncJL4cg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797863101;
	bh=jNNphjYtGrjj85dl3oxyIdyV1UuE1mnIAhj/B//e0h4=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=wq8UXUmhyB05XQgWNdQvveer+RKcA5SsdodUhSR7dTcz3jaaaCW3VVyvlhT6StHQ3
	 h0Z9GeGZySutG3kJOCuLTLMGYG7KjO+Nu7G1fqnzUANYhTFhstL1AnmPbmhDMVkLLZ
	 b8ygD/BbYFiRihdIUrpniKF+VDfMVDcmXtuBHFf7v87tNdJYviGlos4i8tC++q7y3a
	 DMAOGhBS1ahO8bhoiKPqfzPWRUdwjVoEx5pMYh6WC/wvObVIFZpqLhrvzptnWp2t2A
	 RB8nd6FUu7B2VFLnLxdmJlOSDFax0bHxSDACLfIkKP0/Rz6mmi95ne+EJjaCv8nhaB
	 QOhgOtw7eMtpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 774FA40538;
	Mon, 21 Dec 2026 14:25:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CC144D32
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:50:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BD1116067A
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:50:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vB1rvKdVc-jW for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 11:50:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 32F8360674
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=wangyang25@otcaix.iscas.ac.cn;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp3.osuosl.org;
 spf=fail smtp.mailfrom=otcaix.iscas.ac.cn
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 32F8360674
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 11:50:19 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 9A9BB81D6A; Mon, 21 Dec 2026 12:50:16 +0100 (CET)
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 0C6AE81D6A
 for <u-boot@lists.denx.de>; Mon, 21 Dec 2026 12:50:13 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=wangyang25@otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-03 (Coremail) with SMTP id rQCowADHU19nEilrw+OSAA--.5973S6;
 Mon, 21 Dec 2026 19:50:09 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: u-boot@lists.denx.de
Subject: [PATCH] x86: physmem: add "memory" clobber to invlpg inline asm
Date: Mon, 21 Dec 2026 11:33:28 -0000
Message-ID: <179785280887.659214.15605384924023261213@otcaix.iscas.ac.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: rQCowADHU19nEilrw+OSAA--.5973S6
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
 VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUOO7k0a2IF6w4kM7kC6x804xWl14x267AK
 xVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
 A2048vs2IY020E87I2jVAFwI0_JF0E3s1l82xGYIkIc2x26xkF7I0E14v26r4j6ryUM28l
 Y4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF
 4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_
 Cr1UM28EF7xvwVC2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2
 AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv2
 0xvE14v26r1Y6r17McIj6I8E87Iv67AKxVWxJVW8Jr1lOx8S6xCaFVCjc4AY6r1j6r4UM4
 x0Y48IcVAKI48JMxkIecxEwVAFwVW8KwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkE
 bVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67
 AF67kF1VAFwI0_Jr0_JrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI
 42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMI
 IF0xvEx4A2jsIE14v26r4UJVWxJr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBI
 daVFxhVjvjDU0xZFpf9x07bwL0OUUUUU=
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

arch/x86/lib/physmem.c executes invlpg without a "memory" clobber after
updating a page-directory entry. Add "memory" so the compiler cannot
reorder or cache unrelated memory accesses across the TLB invalidation.

Not build- or runtime-tested on x86 hardware (verified patch context
against current main).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/arch/x86/lib/physmem.c b/arch/x86/lib/physmem.c
--- a/arch/x86/lib/physmem.c
+++ b/arch/x86/lib/physmem.c
@@ -88,6 +88,7 @@
 			"invlpg %0\n\t"
 			:
 			: "m" (*(uint8_t *)virt)
+			: "memory"
 		);
 	}
 }

