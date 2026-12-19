Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14041606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ABqZ9v1I;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qtKFhjdg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE8BE411DD;
	Sat, 19 Dec 2026 09:43:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eWqSf8b4j4gh; Sat, 19 Dec 2026 09:43:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 29D9A411F3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673408;
	b=djtzxfqLSpKopug7dLb2VjfVJAIQUouVJ4mzwUBc3ai6rLPCAB9VMVIl16N3LU0OBmPg
	 MYm/5Qltht/AonEKsiWll25v447IK9iut5gX1nLNmC5j0gnKqlUJIprFn1V4prFJ6uvpS
	 AYtdavz3vYqA4EQcm6o+8GeWusoZE8sZVHYhYme64gJ4CPPOH2o0nrIkYnfpQA/FVq73k
	 27XiXbuEqVf2ZAuinhVZESlamMLnHNC1EIhsLyjWgz7otMcgDmZYEJqWk5sujKKcGaKW3
	 FetDI3+QfUdE1SdK8qNyzB0VNmbCwzNaVP72GJwWuhsT0CSyh95XjEQ4Q7n9EP8LJqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673408;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=eRSDq8vZyt6DQEab28IEtpUiEkpn1X1zAa9B2eqf7k4=;
	b=XjNIEkx/R2Qcjp1cba5EIEU4410cKE0zFtpjKC0ExGKf9p7KYFl11qGW4SNR5wEcBNK+
	 H3VGbecIlUDitFE0UXfgs5CUc1xFcvlMV6BDkP9nkSgyELXYtm0eA47Bqsk9mhaXgc75D
	 OrtcqoSmvFQJwrUowL2fwHABPfUoayhkCbloQGzSIz40+UqcEdrFKIucFEUVaRxW5W4Ee
	 e0OTE5cK6arIF5u0x13j3gstyPqQSsaZN6PRK0WBc2F9Xiurdym+2PBAD7/aOF3x7dt/t
	 rdo7RONelDeIaZ02iImpsuFQJu587ebsabstJUF6AXXgf+Z3GoXChthzU272wXVbtSw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673408;
	bh=eRSDq8vZyt6DQEab28IEtpUiEkpn1X1zAa9B2eqf7k4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ABqZ9v1IYh+om/x3cBIee/uo19nw+/tpPLi++9TrFx9Ep0CgFEdB1VgnPEqVfDNjb
	 oIgehYetTI4y1CGNrn95edGyxPQlga0fCyZo+B7UpOTuGy9SZ7BKA6bbi0pq9bOaEY
	 rkqW9y6G0mhzi9+AndXsWgkHemtcWBB2fCD+GE4Khru7jCCmdeXGuEJeNangsTWIjr
	 F7kDjn0hIm7Zg8+oFWoeDKH5uO5a8owdnPax4neymhxpkl3m+nv/7HkKSb7LXgdkUN
	 9aieNUs841EFY9WqDI+uSWmxP82029i3KrBCuBEKXngm2aV11zT7hhQqXabbMdDIux
	 NKCxW0ws3gAcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 29D9A411F3;
	Sat, 19 Dec 2026 09:43:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8915A1A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 78D16400B7
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8zhSbYCBUqZA for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 63C9840063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=qtKFhjdg
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 63C9840063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:25 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso1755784f8f.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673403; x=1798278203;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eRSDq8vZyt6DQEab28IEtpUiEkpn1X1zAa9B2eqf7k4=;
 b=qtKFhjdgIalCmg0swUsn/V0dsTjf+vWuIiDbS5B0Ao19AAZ1FkKG7TQmMRKSyyT7+B
 TSjRXHESAYFO1zN8dW0hKUQnrBApijxOpchjt8zDEUCzdXzPzWJzutj8DgfAd4TE6H8i
 HY7LlSOxvVDcpNUHx4btq14LLGKWdMURBeKcINlejV0IrwY9VGGPn3RIZNMOki6TjW9b
 LCI5VaSdvI4gxodWgo4s9HSapgXdFUGzR6E/0048crbX8ufc498iBXhbxxjIrJwbWkzD
 8Gj9bjXYw06WMIl8Cie0v1dV/tQnh2Tby3tGBQWp6ql4kAL76WM2Zs/kEJWRpLiyqKnl
 1WLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673403; x=1798278203;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eRSDq8vZyt6DQEab28IEtpUiEkpn1X1zAa9B2eqf7k4=;
 b=NbMKRrQDkCRqpb113lv/BPQAHpXyz0/YNZ3naZGJNQIlFozHRnt/4wzlsE6P3zQXCZ
 QvLgwUXeeR8Xd/KW3Mx2r+9P/fTXNHPVP7LDNYIVbuRjTb6NgpMpDbnJlFvVb8jsNFu6
 DSFrzSPJMS9jcfb5Fp8dDXwOSyg8uXQt7A4AVbaXXWTp620G9sOZKOybmDau7ce0GtMl
 nG2vBTPFnq/CQ/K5cKaiycY87kKA1FQMooNqV6yDI8XDYRcCqfMqaMyV69i1DJXsLK/s
 JljPE5wwyUpEzMD+zCtptwK9WI/6ux5kZfYGHxCpkm1GnN0EM3XPTpngP1Ov5zEFd8Ze
 e9pw==
X-Forwarded-Encrypted: i=1;
 AL+hErFn+xwsMmwLMOu/bBEiCqAK85KwaWdAW5DgbQf7921QKo4sGt/WZFbWOakNqzZpPbEnjShq4oQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uElf6ehhJlnNthtQNVF9JGGYT1CnLLajBPPSJqpGmMa3H5Vi0X3
 BmXGIEQQtimHd//9gPKj272IyrVdP6prpgfs1F221obnNrP8oBimOUAL6+3evRgpS7oeAe2UV+P
 g7p7IA3U=
X-Gm-Gg: AZFdTZe/wXFwOTnU7gweyEZ6RYpJWu2yjoj/TOuql6mSgORhNXaNT110nztrAtMZ1K/
 48LTxqUelOrH6peQGBnUY4BcyT/71b8+I3UXYoA54L2fsBobPPp/0uow9xaXnvacF4wXT9exd/5
 RqPDhmFSfKex3NkDEUT/iw8aYr9+f3gax99EziacuxGVyZFLmyXOmAF94DUV513GThm2KiVjH2c
 viFpiuy/DGnTqSv5LVqEXU1+DY+helyy+bgQgnc2WK8bNvqjgGGyx+3UF5XZVNi4ttq1KSoWUQH
 rXK2n+dVVRrU1l6H3TwY26bJxFBOYH6NibVSnmJm2liokrStqeWOJwBJYx57dSP/JMVVGKnpZDT
 cvef13G72djzMmsAnP55Pd7Bg4EoVfDYIF7H1oMAHEJzny7+cmdjkcqEsc7b7LPq/AJQOEq6ESa
 hDNR1sVUQLJuXxZV5fnuDXEYvUC3om8juDcSa3/JE1feAPnaYbT3OJDZCTX448JvWx0BWm5u8Qz
 Sv6ZIOBWbptS3XBYMOFRaWwLgNFnpOOcixgB2GYuRYgmeWvsXtwO3j7gJfD+9d7PyvT5KIsdZkv
 MrTB5j6nR3qUVRlK2H8EORtyVpvIRqLk6akI1ngXrlwji0To23/AddU3Ms8KF7qomDiSlxivaQq
 2LJVa1JGGlqPbFOHNUbmYJJZtN7qYmJUBV6E5veHKnzISPbI8CNPd4rOJgmx9pIGCe+5VIzuJfR
 vUt7xtuBN/LTGcz2aLQFe82WXfeD+UGOrFH7Qs5x6RDApYUp3lHD+xxtkgpHpvLOXOgaXIPgLcK
 H5UOVotTJxnM/zlyuF0ipwjYZzw84tJio5RCf7nCa4b8VX3D/UXT+Yyduf0GhlpiIdKqfzQ4qDr
 Z+E870els+26uhzwIpSXPYUAQU1u6LYaxhNjDUMOu2sfwRx7slYebM0+B+7el1kz4K2OZ983nsx
 9MFNddjcAcWcHlaLtClEoddy6XtuyNACPZoucHnDxdr6HJWbDKGrnWz5rL9d/V6AzpDxLLjYnev
 VKq4uhX23nfw==
X-Received: by 2002:a05:6000:178f:b0:4d5:a2ed:6764 with SMTP id
 ffacd0b85a97d-4eee285a523mr2000289f8f.46.1797673403415; 
 Sat, 19 Dec 2026 01:43:23 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:22 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 09/22] efi_loader: Move the runtime part of efi_variable_tee.c
Date: Sat, 19 Dec 2026 11:40:54 +0200
Message-ID: <20261219094219.1582403-10-ilias.apalodimas@linaro.org>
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

Move the runtime variable services of the OP-TEE backed variable store
to lib/efi_loader/runtime/efi_variable_tee.c.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 include/efi_runtime.h                     |  3 ++
 lib/efi_loader/efi_variable_tee.c         | 47 +------------------
 lib/efi_loader/runtime/Makefile           |  4 +-
 lib/efi_loader/runtime/efi_variable_tee.c | 56 +++++++++++++++++++++++
 4 files changed, 63 insertions(+), 47 deletions(-)
 create mode 100644 lib/efi_loader/runtime/efi_variable_tee.c

diff --git a/include/efi_runtime.h b/include/efi_runtime.h
index 2ff5856ad0d9..b11abe7e9a72 100644
--- a/include/efi_runtime.h
+++ b/include/efi_runtime.h
@@ -74,6 +74,9 @@ efi_status_t setvariable_allowed(const u16 *variable_name,
 				 const efi_guid_t *vendor, u32 attributes,
 				 efi_uintn_t data_size, const void *data);
 
+/* Defined in lib/efi_loader/runtime/efi_variable_tee.c */
+extern const u16 pk[];
+
 #endif /* CONFIG_IS_ENABLED(EFI_LOADER) */
 
 #endif /* _EFI_RUNTIME_H */
diff --git a/lib/efi_loader/efi_variable_tee.c b/lib/efi_loader/efi_variable_tee.c
index 6a1fa39bb6f3..559ddf523890 100644
--- a/lib/efi_loader/efi_variable_tee.c
+++ b/lib/efi_loader/efi_variable_tee.c
@@ -20,6 +20,7 @@
 #include <efi.h>
 #include <efi_api.h>
 #include <efi_loader.h>
+#include <efi_runtime.h>
 #include <efi_variable.h>
 #include <malloc.h>
 #include <mapmem.h>
@@ -38,10 +39,8 @@ static const char *mm_sp_svc_uuid = MM_SP_UUID;
 static u16 mm_sp_id;
 #endif
 
-extern struct efi_var_file __efi_runtime_data *efi_var_buf;
 static efi_uintn_t max_buffer_size;	/* comm + var + func + data */
 static efi_uintn_t max_payload_size;	/* func + data */
-static const u16 __efi_runtime_rodata pk[] = u"PK";
 
 struct mm_connection {
 	struct udevice *tee;
@@ -902,50 +901,6 @@ out:
 	return ret;
 }
 
-/**
- * efi_query_variable_info() - get information about EFI variables
- *
- * This function implements the QueryVariableInfo() runtime service.
- *
- * See the Unified Extensible Firmware Interface (UEFI) specification for
- * details.
- *
- * @attributes:				bitmask to select variables to be
- *					queried
- * @maximum_variable_storage_size:	maximum size of storage area for the
- *					selected variable types
- * @remaining_variable_storage_size:	remaining size of storage are for the
- *					selected variable types
- * @maximum_variable_size:		maximum size of a variable of the
- *					selected type
- * Return:				status code
- */
-efi_status_t EFIAPI __efi_runtime
-efi_query_variable_info_runtime(u32 attributes, u64 *max_variable_storage_size,
-				u64 *remain_variable_storage_size,
-				u64 *max_variable_size)
-{
-	return EFI_UNSUPPORTED;
-}
-
-/**
- * efi_set_variable_runtime() - runtime implementation of SetVariable()
- *
- * @variable_name:	name of the variable
- * @guid:		vendor GUID
- * @attributes:		attributes of the variable
- * @data_size:		size of the buffer with the variable value
- * @data:		buffer with the variable value
- * Return:		status code
- */
-static efi_status_t __efi_runtime EFIAPI
-efi_set_variable_runtime(u16 *variable_name, const efi_guid_t *guid,
-			 u32 attributes, efi_uintn_t data_size,
-			 const void *data)
-{
-	return EFI_UNSUPPORTED;
-}
-
 /**
  * efi_variables_boot_exit_notify() - notify ExitBootServices() is called
  */
diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
index 18e50b45dac9..4daf855e9a4a 100644
--- a/lib/efi_loader/runtime/Makefile
+++ b/lib/efi_loader/runtime/Makefile
@@ -7,7 +7,9 @@
 rt-y += efi_runtime.o
 rt-y += efi_var_common.o
 rt-y += efi_var_mem.o
-ifneq ($(CONFIG_EFI_MM_COMM_TEE),y)
+ifeq ($(CONFIG_EFI_MM_COMM_TEE),y)
+rt-y += efi_variable_tee.o
+else
 rt-y += efi_variable.o
 endif
 
diff --git a/lib/efi_loader/runtime/efi_variable_tee.c b/lib/efi_loader/runtime/efi_variable_tee.c
new file mode 100644
index 000000000000..335879dd8094
--- /dev/null
+++ b/lib/efi_loader/runtime/efi_variable_tee.c
@@ -0,0 +1,56 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ *  EFI variable service via OP-TEE, runtime part
+ *
+ *  Copyright (C) 2019 Linaro Ltd. <sughosh.ganu@linaro.org>
+ *  Copyright (C) 2019 Linaro Ltd. <ilias.apalodimas@linaro.org>
+ */
+
+#include <efi_loader.h>
+#include <efi_runtime.h>
+
+const u16 pk[] = u"PK";
+
+/**
+ * efi_query_variable_info() - get information about EFI variables
+ *
+ * This function implements the QueryVariableInfo() runtime service.
+ *
+ * See the Unified Extensible Firmware Interface (UEFI) specification for
+ * details.
+ *
+ * @attributes:				bitmask to select variables to be
+ *					queried
+ * @maximum_variable_storage_size:	maximum size of storage area for the
+ *					selected variable types
+ * @remaining_variable_storage_size:	remaining size of storage are for the
+ *					selected variable types
+ * @maximum_variable_size:		maximum size of a variable of the
+ *					selected type
+ * Return:				status code
+ */
+efi_status_t EFIAPI
+efi_query_variable_info_runtime(u32 attributes, u64 *max_variable_storage_size,
+				u64 *remain_variable_storage_size,
+				u64 *max_variable_size)
+{
+	return EFI_UNSUPPORTED;
+}
+
+/**
+ * efi_set_variable_runtime() - runtime implementation of SetVariable()
+ *
+ * @variable_name:	name of the variable
+ * @guid:		vendor GUID
+ * @attributes:		attributes of the variable
+ * @data_size:		size of the buffer with the variable value
+ * @data:		buffer with the variable value
+ * Return:		status code
+ */
+efi_status_t EFIAPI
+efi_set_variable_runtime(u16 *variable_name, const efi_guid_t *guid,
+			 u32 attributes, efi_uintn_t data_size,
+			 const void *data)
+{
+	return EFI_UNSUPPORTED;
+}
-- 
2.53.0

