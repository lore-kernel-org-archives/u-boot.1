Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12530606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yQv0lHP/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E48D5404E0;
	Mon, 21 Dec 2026 02:54:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EXOERtRd7Ehf; Mon, 21 Dec 2026 02:54:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3C755404F9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797821673;
	b=K/deLywModgwzbBD8d8R4MSNWThxVSBVx0BUjVfxDxK6yPTBXvJ5ObS+i4qZFdVHchmk
	 6Hu74ZSOOh+21Sk5sCLiy1x5A1RikBliBA9QZi3NTDHWfcOV/u5FUKeh1waCKMk6vsibn
	 fB3DV8Fv0rMVlsY9NkZnxSoUFmuAxzgPXyKkQS0OmzFXFSL2kw5EM80n8L92ueRStfCXk
	 W5AZRBpIBiYLo7r1g/H3E/dTQ+uE4ys4eqSzQaht0qznsIqnRFDpwrWGb0hZCboxn0NpP
	 GbVYoCnmYWAVCBQFImnxw7L7DAaitF1GMaA/q3Nrzzz18RgsMInuKwJQSBflbe5t7uQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797821673;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=t/v+xByJje9qYBJb9j1M6nfamjaiRZh7JozvCNAZ6h0=;
	b=IY4IM7zBKyKdbqIbyc38BtXOZQEBXQTmSIuYJMG5DAYUcWUxwZI2395+U3mOoycLDvrX
	 HHUbkvvAAvV94HZD2ReXkN6p0NIzSkzhQ3JfnSbBn/QMo6pP/u3rpH8/OwQaCcRMhjCvn
	 qsyc3JaeWb/uJlOSmbSyk0RDBHsnq9ejwX4m+M9kbnpvDU0Wa50kE0BOyL+26luvNokxg
	 5OoCpBaAXf8sx2UDYMb0Z90v+hVyMNwIRFbXaiFqRQ32QSwGdAAoJVV+YCnOVFdWngwPq
	 MfEBCHGqqTPYpyHIjuArldiKd6Widbt8RREz5NawznTfPXh1V5K9JmG5HWc70VcZn7w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797821673;
	bh=t/v+xByJje9qYBJb9j1M6nfamjaiRZh7JozvCNAZ6h0=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=yQv0lHP/BzDrUD72gl6HoPU3k9NmsLu6TpUiyQHEA6XwT0Ex6DuAskTWVFWQPFXkT
	 MzF4qKjsNRyiert3tB8vbZDMYZH9ydGHCG6H4pm++NV0CGD7g4P48/lv+c1rBdX1Zx
	 M+ohgWLc/BG33aAynPEwMkJOSym6mNCm1o0yEm0OldxW5qMpQavs9iL12iPpkyUwti
	 QShCKZJLAjL1qM04w1mVeieqLfiXfgJq0Mo9YiW/ZQ/zk7ksLGsOqTEfdnwkKAa2HO
	 L5wlBmCCgJYaNMsWYttNSqerOcZz4+PsaUthwSTvJio9FFtdtZ+V96vjdwI4cD/tJj
	 BVe/p7WCuV/Og==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3C755404F9;
	Mon, 21 Dec 2026 02:54:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5BC621A6
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:13:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 39697403EE
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:13:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y2jRBYrto0oe for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:13:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0F2EB403E3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=159.226.251.21
X-Greylist: delayed 423 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 21 Dec 2026 02:13:33 UTC
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=otcaix.iscas.ac.cn
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=159.226.251.21;
 helo=cstnet.cn; envelope-from=wangyang25@otcaix.iscas.ac.cn;
 receiver=<UNKNOWN> 
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0F2EB403E3
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:13:32 +0000 (UTC)
Received: from [127.0.1.1] (unknown [124.16.137.194])
 by APP-01 (Coremail) with SMTP id qwCowAAHzeyZiShr4Y14AA--.209S5;
 Mon, 21 Dec 2026 10:06:26 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH] x86: x86_64: add missing memory clobber to disable_interrupts
Date: Mon, 21 Dec 2026 02:06:17 -0000
Message-ID: <179781877768.3536156.14245309081716100456@otcaix.iscas.ac.cn>
X-Mailer: git-send-email
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowAAHzeyZiShr4Y14AA--.209S5
X-Coremail-Antispam: 1UD129KBjvJXoWxJrW3uF1UuFyUJr4DXryfXrb_yoW8CFy8pF
 Z2kay2ka1UZFs7JFWIg3ZrZF1xGF4kWa48Cry7Cayqvas8Xwn0yrZ3WayfJw18G348Zr10
 qrWUt34rXa9xZr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUPYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
 8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Jrv_JF4l8cAvFVAK0II2c7xJM28CjxkF
 64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUCVW8JwA2z4x0Y4vE2Ix0cI8IcV
 CY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
 1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
 xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2
 jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY02Avz4
 vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG
 67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1j6r15MI
 IYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E
 14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJV
 W8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07bo5rxU
 UUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-Mailman-Approved-At: Mon, 21 Dec 2026 02:54:28 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

disable_interrupts() in arch/x86/cpu/x86_64/interrupts.c (line 19) uses
extended asm volatile (: "=3Dg" (flags) :) without a "memory" clobber.
Without "memory", the compiler may hoist, sink, or eliminate memory accesses
across cli when the function is inlined or compiled with LTO.

Add : "memory" to the clobber list.

Verification:
- gcc 13.3.0 -O2 -S: adding "memory" prevents dead-store elimination
  prior to pushfq ; popq %0 ; cli.
- Standalone repro.c (gcc 13.3.0 -O2 -pthread, user-space pushfq ; popq %0):
  exits 10 without "memory", 0 with "memory".
- git apply --check succeeds on commit 496cb67596cf.
- Full U-Boot build and hardware execution were not run.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---

Notes (reproducer):

--- repro.c ---
#include <pthread.h>
#include <stdio.h>
#include <unistd.h>

static int g_done =3D 0;

static void *watchdog(void *arg) {
    (void)arg;
    usleep(150000);
    printf("FAIL: load hoisted across pushfq/popq asm without memory clobber\=
n");
    fflush(stdout);
    _exit(10);
}

static void *setter(void *arg) {
    (void)arg;
    usleep(15000);
    g_done =3D 1;
    return NULL;
}

__attribute__((noinline)) static void spin_loop(void) {
    while (!g_done) {
        long flags =3D 0;
#if BUGGY
        /* User-space stand-in for pushfq ; popq %0 ; cli */
        asm volatile("pushfq ; popq %0" : "=3Dg"(flags) :);
#else
        asm volatile("pushfq ; popq %0" : "=3Dg"(flags) : : "memory");
#endif
        (void)flags;
    }
}

int main(void) {
    pthread_t w, s;
    pthread_create(&w, NULL, watchdog, NULL);
    pthread_create(&s, NULL, setter, NULL);
    spin_loop();
    printf("PASS\n");
    return 0;
}


--- a/arch/x86/cpu/x86_64/interrupts.c
+++ b/arch/x86/cpu/x86_64/interrupts.c
@@ -16,7 +16,7 @@
 {
 	long flags;
=20
-	asm volatile ("pushfq ; popq %0 ; cli\n" : "=3Dg" (flags) : );
+	asm volatile ("pushfq ; popq %0 ; cli\n" : "=3Dg" (flags) : : "memory");
=20
 	return flags & X86_EFLAGS_IF;
 }

