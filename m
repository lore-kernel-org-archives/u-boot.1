Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B261606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 00:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ln/ubxc6;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nag7VfVt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CDA3540629;
	Mon, 14 Dec 2026 00:18:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N8hUNgxWRfrF; Mon, 14 Dec 2026 00:18:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B6801405C9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797207512;
	b=NLSsGYSGpb6qU3AF78Ns6r/4W7ihaMUYOwZ5cJKu2aJUmrGqBnewK1esrE8CM+t+gpjX
	 JsMFRSZESU4stctuxxGNTceBSVKSe2jACUZvpz9Scj7CfJlMtcMmI7DzQELJtLdu2tJ9v
	 yt/u905Uy0aMTw2Z6QgL9Yy+nF/73MMxewBqBSAJhCxry4tFgYM3TBhGvj604L5h+r9ZQ
	 prm+snsRjL1TKiR7CANJHV5eilbhvCr+Tc9x5AUQNAA/XCYeqdyV7twloSQ7A7eRNKO1v
	 U2t4cCTHhEiVRC9trMx4XkevKf5dOo3/wS07MI47NFWBw/kp9zSoWg0pK5fnc4RKF7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797207512;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:Mime-Version:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tySWeUiKjD3N+CX36TVn8HYvO2xRD71Byyk7WmhdKio=;
	b=cFLLvrLAD0fs/TjN3JDk71/6dPR1NzTF7CyhrcUv8VTWREiXkC4n3crOCM46UQR4WX3N
	 S3FqZfAKy8KKLjxDX3q2E4aDu8zneV8Pb0Z9439D6jhpoKDqSR7qxN4lXo/nNyeI1Odo+
	 RHQW1MR8f4+H9BF2awcne2ZXZ1IUOtHY201FMGw9pwaAA4mukyhSYliixxcul1iqxBZh/
	 wKCE2j5cmSHHmEWc+s98LfDzi2USLN3ib8xjmk8w9wZ6d8DRcdGpJQos/UORg4TmUtQ1g
	 XiF8oZdAdjwxg77z4zsJdG6KCVENBuJ6/OMHpKv8k1uolF4XhT8rIRzQe3pjXNral4A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797207512;
	bh=tySWeUiKjD3N+CX36TVn8HYvO2xRD71Byyk7WmhdKio=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ln/ubxc6Pfzo5q+k6gHeeU7PEmPsNqYE+SaBV7eL726m1PTnEKSGfT2BlhcuTXJNE
	 vphP/n0LxEFlLsCu7IQEhDWm6/0JRhluyyPhczJkqEgcSdmjworfWLSRKvqrI5O47t
	 R1VI071+Xq/da0Pd51t/uoJI5kRS8SPVacTbUGE+jSwRkqGU2ffYfz4CQQvabiFrie
	 EOmueeJk8xY/pa+E2O1/8N0PEpSdlP0dqdIhqzWJIeYjfqoku509++5Yz1cpxrMc2l
	 fShh/CQgcFlGIf2jBUgXS5zrziu/7N0Nk34Ba+zqHHlztyrp2GBqaLl4xu6oR8TSiE
	 0PHcYD7EL+14g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B6801405C9;
	Mon, 14 Dec 2026 00:18:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E56FC762
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:18:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CB47A80E45
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:18:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4rQWgX2WNSKV for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 00:18:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 70B4A80D8A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::548"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::548; helo=mail-ed1-x548.google.com;
 envelope-from=30zufawkkbhw5aegjaffq8gg8d6.4gem-3ggldaklk.m-3ggl-hjgb64l.gj8@flex--dimorinny.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=Nag7VfVt
Received: from mail-ed1-x548.google.com (mail-ed1-x548.google.com
 [IPv6:2a00:1450:4864:20::548])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 70B4A80D8A
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 00:18:29 +0000 (UTC)
Received: by mail-ed1-x548.google.com with SMTP id
 4fb4d7f45d1cf-6c413d329a7so872512a12.0
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 16:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797207507; x=1797812307;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tySWeUiKjD3N+CX36TVn8HYvO2xRD71Byyk7WmhdKio=;
 b=Nag7VfVtasI42ZZVBZJIVsBJ8D+tS9/0RwgJBQvbg8DZfJOhg0zbH7FiFMPIXk6gm+
 vwsYfEOfltM4u2kz/9IrxbWKHrzBPrdEiaBkblZ9q8IM99LIvDhX/iY0OrLFkU/EcjAa
 nljJXuuQboCkH6j2ZT8tQ2cRGY1Eoj2O4XmFFiEc/Z7InymyU54wsDWT70gZLxlgytk4
 k0lXa5/0+CCYUOEwaOJfuxlb/vHbZd+W/HMdTmQKf493MCQnJirKN/0792wUbllhWRAF
 s/5eqHSfNziwK9KRhY+/mMjy2fJOlJ0nsyNdqC5B3b0bp4Pa8o8ePMN11Sor9w8rDsna
 gtnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797207507; x=1797812307;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tySWeUiKjD3N+CX36TVn8HYvO2xRD71Byyk7WmhdKio=;
 b=bCsrC0JCZxq8ypGHpvDUMqpw4+CzfiiEqJANByz+Hueu1jHR0NANDxt7GGpTapRE4l
 FC3G/vT7ld6KItoR7wQWNtQGfzLYXvrEVBXnYzgMRxncewNyffUGwvFoQSIxQ6nV7/IR
 Yx0M3aMhpHqtCrv9ceKt89cxkSdtXNSMB20QtMbketCRLzj43YBxL0VbiimCBpjXp4Ub
 Nv3KnPSrjmd8A8X+yQA0M1fhOtJ/xrvaccHA21/wF313X5T9ycDl8AtgxHgSJMKj/5O3
 BQ9KXN0J0gImT/2WGjmzgVPaTzR7TZ8cREuWZXRDOS2ztZ7CbW1LwE2QYWrSlSjd9DpW
 2lUQ==
X-Gm-Message-State: AB4q+uGPigRUTr0gYuE6Pp45K3wQO6H9wDi80BKqqSZHf9t9XiMgqG3Y
 Ub+UGzm7Ud0bFIIOPfKDbK7s4eytpk/DnIKZU3sU7tMG8cU/HyXhw9+euwMekjalQQMsiqvP2l2
 1vcXqegRDExI7uPvTMBNr8uLm/cYJn+xqyYauE+3zcDVc5RPw/VBz1aU2mLWKGVYthVcusiPd6n
 pH7IT2plgUk2HBx9RYT6siFr4ZdTQlxuLYmscSBwE803ueLlvC3IpPkYZBXhEITL1r
X-Received: from edeu2-n2.prod.google.com
 ([2002:a05:6402:a6c2:20b0:6bb:1eb9:b32a])
 (user=dimorinny job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:c88e:10b0:6ba:668c:ad92 with SMTP id
 4fb4d7f45d1cf-6c30825754amr1977293a12.21.1797207507065; 
 Sun, 13 Dec 2026 16:18:27 -0800 (PST)
Date: Mon, 14 Dec 2026 00:18:26 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214001826.3159927-1-dimorinny@google.com>
Subject: [PATCH next v2] doc: uefi: Add Android GBL protocol documentation
From: Dmitrii Merkurev <dimorinny@google.com>
To: u-boot@lists.u-boot-project.org
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, Ji Luo <ji.luo@nxp.com>, 
 Ram Muthiah <rammuthiah@google.com>, Dmitrii Merkurev <didika914@gmail.com>, 
 Dmitrii Merkurev <dimorinny@google.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-27.1 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add doc/develop/uefi/gbl.rst with a short overview and the kernel-doc
output for the Android Generic Bootloader (GBL) headers under
include/efi_gbl/, linked from the UEFI and Android doc indexes, and
register it under ANDROID GBL in MAINTAINERS.

Link: https://android.googlesource.com/platform/bootable/libbootloader/+/refs/heads/gbl-mainline/gbl/docs/
Signed-off-by: Dmitrii Merkurev <dimorinny@google.com>
---
Changes in v2:
- Drop the lib/uuid.c GUID name entries and test/lib/uuid.c unit test so
  GUID names are added later behind each protocol's Kconfig switch.
- Drop patch 1/2 (already applied to next as commit d0935e582480).
- Add the upstream gbl/docs/ specification directory link and note
  production protocol requirements (Boot Control and AVB).

v1: https://patchwork.ozlabs.org/project/uboot/patch/20261124211914.3088229-3-dimorinny@google.com/

 MAINTAINERS                |   1 +
 doc/android/index.rst      |   3 ++
 doc/develop/uefi/gbl.rst   | 100 +++++++++++++++++++++++++++++++++++++
 doc/develop/uefi/index.rst |   1 +
 4 files changed, 105 insertions(+)
 create mode 100644 doc/develop/uefi/gbl.rst

diff --git a/MAINTAINERS b/MAINTAINERS
index 9fe9534d1f1..411a8c371c2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -125,6 +125,7 @@ F:	test/py/tests/test_android/test_avb.py
 ANDROID GBL
 M:	Dmitrii Merkurev <dimorinny@google.com>
 S:	Maintained
+F:	doc/develop/uefi/gbl.rst
 F:	include/efi_gbl/
 
 ARC
diff --git a/doc/android/index.rst b/doc/android/index.rst
index 225d6f125a9..ac04f6944a6 100644
--- a/doc/android/index.rst
+++ b/doc/android/index.rst
@@ -12,3 +12,6 @@ Android-specific doc
    boot-image
    fastboot-protocol
    fastboot
+
+See also :doc:`../develop/uefi/gbl` for the UEFI protocols used by the Android
+Generic Bootloader (GBL).
diff --git a/doc/develop/uefi/gbl.rst b/doc/develop/uefi/gbl.rst
new file mode 100644
index 00000000000..40d77304df4
--- /dev/null
+++ b/doc/develop/uefi/gbl.rst
@@ -0,0 +1,100 @@
+.. SPDX-License-Identifier: GPL-2.0+
+
+Android Generic Bootloader (GBL) Protocols
+==========================================
+
+Overview
+--------
+
+The `Android Generic Bootloader (GBL)
+<https://source.android.com/docs/core/architecture/bootloader/generic-bootloader>`_
+is an open-source UEFI application (``gbl.efi``) from the Android Open Source
+Project (AOSP) that standardizes Android and Fuchsia boot, Android Verified
+Boot (AVB), A/B slot selection, and Fastboot across architectures.
+
+``gbl.efi`` runs on top of UEFI platform firmware (such as U-Boot's UEFI
+subsystem) and relies on standard UEFI Boot/Runtime Services alongside a set of
+stabilized GBL-defined UEFI protocols for board- and SoC-specific operations.
+For development builds of GBL, all custom GBL protocols are optional so
+firmware can implement them incrementally. Production builds require the Boot
+Control and AVB protocols.
+
+The canonical upstream protocol specifications are maintained in AOSP under
+`gbl/docs/
+<https://android.googlesource.com/platform/bootable/libbootloader/+/refs/heads/gbl-mainline/gbl/docs/>`_
+(starting from `efi_integration.md
+<https://android.googlesource.com/platform/bootable/libbootloader/+/refs/heads/gbl-mainline/gbl/docs/efi_integration.md>`_).
+
+Protocol Summary
+----------------
+
+================================  ========  ====================================
+Header                            Revision  Purpose
+================================  ========  ====================================
+``efi_gbl/avb.h``                 1.0       Android Verified Boot board
+                                            callbacks, lock state, rollback
+                                            indices, and persistent values.
+``efi_gbl/avf.h``                 1.0       Vendor DICE handover and
+                                            Secretkeeper key for Android
+                                            Virtualization Framework (AVF).
+``efi_gbl/boot_control.h``        1.0       A/B slot queries and active-slot
+                                            updates, one-shot boot mode, and OS
+                                            load handoff.
+``efi_gbl/boot_memory.h``         1.0       Platform boot and preloaded
+                                            partition buffers.
+``efi_gbl/debug.h``               1.0       Fatal error notification prior to
+                                            system reset.
+``efi_gbl/fastboot.h``            1.0       Vendor Fastboot variables, staged
+                                            payloads, and OEM commands.
+``efi_gbl/fastboot_transport.h``  1.0       Custom Fastboot transport channel
+                                            (e.g. USB or serial).
+``efi_gbl/os_configuration.h``    1.1       Android bootconfig and kernel
+                                            command line fixups, device-tree
+                                            and overlay selection, and FIT
+                                            configuration selection.
+================================  ========  ====================================
+
+Common Definitions
+------------------
+
+.. kernel-doc:: include/efi_gbl/common.h
+
+Android Verified Boot Protocol
+------------------------------
+
+.. kernel-doc:: include/efi_gbl/avb.h
+
+Android Virtualization Framework Protocol
+-----------------------------------------
+
+.. kernel-doc:: include/efi_gbl/avf.h
+
+Boot Control Protocol
+---------------------
+
+.. kernel-doc:: include/efi_gbl/boot_control.h
+
+Boot Memory Protocol
+--------------------
+
+.. kernel-doc:: include/efi_gbl/boot_memory.h
+
+Debug Protocol
+--------------
+
+.. kernel-doc:: include/efi_gbl/debug.h
+
+Fastboot Protocol
+-----------------
+
+.. kernel-doc:: include/efi_gbl/fastboot.h
+
+Fastboot Transport Protocol
+---------------------------
+
+.. kernel-doc:: include/efi_gbl/fastboot_transport.h
+
+OS Configuration Protocol
+-------------------------
+
+.. kernel-doc:: include/efi_gbl/os_configuration.h
diff --git a/doc/develop/uefi/index.rst b/doc/develop/uefi/index.rst
index e26b1fbe05c..ddee5d40877 100644
--- a/doc/develop/uefi/index.rst
+++ b/doc/develop/uefi/index.rst
@@ -14,3 +14,4 @@ can be run an UEFI payload.
    u-boot_on_efi.rst
    iscsi.rst
    fwu_updates.rst
+   gbl.rst

base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
-- 
2.56.1.987.g2ec0ab4260-goog

