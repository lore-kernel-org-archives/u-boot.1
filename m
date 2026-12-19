Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B229C606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=uo8SksXx;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=imWe9zyF
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 58D7841223;
	Sat, 19 Dec 2026 09:43:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E6_B1I1GP9v1; Sat, 19 Dec 2026 09:43:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9101641206
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673413;
	b=FPw30xmFuX7ChmQdX6gy2hF3s8OZaZ0kvL//ZQLCP1+5W2Ie2mDOAsmEXzZXZEhWbta6
	 WDBzK2w5Y/vJ8fRZCOqFgAA1RnDDIg0TQB5QM3rI5EfIiK10AOutE6k1Rt5g+bVlsRm/E
	 5pK5+mDV5Txde7PTnmTGKwBcTdll6ylMO+Soj547MAREFevKRVuuoqtrWLDmaBq68ySob
	 9JFyBdPUPa23EPlhGQJ0Duzu68h7z+7OajUxQcbYkHwdZkklVMvz7zYx1OoDbRgjVwdEC
	 lQyfdVTMCdszjIXph8IBxNWCeLmcP8kGlg+NWXvow7QKJZt+Oakr1v3XjZKrC2Rcygg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673413;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=E4KlOOp1trorgv+CeZRpv/XiB0EmJSPL4TCVaWHB4wA=;
	b=aEePn049AiPcnZCetWZvEs/R5FJrflu8DLKUOj4fhU/PVwlv1R5zsNrF3PXJpTNd6cAX
	 p4vbtIlxu0X+REIYSrJwrDwpn61zaVt8oriTqWI7s2GujfRyylKlYGa7U3MNZJozdk24i
	 MoObuxd1kEG7D/XQ/HWB5seyYeuUG8l1gEbCU+bYU+xUQd35Cdc6rwhHOVbGtq8J/psPK
	 p/NCde6+p4fGq1CMQ7Id3chsiuC1154dSReOWYinWjBAwfR9YyS8ywgB0QRN6QUXnKaHK
	 S7hQfqJpsthD50nKcqR7+ePnBi92Hpy4UC1rwojtpF2ytqVL62kCqkp82FDveXONl1Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673413;
	bh=E4KlOOp1trorgv+CeZRpv/XiB0EmJSPL4TCVaWHB4wA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=uo8SksXxfnNCJ9NGqO0HpDYoRG+my48rSlS0wGre+0BtuukpREwBbWmfA6ZseWyNk
	 BywGyIy03NsTouuzlFcccd8WgwjKe86xvy0rD560ffr6/IhH2SjxEaUBvFhPE4Aeki
	 zcrFNpPoUJ5tewymAK0Pyg2rM9qG1Yi36q5Es8fTAqQfD3C1H4FvI0zvtgqKlDVQ9v
	 FGYQJRVJTRhqsxLjTnTs2sUFlpJtQ2+SUlTcr0TMdUJGXz/pxufHuHcYbWYA31CYKT
	 88F2VTnqEDw6TWlFvLkuFc5P4oxN9H+EmzFoNCu6pi2xHAoLiDakWQyHlJtEpyDe+d
	 ObpG39gUkuX8A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9101641206;
	Sat, 19 Dec 2026 09:43:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 805D6E4E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6627D606B3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9VlDwB-2U74C for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 359D26068F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=imWe9zyF
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 359D26068F
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:29 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4ecce8cff9aso1459299f8f.1
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673407; x=1798278207;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E4KlOOp1trorgv+CeZRpv/XiB0EmJSPL4TCVaWHB4wA=;
 b=imWe9zyFbuP9wgeXkqXVTHiRxQqHtC+xkRYzQurLR2F6nbdLraH3x/Z9E7QAvK1JOR
 MPDa64w0DGTzUkWnEVeB9MClccqBTYc2YIbQSsZ5ryGnV943sEqn9KoSfn7+tSpE44rd
 +A42E0DRZeKEOgCzSD8o4E2ONX4V3E2yzMEJElhslHwX6sC2DPdOgh/fm79dj4keAB4x
 ArIMu3FLuaPxlvP344X/MlDabx80tduQTcULbNaT4bHNePFSysA2lujLQo3TFcCGB1Q0
 BiWFXcuoyU4Fnjq1lsupx1GSAq+JzKnhR7Z1q2pJgqS6yelflFoT4lnq3NjTG5lmxsux
 T9xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673407; x=1798278207;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E4KlOOp1trorgv+CeZRpv/XiB0EmJSPL4TCVaWHB4wA=;
 b=IAi/X0Q8Axy2uIcfyU7jyVi4PICHVv4JDo+UR2S6fClh/De1IXIbwlPJ5eTA00/tFG
 WwXxyBK4X43yt2J7r8fHF/5IUESNKccikFOWBQ1OfQEw0HaUjfEW4nPoelk12vh0GVl4
 /Qp7GLKI7nzwAPMb8yzPXziTpVqlb5+6d8JhYozu2kSTwwGAQcbuGvZi7R4r4gfdnvAC
 fEE4/jUzXJ1rXaTUnOCMlrFHDHkqdoXzlVrtcvlKeSht4AoSYsNYHsGdEFirAXscox+/
 cEKAxuKVBWK7mFtYOOhg8NWRQ9NoRDYvEJ4EiErIONzKJEiFPOMMjnZ9/qbo+8xUl2yp
 Yybw==
X-Forwarded-Encrypted: i=1;
 AL+hErGa9st/UHf2zqPlZOCoa9EgdE41FwF4erad8U7iGQHRV6hn6nOhBkuIKMJH+iVUocSAK1LDHEA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEG5O5Cx0qYUr8GUzOWAhjyYzMzeOePEZ3/qrQtnH4ANKG6mWe0
 OrmqDEllk0c6gwuKU2zci4a1ZgSp79lN4J2iP+nkRz/X93inierCKNHlTTJCSvN0CYc=
X-Gm-Gg: AZFdTZdofFIid/5ZI7cE15VAMYjlHt0WfCfFbYUEzM2ADtgrzKdz8AkVW9XqIxs4ZKb
 yVmxhSwe01ozKO4LESZMi6pL29jb+CVDrm58E8WzKEzh6iJltiM/wT5KNJc/Icbwyg74L+j1+hL
 qnWg6+knG1oHzSvRUB3ji+SogdzAHFCfLsV9dJ7olBEwLNZXo6lEzIR1Q55mLVhikamNq41UKkG
 bmc2Etotfivs7ZYS0G552sBHwsdlumik0wObREEgITkUkg9zPByOTQMhmLskdCk1meE1VseqaVf
 mIJvNpsvwthngGoURmh5am9jSiEjDA9DuKacXoum8g+odOT8s7CZvtlBxE63G/oseKj+AEaUx/C
 pQPeLD0vNjPFG+coATYkhz0QfUmO0r4H7FLaJAZ+emkvEvLP0Pae8zyl3UMzdmRgQeDVrP4nM3c
 SaQu2WwwlytS/ST7QxSZpBn1hM78h+ksnj1xG7oQyuGoTAp9qvk6lJxPJJ6eOjFyk3g/3Tt5WDG
 hABO9NuqeQaIBg1BsWQVxMOqltD410lZoWDDHV79nWZVwNsgQFWDWgD1Pww79wgMEaWgNX5FXsv
 l/naqgElfmhEWgQwAMVdeYdzsSSSKcfFw/xgY195jEbA/C6sSWWsN705gsNek5dQwm2ZzpEo3GE
 jT+XEgLn4KW5tIzxsXYpe+29SqWCrzZJqiXyHYjkna6/2BzBVuZ0GzMlfyU7fB2ysHAWr1DZwS5
 wDVURW15zrHyCvOkTy4Exoc3bf6/cuw53Ub10D7sY5/cyp/5kuQylvgK9z7R/z1nThcES6K34kx
 1s2vnIssBleuCOgWhA5IAgo6c0w3eiK7hBnchOIvoaINEOjsHTn1cR4la5TRw1DN6NDQdAci1RQ
 plogTKoUE38OAxwPYmdfzdCEhrnTyBqRjqWvu8b897Ga2f/b42W5h7pXqPixdvRwxhfXDZ9XRms
 qF7+H/4bP39jCtcMgYtGFB0KVc3knNRRvMXCAoBXxyaCyyrNymlfpy+VxLAuIjqBhd7+l1+ihJS
 5LUjaENC6nMw==
X-Received: by 2002:a05:6000:26c1:b0:4eb:b329:ea72 with SMTP id
 ffacd0b85a97d-4eef5a4a031mr1570909f8f.21.1797673407234; 
 Sat, 19 Dec 2026 01:43:27 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:26 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 10/22] efi_loader: Move the runtime data of efi_boottime.c
Date: Sat, 19 Dec 2026 11:40:55 +0200
Message-ID: <20261219094219.1582403-11-ilias.apalodimas@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Continue moving runtime services to their own self contained .o.

The system table, the firmware vendor string and the list of events
live in the EFI runtime region. Move them to
lib/efi_loader/runtime/efi_boottime.c, together with the FW_VERSION and
FW_PATCHLEVEL definitions the system table needs.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 lib/efi_loader/Makefile               |  4 ----
 lib/efi_loader/efi_boottime.c         | 18 ------------------
 lib/efi_loader/runtime/Makefile       |  5 +++++
 lib/efi_loader/runtime/efi_boottime.c | 27 +++++++++++++++++++++++++++
 4 files changed, 32 insertions(+), 22 deletions(-)
 create mode 100644 lib/efi_loader/runtime/efi_boottime.c

diff --git a/lib/efi_loader/Makefile b/lib/efi_loader/Makefile
index d4cd69c3eb71..d2ceaddf15f1 100644
--- a/lib/efi_loader/Makefile
+++ b/lib/efi_loader/Makefile
@@ -8,10 +8,6 @@
 
 asflags-y += -I.
 
-CFLAGS_efi_boottime.o += \
-  -DFW_VERSION="0x$(VERSION)" \
-  -DFW_PATCHLEVEL="0x$(PATCHLEVEL)"
-
 # These are the apps that are built
 apps-$(CONFIG_RISCV) += boothart
 apps-$(CONFIG_BOOTEFI_HELLO_COMPILE) += helloworld
diff --git a/lib/efi_loader/efi_boottime.c b/lib/efi_loader/efi_boottime.c
index bcb01c92cf44..95ad66d00985 100644
--- a/lib/efi_loader/efi_boottime.c
+++ b/lib/efi_loader/efi_boottime.c
@@ -33,9 +33,6 @@ static efi_uintn_t efi_tpl = TPL_APPLICATION;
 /* This list contains all the EFI objects our payload has access to */
 LIST_HEAD(efi_obj_list);
 
-/* List of all events */
-__efi_runtime_data LIST_HEAD(efi_events);
-
 /* List of queued events */
 static LIST_HEAD(efi_event_queue);
 
@@ -3999,21 +3996,6 @@ static struct efi_boot_services efi_boot_services = {
 	.create_event_ex = efi_create_event_ex,
 };
 
-static u16 __efi_runtime_data firmware_vendor[] = u"Das U-Boot";
-
-struct efi_system_table __efi_runtime_data systab = {
-	.hdr = {
-		.signature = EFI_SYSTEM_TABLE_SIGNATURE,
-		.revision = EFI_SPECIFICATION_VERSION,
-		.headersize = sizeof(struct efi_system_table),
-	},
-	.fw_vendor = firmware_vendor,
-	.fw_revision = FW_VERSION << 16 | FW_PATCHLEVEL << 8,
-	.runtime = &efi_runtime_services,
-	.nr_tables = 0,
-	.tables = NULL,
-};
-
 /**
  * efi_initialize_system_table() - Initialize system table
  *
diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
index 4daf855e9a4a..03be2d68d73f 100644
--- a/lib/efi_loader/runtime/Makefile
+++ b/lib/efi_loader/runtime/Makefile
@@ -5,6 +5,7 @@
 # Copyright (c) 2026, Ilias Apalodimas <ilias.apalodimas@linaro.org>
 
 rt-y += efi_runtime.o
+rt-y += efi_boottime.o
 rt-y += efi_var_common.o
 rt-y += efi_var_mem.o
 ifeq ($(CONFIG_EFI_MM_COMM_TEE),y)
@@ -21,6 +22,10 @@ rt-y += lib-u16_string.o
 # do not clash with it
 efi-rt-local := crc32 crc32_no_comp u16_strncmp u16_strnlen
 
+CFLAGS_efi_boottime.o += \
+  -DFW_VERSION="0x$(VERSION)" \
+  -DFW_PATCHLEVEL="0x$(PATCHLEVEL)"
+
 # Position independent code, which must not depend on anything outside of
 # the runtime: no stack protector guard, instrumentation or LTO
 ccflags-remove-y += -fno-PIE -fno-pie -fno-pic -fpic -fPIC \
diff --git a/lib/efi_loader/runtime/efi_boottime.c b/lib/efi_loader/runtime/efi_boottime.c
new file mode 100644
index 000000000000..fcc985684929
--- /dev/null
+++ b/lib/efi_loader/runtime/efi_boottime.c
@@ -0,0 +1,27 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * EFI boot time services, data needed at runtime
+ *
+ * Copyright (c) 2016 Alexander Graf
+ */
+
+#include <efi_loader.h>
+
+/* List of all events */
+LIST_HEAD(efi_events);
+
+static u16 firmware_vendor[] = u"Das U-Boot";
+
+struct efi_system_table systab = {
+	.hdr = {
+		.signature = EFI_SYSTEM_TABLE_SIGNATURE,
+		.revision = EFI_SPECIFICATION_VERSION,
+		.headersize = sizeof(struct efi_system_table),
+	},
+	.fw_vendor = firmware_vendor,
+	.fw_revision = FW_VERSION << 16 | FW_PATCHLEVEL << 8,
+	.runtime = &efi_runtime_services,
+	.nr_tables = 0,
+	.tables = NULL,
+};
+
-- 
2.53.0

