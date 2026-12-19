Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4367C606A32D
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 04:55:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QraZfyUp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RH7TAyf2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9B7AA8237F;
	Sat, 19 Dec 2026 04:55:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gRzc0EPsjnmO; Sat, 19 Dec 2026 04:55:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E902182358
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797656146;
	b=Bi8zUXhIthgsCSkIdcus6bG3mNUG7pzuhWSjnt48I99k3TftZgIVZQqpmUmC5dJlma6w
	 J0vq5WMLfK7m02GjrGCN6w9O+bUOyLPh3uEwXCxdJom5NKjbVnKTui31wNdnWXIk3OG0n
	 jtqPYM0XCb7eEgLlwJv6YK8YfUbQC+10ngNgvIlMhd+C2imDkblfx/x7zfidP41aznhFg
	 3wO/wGez9u7y+D+Alfjvrr3E1a2jtqT6OVRLbRg7Ob+RsriXLH0MMP32DF5yiZl0r/8ly
	 e/x5aO7OuGUx3xyB6PlmCO4SpzHms3RO4QdgzVnhZ4zPyBqspQfRw4Slah+qIswAxFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797656146;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=goqb1qcVPnJhfPNQ6xx7c4XfkFF7fwfQKSlrK0bYpjE=;
	b=hEBSXMOsFzUcSPto8ucPHqs/ZQ3ocaME646mwIluUcPX8GOqRcBkGfCQo+p+nT0CPhv3
	 4tfnh+Poqau5Ug38c44z09NCG6e7Oe0/OjJYSkzPUfj/BQe6OBn0XGycZ8dlQlNu/197S
	 BlpDl67gMMsUWoVwIhALmEoUWdZPo18Cp/vRMcoAPJPgam+D3KmhcXzGTYuRe6u8DUnnK
	 MiQ9Y8YYdBCEWhO5QJQZY7DU6I558Nc+i4g4Jt/uriuTf/4rJFGHIni4vpy2PpCHY+252
	 ozAN+/Ftq6o4r94itNL/tSOXLYAuvvMNECsFPx3MyVgIZCWc0ADFGquaQlDuHMGqo3Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RH7TAyf2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797656146;
	bh=goqb1qcVPnJhfPNQ6xx7c4XfkFF7fwfQKSlrK0bYpjE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QraZfyUpDy4x6UMTjhCBwcsNyAr54QOnw0OrtjSd+u+Ircm7s55JQVgli3n+3X2Zw
	 8Yege54QUInxK5tyyzWT6gCaCwOWKHulJP1wQNRoAYgHKfavZMC3GzILs4XiL40MQY
	 rAkfmVHCxp6D/rltNSkgOsXESwhnv+8RKBHRFZpW293uWLRpFjfOzfa+JFa7ak24/j
	 hKbJB27RWIWK//DA3SKdBfqoTQi+WT9Yz20Z60z5iQD96kszJt6G7AgHdKrJyOenPq
	 XLdXwhfZwDxqLklJOGkOXUxD23UUVelPgXYK/8R92uIMmnP5+Y0i5IRtnywazDDNIQ
	 C8AHfcPeg1iiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E902182358;
	Sat, 19 Dec 2026 04:55:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D74B1A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:55:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5B52D82358
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:55:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sF0dK5lxawgu for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 04:55:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9904A82343
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=linusw@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=RH7TAyf2
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9904A82343
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:55:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 534DD614D3;
 Sat, 19 Dec 2026 04:55:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1D301F000D9;
 Sat, 19 Dec 2026 04:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797656141;
 bh=goqb1qcVPnJhfPNQ6xx7c4XfkFF7fwfQKSlrK0bYpjE=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=RH7TAyf2b2bmu4fG//P+CZ+MhN+gzuKW09CLd6reTFRAx1i/lt9ADy1geDg59s7sL
 oN+J+N8/z2e9YvnSgaWU2KVfgTXz5yen+Z2FhQP7vLRoVaTUUk173KkNiLvq9eu5iw
 w5I2Xi0d0k473+gb817hndZsm6MZOSC2B9x4zjXQ+xnqaqVWrD1S9eTbqsfJpLHfYl
 iZBu8gUSuh6ErfVgRXBmYBgYrzUbwteaH7x8zE3oYCeMoaIrqxpEFPtIFbe9SmHdrq
 8+2FFeRFks3VAZfLNr9GQKxaZCokQy4G53pLkwFcAZYqzVr/6YWUx6u/uy1pF++/2w
 awgwgYonATIXA==
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 19 Dec 2026 05:55:33 +0100
Subject: [PATCH v2 2/2] efi_loader: Lock down the PL310 on U8500 at
 ExitBootServices()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-stemmy-no-grub-workaround-v2-2-85c9f55f953d@kernel.org>
References: <20261219-stemmy-no-grub-workaround-v2-0-85c9f55f953d@kernel.org>
In-Reply-To: <20261219-stemmy-no-grub-workaround-v2-0-85c9f55f953d@kernel.org>
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>, 
 Stefan Hansson <newbyte@postmarketos.org>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Disabling the ARM32 GRUB workaround also skips the PL310 lockdown
performed by cleanup_before_linux(). On Janice this causes a data
abort in the early Linux physical-to-virtual address fixup code
after kernel decompression.

Only secure firmware can disable the PL310 on U8500. Use the
existing outer cache hook to lock all ways before flushing the
caches so that no new lines can be allocated in L2.

This leaves the L1 caches and MMU enabled for the EFI stub.
Linux unlocks the PL310 during IRQ setup.

With this change Janice, Golden and Skomer all boot to a login prompt
via EFI without the GRUB workaround.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 lib/efi_loader/efi_boottime.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/lib/efi_loader/efi_boottime.c b/lib/efi_loader/efi_boottime.c
index bcb01c92cf44..418bb1e61936 100644
--- a/lib/efi_loader/efi_boottime.c
+++ b/lib/efi_loader/efi_boottime.c
@@ -23,6 +23,11 @@
 #include <usb.h>
 #include <watchdog.h>
 #include <asm/global_data.h>
+#ifdef CONFIG_ARCH_U8500
+#include <asm/armv7.h>
+#include <asm/barriers.h>
+#include <cpu_func.h>
+#endif
 #include <linux/libfdt_env.h>
 
 DECLARE_GLOBAL_DATA_PTR;
@@ -2163,6 +2168,14 @@ static void efi_exit_caches(void)
 	 * 2.04 is still in use.
 	 */
 	cleanup_before_linux();
+#elif defined(CONFIG_ARCH_U8500)
+	/* The U8500 does not need the full workaround, just the PL310 lockdown */
+	dsb();
+	v7_outer_cache_disable();
+	dsb();
+	flush_dcache_all();
+	dsb();
+	isb();
 #endif
 }
 

-- 
2.56.1

