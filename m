Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD9F606A334
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=09D6rNtC;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SD8xEDs9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 180BE411EC;
	Sat, 19 Dec 2026 09:44:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D687xOC-tMcB; Sat, 19 Dec 2026 09:44:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B620C40C3A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673459;
	b=n/YXjhXgZbXmLxNRQ8f93rcN8H9+793p3xQe89lm5zlzrgMXSRsX0qCZeK/x6Y+RIBKF
	 vLRxf9ANnu9yz38U69QYBSVsVX4A/OVqBFAPPsq2/vveuhAm7CqCiyjOAH4uDTa7ibvBF
	 +1tqUlFlzE8RgXflA7XyIxwyHb2Uh1CP19jnA6zHYEBRSz6miNH5PFgrcX5GJfvtj63yi
	 IS8wvtq8GuCOGjDnKeJXq7sCdDiUH4I04+KAnKn39dxAvZ6P5kEap/ivmOUE2jihIzrQ4
	 wNpvoXefsMFCi5z3sVUJNWYvAkCeCOd6GVnggXErpNOElNDGzzacB/OjuBMOvVwjvig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673459;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=uN5UvAox5JNDU8gwEVgX8Z71STwRLOYB7c2h9v5mBH8=;
	b=IPrdmtn2N9yTuJdoVMBmD44xdTE0c/qUUgl6r3hbNcccSUs1HnQzkuwQcRhfdptA9wjJ
	 wlIV6Em4N2/Jw6ec/f+EiAPcKpjU6JOJFG5a83cSdBC1uR0Fvc+WfYtm7hcPMbTGoBe7r
	 bfRflrd14UwkiTD2ZYMuKxOfm8ydwufTikkQy3rxiwDHZFTLdWy2qS3bBrGm/nXsoyoh1
	 bbvf5kOvVe33bzVJOpi/mIMG4+0s+LXwT63i07EjuSTivPlIN7LheJ3h0vzdWyZMbWkPx
	 ZSVX3hcvTdaiJjOZDVfd5jzSoih92I16GdtZr5fBl3lCSRDcQmwwM1jSoH4eYZuzlRA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673459;
	bh=uN5UvAox5JNDU8gwEVgX8Z71STwRLOYB7c2h9v5mBH8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=09D6rNtCfX3OHwgZEtCtKT8xX+62nBKhm2Te2LUI2Uf1Xn28qOAKVW0PK3ECphT/a
	 url1i2kP5v9vhaOOe6205BtBXarXnUEE54T9gm5wcXugd+CEr6seg0cuPyDqgDyKo4
	 MRDjhJAstBZunqEveAxT/+AgS6URs5S2Fxc2J8zRblNWBdl3RBo9FEACzmKWQEH3fS
	 yAPdPPRHw1XsTsWyrfYJcmd1UI+rM/A4HdBZnp3U+TaW4s5kpbWgH/f/1jXwGGdFDt
	 X68TGZwFeuBHVDNM6Iry7x8dnkiUwjxW4GxtqGoirzzrG+/416usT1tYzL9z87gk5H
	 9sJbfCbicdBSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B620C40C3A;
	Sat, 19 Dec 2026 09:44:19 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CCD2A1A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BD88F8230F
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EYLfjBG1eL0F for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:44:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A402A822FB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=SD8xEDs9
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A402A822FB
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:44:16 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4ef23c94113so96095f8f.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:44:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673455; x=1798278255;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uN5UvAox5JNDU8gwEVgX8Z71STwRLOYB7c2h9v5mBH8=;
 b=SD8xEDs9jnA/jkbP1LcVCimC/kkNA+Ls68wzh8wTLS7NZQ6baFqQNrnuWVbGZOa1zI
 AVuVDYDGg1HQRaH3D9aLfYwtQoAMVKa9DGdLbjuxtwI/g1bOhyVOCLpD8/ZYKwqcMoSW
 GaG4X8vU0u6P1M5mh6oHOKT1kze6OQOF4FOwO6lMqHTbNnq0jGKxK/foNZBozIFO2BKT
 4ZYh8xAtkIMyo1tnJLkmrP08Y4j2slS3BBf4hCLHtBZAWQuIDgrAuX5lYKjOPniJWdg6
 e7dWr2xwvepMDdAM7JohIbiYraqWGSTEX5d7KHrzVwSKpUk95LfW8QwzFIV7SSK6CIIZ
 +PoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673455; x=1798278255;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uN5UvAox5JNDU8gwEVgX8Z71STwRLOYB7c2h9v5mBH8=;
 b=2zaWAi/jBhN+xthcD2/CASmP9vnFoaJyDpt0PUjJtd0dO9SLHWrISeq8e74ibnd/GV
 g92fPH+ZOZJ1jSjYNoC5m41mzC95dHEFujwYFAGCfyujIjUdqtB1yRX7SPwZTJ6h1j6l
 EKJvNUcWbp905QnDHOktHY5acWhq3XWrEuCCDKH0AGGOYNqZOYgQxmnNbmDNGpRkZO4j
 pjjGh1pyvEtF3Minnw6kc5qZUcpNnTTP5MQPGrA4Jcl8514lhqzoKlgvwKbHCj8KgbFW
 tULb5BjnZMy7pGD6oyDsDNhBh3O9zkBlXAFW03i66Z04/lEd4Uv54oWeiYXdzoP3xFwI
 JDwA==
X-Forwarded-Encrypted: i=1;
 AL+hErH6I20jaxWYAOFkDvsZrXQ+PcO1YCvzn2zKrJ9cWudhfUXtx+Am7IlzBS9edtldcY7D2UoDMi8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHIlfj0xo0LRBClE7roUj0qG8d8hHVHRb4Lyb1VglOwWgf4bacD
 pINvkHDr7xPqozYvNsrOYidkp0zpNQnINrZEuTcH9ThN5LxHd7T2wfp4j3FKWp5wqOo=
X-Gm-Gg: AZFdTZcpKkoga2QdPSe0lZf48IgAr0prCM9T5+XCMBv8diEWZzZ/geGs6kuw+CigQuT
 3PjDmC19a8NziK/IhPoCxU0ArlTA9acOEJlH7sCWxuhbDpRVAFPS6ts07L/NTLa0vH8hU+UOBga
 DroBBYuQcCPMRnJYuBNplGDaLYHivFfKBje/thZDqA/KUPaX/ZPj1bIz07q+TTYK8hMieSvAQzT
 TcuIclQZWsbDjxKWxz2y4pE+OklSnlOecnPkaqFfRelbc5xDTyS9mcuCO7PotnppHNWf9QvXwmz
 aVq58aNgYVl/97Xz2P21Bv4fzm3RsPz1N+y8fTGyFosdIA4DpF2Fo9bvdf/WELmY1VezBclPt53
 zai+MnQxkYt2fjkRnxN0VC4jpyn4xnMsgxbKux489sQ2bCPKD58pmC/UAgLB4nTVIX550c59BSw
 Cy511RfoYWgHft/B4KFp0jlQ2E7W3yT4hlEm84FYgKzD0j0qugrLrAXSpnoEI7T0UG6x9m5YHaT
 T71/34II2CK16qefHmjrCwlHXJj9Mi1FvUgrI5ZkV107yUSBZUh+CKrrOBaSYcrSDo8gDlBv2bF
 5eC+tCDL1PjVY5RiR1Wl9gIK0TxGlRrKBlf70m8w3i1Mwm+/6SPnzbz+mJ85EPg2YOtSnpPMtwg
 FCb5YqXRFzbcOzXpN87bs3i5weJqyYwJngkXaNzBzsd4B9//TJSrQGYi9QHFPI+7Om8qvXqZiht
 4HT8iwPY5vzYiOYRHlUzoaEGo9CpkZrO6JP8f3ZQf7lN7DjGIjhp88L+dGlR9uJsLvAadu+DptP
 rwc7H5UoPzKfycPKc+3dqLeUUEWUpwzf+v4LJjAc+7TE/RbhYebchbG9rUPnQKHeGxXarulB1p1
 eAq2d6uEbPExdKxuQfswZ6jZDXphGK2dWnzIIciQbzL5qD60c6Kk0CQKxvuC0g+EV7i0P6MF5wm
 EOWm6M1+l9AtUZ3qiCG0BLbzefkfZNSiwOXBFhiN5yHoP7vD7BG6AJN6r9XqdTmmHJFcNjJ7iq4
 B+64Tg63CHbg==
X-Received: by 2002:a5d:4202:0:b0:4e4:634a:d33e with SMTP id
 ffacd0b85a97d-4eee294eb4amr1599397f8f.19.1797673454539; 
 Sat, 19 Dec 2026 01:44:14 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.44.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:44:14 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 22/22] efi_loader: Check the EFI runtime at build time
Date: Sat, 19 Dec 2026 11:41:07 +0200
Message-ID: <20261219094219.1582403-23-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that we made the entire runtime code PC-relative SetVirtualAddressMap()
moves the runtime without applying relocation entries.
A statically initialized pointer in the runtime or a function call to
U-Boot proper would emit new relocations.

Add scripts/check_efi_runtime.sh, which fails the build if:
 - a dynamic relocation of u-boot, which is linked with -pie, lies in
   the __efi_runtime_start..__efi_runtime_stop region
 - efi_rt.o references a symbol it does not define, or reads the GOT.
   i386 code addresses its data relative to _GLOBAL_OFFSET_TABLE_
   without reading the GOT, so that symbol and the GOTPC and GOTOFF
   relocations are allowed

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 MAINTAINERS                  |  1 +
 Makefile                     |  9 +++++
 doc/api/efi.rst              |  4 +-
 scripts/check_efi_runtime.sh | 76 ++++++++++++++++++++++++++++++++++++
 4 files changed, 89 insertions(+), 1 deletion(-)
 create mode 100755 scripts/check_efi_runtime.sh

diff --git a/MAINTAINERS b/MAINTAINERS
index f7631ec2a758..4b1833bf6167 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -978,6 +978,7 @@ F:	include/mm_communication.h
 F:	lib/charset.c
 F:	lib/efi*/
 F:	lib/u16_string.c
+F:	scripts/check_efi_runtime.sh
 F:	test/lib/efi_*
 F:	test/py/tests/test_efi*
 F:	test/py/tests/test_efi*/
diff --git a/Makefile b/Makefile
index b7e0cf5dc121..be37f63ad48c 100644
--- a/Makefile
+++ b/Makefile
@@ -1287,6 +1287,8 @@ ifeq ($(CONFIG_INIT_SP_RELATIVE)$(CONFIG_OF_SEPARATE),yy)
 INPUTS-y += init_sp_bss_offset_check
 endif
 
+INPUTS-$(CONFIG_EFI_LOADER) += checkefiruntime
+
 ifeq ($(CONFIG_ARCH_ROCKCHIP)_$(CONFIG_SPL_FRAMEWORK),y_)
 INPUTS-y += u-boot.img
 endif
@@ -2512,6 +2514,13 @@ checkarmreloc: u-boot
 		false; \
 	fi
 
+# The EFI runtime is moved without applying relocations and must work without
+# U-Boot proper
+PHONY += checkefiruntime
+checkefiruntime: u-boot
+	$(Q)$(CONFIG_SHELL) $(srctree)/scripts/check_efi_runtime.sh \
+		$(READELF) $(NM) $< lib/efi_loader/runtime/efi_rt.o
+
 tools/version.h: include/version.h FORCE
 	$(Q)mkdir -p $(dir $@)
 	$(call if_changed,copy)
diff --git a/doc/api/efi.rst b/doc/api/efi.rst
index ee1670d6eb81..2c4e5732a811 100644
--- a/doc/api/efi.rst
+++ b/doc/api/efi.rst
@@ -100,7 +100,9 @@ SetVirtualAddressMap() moves the runtime without applying relocation entries.
 Code finds its data PC-relative, but no pointer in the runtime may be
 initialized statically: efi_boottime_init() and efi_runtime_init() set them
 after U-Boot has been relocated and efi_relocate_runtime_table() adjusts them
-for the virtual mapping.
+for the virtual mapping. The build fails if the final image needs to patch a
+location in the runtime, or if the runtime references anything outside of it,
+see scripts/check_efi_runtime.sh.
 
 .. kernel-doc:: lib/efi_loader/efi_runtime.c
    :internal:
diff --git a/scripts/check_efi_runtime.sh b/scripts/check_efi_runtime.sh
new file mode 100755
index 000000000000..68db0b39c133
--- /dev/null
+++ b/scripts/check_efi_runtime.sh
@@ -0,0 +1,76 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0+
+#
+# Check that the EFI runtime still works once U-Boot is gone
+#
+# SetVirtualAddressMap() moves the EFI runtime without applying relocations.
+# U-Boot is linked with -pie, so every location that has to be patched when
+# it is loaded or relocated has a dynamic relocation. None of them may lie in
+# the runtime region, __efi_runtime_start..__efi_runtime_stop.
+#
+# After ExitBootServices() only the runtime is left, so it must not reference
+# code or data of U-Boot proper: efi_rt.o may not have undefined symbols, nor
+# read the GOT. The only exception is _GLOBAL_OFFSET_TABLE_, which i386 code
+# uses as an anchor to address its data, without reading the GOT.
+#
+# Usage: check_efi_runtime.sh <readelf> <nm> <u-boot> <efi_rt.o>
+
+readelf=$1
+nm=$2
+elf=$3
+rt=$4
+
+bad=
+
+# Print the address of symbol $1
+symbol() {
+	$nm "$elf" | grep " $1\$" | cut -d ' ' -f 1
+}
+
+start=$(symbol __efi_runtime_start)
+stop=$(symbol __efi_runtime_stop)
+if [ -z "$start" ] || [ -z "$stop" ]; then
+	echo "$elf: cannot find the EFI runtime region" >&2
+	exit 1
+fi
+start=$((0x$start))
+stop=$((0x$stop))
+
+# Entries of .rel.dyn or .rela.dyn: offset, info, type, ...
+relocs=$($readelf -rW "$elf" |
+	 sed -n "/^Relocation section '\.rela*\.dyn'/,/^\$/p" |
+	 grep ' R_')
+
+while read -r offset info type rest; do
+	[ -n "$offset" ] || continue
+	addr=$((0x$offset))
+	if [ $addr -ge $start ] && [ $addr -lt $stop ]; then
+		echo "$elf: $type at 0x$offset in the EFI runtime" >&2
+		bad=1
+	fi
+done <<EOF
+$relocs
+EOF
+
+# i386 has no PC-relative data addressing: GOTPC and GOTOFF relocations use
+# _GLOBAL_OFFSET_TABLE_ only as an anchor and never read the GOT. Any other
+# GOT relocation reads an entry outside of the runtime.
+got=$($readelf -rW "$rt" | grep -oE 'R_[A-Z0-9_]*GOT[A-Z0-9_]*' |
+      grep -vE '_GOT(OFF|PC)(32|64)?$' | sort -u)
+for type in $got; do
+	echo "$rt: the EFI runtime reads the GOT with $type" >&2
+	bad=1
+done
+
+# Symbols the runtime uses but does not define
+for sym in $($nm -u "$rt" | sed 's/.* //' | grep -vx _GLOBAL_OFFSET_TABLE_); do
+	echo "$rt: the EFI runtime references $sym, outside of it" >&2
+	bad=1
+done
+
+if [ -n "$bad" ]; then
+	echo "The EFI runtime must not contain link-time addresses, nor use" >&2
+	echo "U-Boot proper. Initialize pointers from code, see" >&2
+	echo "efi_runtime_init()." >&2
+	exit 1
+fi
-- 
2.53.0

