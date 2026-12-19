Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1232606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g4GpfTXM;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=G2TST/X1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9B70C60684;
	Sat, 19 Dec 2026 09:43:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rtI_r1XwXIpB; Sat, 19 Dec 2026 09:43:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D4F0C6068F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673406;
	b=c2b28hDJSDH7+CWtj3n7mOZD3QAM7ks49uS5eaa5lz1z978Kx0eLOp/k2FunONNwpeJ7
	 J0N4zqzlWdbaQKyX5xDgd653+c/0/pZKKMw/9J/mRkWpab5BD7sSg3zNgrmSlb29tWgWN
	 +YzdFkwSLrUssCmnOJ1Xyfcqyeg5NRoP+fo1ITcRZXETjuHSo2UROuT8mgJuW/u9ipetF
	 NeZhdYZ00GE8y9D/p9EhpZir2k10Gb0lpAs/MKmXZJbzhNlkFZoqGjEi/A9AI4DRhOfaE
	 ou9meX0tDsbPmCnmjLqcETmHeMjXhBrWPBgeGwLAxSJFt42wpeZtSXewUhSeQiT3I3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673406;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=NIJFWfp5fltj6eOV7tP1LVWuu03ijNFObfwObLClJRU=;
	b=tOpsh24YmXByxQFkNpexrRwyjPMKNOiOQlz6wKtQgLNoQhyZV3ULEKccGrk7FkEEvEev
	 GTvh+tZRsf7R+eG+ARkcaBYDxhV7YE8KZtmiZRBho/USyYaDfEHG3rmIDje+KLntOesS2
	 /k7a4oU8rjVAQS64BZ3dQ790eQQhg8VIUUwS8A3tTEEFhagKikYTrLXSwIVYqyQMo3XBM
	 Up0lEN23VLApZLQmDHWGHvfuyCmKZTBqlyNdX8KDmVjLAdWSayn0NDYK6MJwt/dGg/PrV
	 lOrQX6+I5gllpWrtJeZOSD9j35hE++BsgNATzC0YOo2A1NpkifzJsQ/K3pSYgIKoKmQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673406;
	bh=NIJFWfp5fltj6eOV7tP1LVWuu03ijNFObfwObLClJRU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g4GpfTXMxDXug8v5pdHon7Qio5PtrC3Joj+Qb7trDCLh90rmFwondm/lYnYEi+Jfq
	 KTEJ7lmJPlXXyhXxqg0KY0MhkjyPtuS8w4cPCIaL02OHwEnstiac1HiGgTUzzniKpT
	 7o9J25otVp653WmAf6wttdmoa2xq4nMzcGBRCfRAfT1oDzBp1iJn1tNZJjgk53DAuI
	 Rzgely+5fgHyF5/6HWBj2ygoEQM3a7tlNdrMPdl4BBvdmjrSTkuivJv9QKRMluGlEB
	 s9qlBoj4wSp4z5lm1avohHr7Hdz3gl3aY3SV7lza5/C3mGjsLcsISPn3leIOAllYVF
	 H4R8somz70rsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D4F0C6068F;
	Sat, 19 Dec 2026 09:43:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E776C6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 546F240087
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uMHweS9GOech for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B350940063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=G2TST/X1
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B350940063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:21 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4eeb3dfef6fso289598f8f.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673399; x=1798278199;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NIJFWfp5fltj6eOV7tP1LVWuu03ijNFObfwObLClJRU=;
 b=G2TST/X1QbLwYB+VqiQ5YfaUgZJHAetU3qKClYsbb2G41lwUvQNsfwOBAODN8065vn
 +KeqVMVNA8FUj7J3rqkm9NVY5qF3yA+Xe0u2ea6jZtEAZfw7bto4r9MZkq/otOYohERc
 GWgf74HxeVLhnjK6f4n62t7Qd5OrMcfOw+11LmayUV1ks0erfCCMF2ikEwAgPO17VRMd
 fr7tXIW4prdQY0LW5G7Qga6l5RvdwpR6XS2afFG2y7byaz4LRclz9F9wOe2YwCLL4Ral
 GVkjeDj/YZCFBqEnZzT7uOe1XgaQppO1fMEiMOiERd0jPtEugLvI/2Rif/SFJF7qv9Eg
 +ihA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673399; x=1798278199;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NIJFWfp5fltj6eOV7tP1LVWuu03ijNFObfwObLClJRU=;
 b=S8BH49Xb8h3gI/4Cg3OwFfoXEcCVNQZVpz8MKlVv/J5sEefjHHokB0qCuftb72Vik2
 98Tyyz0cV//PQTH61g+p1vdLKxGm+uZG+kBeXPv96nqMKhywV0MbaB9CUF9WUXFkCr55
 zJi6blCm/GMrwNeU2IM1OjQVwgUtlldNJrTU2yUwVPitL2S+XOhY7r++G4P97W4yb7Q1
 8eMx2QXHYWDkl4UMj5F6J40+6QCWH/4wuekEiYx29sfRpqYfWRFoy8DAn0nkJV9C4Yta
 jeY997JVDBUqO6eQduLVj1GvqTQ/fAI3CsxKAfFxASutHCeBR098753ZyJapvOhBrcpP
 xo+A==
X-Forwarded-Encrypted: i=1;
 AL+hErHHXUOgs86AI7Ny3IEhAaOfTncBsWC70CM5rH0wQwheEsXif+MgWkI5PM/xMBQdICM17Kae3+Y=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGth/cB64EmQGpAsmiQ6ppR8ZlmjwHfTktSv8KZQNj7y5Om49uc
 8SNoC4W0VRp0kcnrH9TwHKlencmcXIKfBtUEcNidwuFhbwuT3DCOg/wTl2VCyEVQC+Q=
X-Gm-Gg: AZFdTZdSnXbgjx7UNV7obsq+359HcmP2B/u4GnexqB1XouZcdFsbcYf/IbbT+twhuk3
 oXytFUXhoSmrvh0xeXJSeoao1WGnajfehI7Nc4pISvk9odTiYxlVeK/U9sa3fIWDAV/PKue+/uM
 zHqvleYPyuXZZ9F33cO+dRs8Zsl/rLFLks1g4BkB/4qecbb0Iv5RA15MckXDXN6qlT8Nlfois38
 4mO9ykS3SNPgQSuNP4Ob07ra+NY4+Jv4+VUAHsvzAGww3Y8O9qjZ0bfocyF1fpz4o/3UoP9XgoQ
 KZc2GfRKz3c3G/2nvl53LGZwvf/AdM4rRs0iZBX3ufqs20xpYVeYpS8rxXXh940VC3KR8E2MUxC
 1ze5QugJowKEDOdKA7xYFn3XzHfj69oRGr0mcH0eDE51PVWnkKXE8D3+fmilAphmgn5HdEuZTNv
 ZO9tON5+MaqxdTCAasymTKzmvzPp/vhY8PDsYZG8jcWS765bvK4hiiZmG1+Kdjj2Y+bAm6lXPLd
 EI6jABRSoRP3bGOiPdptIEvS84bho2qxAKk5Qdi0xRveys/fwNQgslTf0sAWfB8zux9RzwHK36i
 LK5LJCkUC0HkddMMKwC9/tSVoaTpVfrNtdJY2FKyPcIrHcwUD5VJcCHwXv8rZUD8vxS1UVEDW4l
 RHh/N2dgqJJGq+UmQUAPQA4kUEgNwoOEKOIm3RdQxe2+Wk6AIZtfqszMdNdGaKVcFkGsDq2GYyZ
 lmR4lXkpz9jJhfM4VDw0YisTLPcLhaL9r3S260X+j6hVKDdh12chWRQuJt/qlNaAAelrBjZ7ZDm
 4/lCQLJnB6kve3LbnXSCKNwXcl6b6Vs5OJhX7VtbxS9JgUE9f8xVJIELk8KxkhflgyEWeKSJ/hk
 4yJgqzXJIVKJX8F+SV06AME9yn+QQ2cZNyf1lNRzsoGCeWUR/vz3apAvmqMEMF1fotAZfA7ucKW
 kutEbDjLgLRRX9UlhtlvrHFnb5wgbuVfwsfSxFbYDDCrE104RuGQDRaoxTq8p+2nA/2HJaxInS4
 wsJrQa0FP6iw==
X-Received: by 2002:a05:6000:22c4:b0:4eb:b895:f01c with SMTP id
 ffacd0b85a97d-4eee4bf615amr1654888f8f.53.1797673399563; 
 Sat, 19 Dec 2026 01:43:19 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:19 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 08/22] efi_loader: Move the runtime part of efi_variable.c
Date: Sat, 19 Dec 2026 11:40:53 +0200
Message-ID: <20261219094219.1582403-9-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
References: <20261219094219.1582403-1-ilias.apalodimas@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Continue moving runtime services to their own self contained .o.

Move the runtime variable services of the U-Boot variable store to
lib/efi_loader/runtime/efi_variable.c. The boot time
efi_set_variable_int() calls setvariable_allowed() as well, which is no
longer static.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 include/efi_runtime.h                 |  17 ++
 lib/efi_loader/efi_variable.c         | 232 +------------------------
 lib/efi_loader/runtime/Makefile       |   3 +
 lib/efi_loader/runtime/efi_variable.c | 241 ++++++++++++++++++++++++++
 4 files changed, 262 insertions(+), 231 deletions(-)
 create mode 100644 lib/efi_loader/runtime/efi_variable.c

diff --git a/include/efi_runtime.h b/include/efi_runtime.h
index 0f2907791adf..2ff5856ad0d9 100644
--- a/include/efi_runtime.h
+++ b/include/efi_runtime.h
@@ -57,6 +57,23 @@ extern struct efi_var_file *efi_var_buf;
 void EFIAPI efi_var_mem_notify_virtual_address_map(struct efi_event *event,
 						   void *context);
 
+/* Defined in lib/efi_loader/runtime/efi_variable.c or efi_variable_tee.c */
+efi_status_t EFIAPI efi_query_variable_info_runtime(
+			u32 attributes,
+			u64 *maximum_variable_storage_size,
+			u64 *remaining_variable_storage_size,
+			u64 *maximum_variable_size);
+efi_status_t EFIAPI efi_set_variable_runtime(u16 *variable_name,
+					     const efi_guid_t *vendor,
+					     u32 attributes,
+					     efi_uintn_t data_size,
+					     const void *data);
+
+/* Defined in lib/efi_loader/runtime/efi_variable.c */
+efi_status_t setvariable_allowed(const u16 *variable_name,
+				 const efi_guid_t *vendor, u32 attributes,
+				 efi_uintn_t data_size, const void *data);
+
 #endif /* CONFIG_IS_ENABLED(EFI_LOADER) */
 
 #endif /* _EFI_RUNTIME_H */
diff --git a/lib/efi_loader/efi_variable.c b/lib/efi_loader/efi_variable.c
index 9923936c1b59..91562df85e86 100644
--- a/lib/efi_loader/efi_variable.c
+++ b/lib/efi_loader/efi_variable.c
@@ -8,6 +8,7 @@
 #define LOG_CATEGORY LOGC_EFI
 
 #include <efi_loader.h>
+#include <efi_runtime.h>
 #include <efi_variable.h>
 #include <env.h>
 #include <env_internal.h>
@@ -204,71 +205,6 @@ static efi_status_t efi_variable_authenticate(const u16 *variable,
 }
 #endif /* CONFIG_EFI_SECURE_BOOT */
 
-efi_status_t __efi_runtime
-efi_get_variable_int(const u16 *variable_name, const efi_guid_t *vendor,
-		     u32 *attributes, efi_uintn_t *data_size, void *data,
-		     u64 *timep)
-{
-	return efi_get_variable_mem(variable_name, vendor, attributes, data_size,
-				    data, timep, 0);
-}
-
-efi_status_t __efi_runtime
-efi_get_next_variable_name_int(efi_uintn_t *variable_name_size,
-			       u16 *variable_name, efi_guid_t *vendor)
-{
-	return efi_get_next_variable_name_mem(variable_name_size, variable_name,
-					      vendor, 0);
-}
-
-/**
- * setvariable_allowed() - checks defined by the UEFI spec for setvariable
- *
- * @variable_name:	name of the variable
- * @vendor:		vendor GUID
- * @attributes:		attributes of the variable
- * @data_size:		size of the buffer with the variable value
- * @data:		buffer with the variable value
- * Return:		status code
- */
-static efi_status_t __efi_runtime
-setvariable_allowed(const u16 *variable_name, const efi_guid_t *vendor,
-		    u32 attributes, efi_uintn_t data_size, const void *data)
-{
-	if (!variable_name || !*variable_name || !vendor)
-		return EFI_INVALID_PARAMETER;
-
-	if (data_size && !data)
-		return EFI_INVALID_PARAMETER;
-
-	/*
-	 * EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS is deprecated.
-	 * We don't support EFI_VARIABLE_ENHANCED_AUTHENTICATED_ACCESS.
-	 */
-	if (attributes & (EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS | \
-			  EFI_VARIABLE_ENHANCED_AUTHENTICATED_ACCESS))
-		return EFI_UNSUPPORTED;
-
-	/* Make sure if runtime bit is set, boot service bit is set also */
-	if ((attributes &
-	     (EFI_VARIABLE_RUNTIME_ACCESS | EFI_VARIABLE_BOOTSERVICE_ACCESS)) ==
-	    EFI_VARIABLE_RUNTIME_ACCESS)
-		return EFI_INVALID_PARAMETER;
-
-	/* only EFI_VARIABLE_NON_VOLATILE attribute is invalid */
-	if ((attributes & EFI_VARIABLE_MASK) == EFI_VARIABLE_NON_VOLATILE)
-		return EFI_INVALID_PARAMETER;
-
-	/* Make sure HR is set with NV, BS and RT */
-	if (attributes & EFI_VARIABLE_HARDWARE_ERROR_RECORD &&
-	    (!(attributes & EFI_VARIABLE_NON_VOLATILE) ||
-	     !(attributes & EFI_VARIABLE_RUNTIME_ACCESS) ||
-	     !(attributes & EFI_VARIABLE_BOOTSERVICE_ACCESS)))
-		return EFI_INVALID_PARAMETER;
-
-	return EFI_SUCCESS;
-}
-
 efi_status_t efi_set_variable_int(const u16 *variable_name,
 				  const efi_guid_t *vendor,
 				  u32 attributes, efi_uintn_t data_size,
@@ -413,172 +349,6 @@ efi_status_t efi_set_variable_int(const u16 *variable_name,
 	return EFI_SUCCESS;
 }
 
-efi_status_t __efi_runtime
-efi_query_variable_info_int(u32 attributes,
-			    u64 *maximum_variable_storage_size,
-			    u64 *remaining_variable_storage_size,
-			    u64 *maximum_variable_size)
-{
-	if (!maximum_variable_storage_size ||
-	    !remaining_variable_storage_size ||
-	    !maximum_variable_size || !attributes)
-		return EFI_INVALID_PARAMETER;
-
-	/* EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS is deprecated */
-	if ((attributes & EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS) ||
-	    ((attributes & EFI_VARIABLE_MASK) == 0))
-		return EFI_UNSUPPORTED;
-
-	if ((attributes & EFI_VARIABLE_MASK) == EFI_VARIABLE_NON_VOLATILE)
-		return EFI_INVALID_PARAMETER;
-
-	/* Make sure if runtime bit is set, boot service bit is set also. */
-	if ((attributes &
-	     (EFI_VARIABLE_RUNTIME_ACCESS | EFI_VARIABLE_BOOTSERVICE_ACCESS)) ==
-	    EFI_VARIABLE_RUNTIME_ACCESS)
-		return EFI_INVALID_PARAMETER;
-
-	if (attributes & ~EFI_VARIABLE_MASK)
-		return EFI_INVALID_PARAMETER;
-
-	*maximum_variable_storage_size = EFI_VAR_BUF_SIZE -
-					 sizeof(struct efi_var_file);
-	*remaining_variable_storage_size = efi_var_mem_free();
-	*maximum_variable_size = EFI_VAR_BUF_SIZE -
-				 sizeof(struct efi_var_file) -
-				 sizeof(struct efi_var_entry);
-	return EFI_SUCCESS;
-}
-
-/**
- * efi_query_variable_info_runtime() - runtime implementation of
- *				       QueryVariableInfo()
- *
- * @attributes:				bitmask to select variables to be
- *					queried
- * @maximum_variable_storage_size:	maximum size of storage area for the
- *					selected variable types
- * @remaining_variable_storage_size:	remaining size of storage are for the
- *					selected variable types
- * @maximum_variable_size:		maximum size of a variable of the
- *					selected type
- * Returns:				status code
- */
-static efi_status_t __efi_runtime EFIAPI efi_query_variable_info_runtime(
-			u32 attributes,
-			u64 *maximum_variable_storage_size,
-			u64 *remaining_variable_storage_size,
-			u64 *maximum_variable_size)
-{
-	if (!(attributes & EFI_VARIABLE_RUNTIME_ACCESS))
-		return EFI_INVALID_PARAMETER;
-	if ((attributes & (EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS |
-			   EFI_VARIABLE_TIME_BASED_AUTHENTICATED_WRITE_ACCESS |
-			   EFI_VARIABLE_ENHANCED_AUTHENTICATED_ACCESS)))
-		return EFI_UNSUPPORTED;
-
-	return efi_query_variable_info_int(attributes,
-					   maximum_variable_storage_size,
-					   remaining_variable_storage_size,
-					   maximum_variable_size);
-}
-
-/**
- * efi_set_variable_runtime() - runtime implementation of SetVariable()
- *
- * @variable_name:	name of the variable
- * @vendor:		vendor GUID
- * @attributes:		attributes of the variable
- * @data_size:		size of the buffer with the variable value
- * @data:		buffer with the variable value
- * Return:		status code
- */
-static efi_status_t __efi_runtime EFIAPI
-efi_set_variable_runtime(u16 *variable_name, const efi_guid_t *vendor,
-			 u32 attributes, efi_uintn_t data_size,
-			 const void *data)
-{
-	struct efi_var_entry *var;
-	efi_uintn_t ret;
-	bool append, delete;
-	bool changed = false;
-	u64 time = 0;
-
-	if (!IS_ENABLED(CONFIG_EFI_RT_VOLATILE_STORE))
-		return EFI_UNSUPPORTED;
-
-	/*
-	 * Authenticated variables are not supported. The EFI spec
-	 * in §32.3.6 requires keys to be stored in non-volatile storage which
-	 * is tamper and delete resistant.
-	 * The rest of the checks are in setvariable_allowed()
-	 */
-	if (attributes & EFI_VARIABLE_TIME_BASED_AUTHENTICATED_WRITE_ACCESS)
-		return EFI_INVALID_PARAMETER;
-
-	ret = setvariable_allowed(variable_name, vendor, attributes, data_size,
-				  data);
-	if (ret != EFI_SUCCESS)
-		return ret;
-
-	/* check if a variable exists */
-	var = efi_var_mem_find(vendor, variable_name, NULL);
-	append = !!(attributes & EFI_VARIABLE_APPEND_WRITE);
-	attributes &= ~EFI_VARIABLE_APPEND_WRITE;
-	delete = !append && (!data_size || !attributes);
-
-	/* BS only variables are hidden deny writing them */
-	if (!delete && !(attributes & EFI_VARIABLE_RUNTIME_ACCESS))
-		return EFI_INVALID_PARAMETER;
-
-	if (var) {
-		if (var->attr & EFI_VARIABLE_READ_ONLY ||
-		    !(var->attr & EFI_VARIABLE_NON_VOLATILE))
-			return EFI_WRITE_PROTECTED;
-
-		/* attributes won't be changed */
-		if (!delete && (((var->attr & ~EFI_VARIABLE_READ_ONLY) !=
-		    (attributes & ~EFI_VARIABLE_READ_ONLY))))
-			return EFI_INVALID_PARAMETER;
-		time = var->time;
-	} else {
-		if (!(attributes & EFI_VARIABLE_NON_VOLATILE))
-			return EFI_INVALID_PARAMETER;
-		if (append && !data_size)
-			return EFI_SUCCESS;
-		if (delete)
-			return EFI_NOT_FOUND;
-	}
-
-	if (delete) {
-		/* EFI_NOT_FOUND has been handled before */
-		attributes = var->attr;
-		changed = true;
-		ret = EFI_SUCCESS;
-	} else if (append && var) {
-		u16 *old_data = (void *)((uintptr_t)var->name +
-			sizeof(u16) * (u16_strlen(var->name) + 1));
-
-		ret = efi_var_mem_ins(variable_name, vendor, attributes,
-				      var->length, old_data, data_size, data,
-				      time, &changed);
-	} else {
-		ret = efi_var_mem_ins(variable_name, vendor, attributes,
-				      data_size, data, 0, NULL, time,
-				      &changed);
-	}
-
-	if (ret != EFI_SUCCESS)
-		return ret;
-
-	if (!changed)
-		return EFI_SUCCESS;
-
-	efi_var_mem_del(var);
-
-	return EFI_SUCCESS;
-}
-
 /**
  * efi_variables_boot_exit_notify() - notify ExitBootServices() is called
  */
diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
index 41262b690210..18e50b45dac9 100644
--- a/lib/efi_loader/runtime/Makefile
+++ b/lib/efi_loader/runtime/Makefile
@@ -7,6 +7,9 @@
 rt-y += efi_runtime.o
 rt-y += efi_var_common.o
 rt-y += efi_var_mem.o
+ifneq ($(CONFIG_EFI_MM_COMM_TEE),y)
+rt-y += efi_variable.o
+endif
 
 # Sources U-Boot proper builds as well, built a second time for the runtime
 rt-y += lib-crc32.o
diff --git a/lib/efi_loader/runtime/efi_variable.c b/lib/efi_loader/runtime/efi_variable.c
new file mode 100644
index 000000000000..7f73d69ea669
--- /dev/null
+++ b/lib/efi_loader/runtime/efi_variable.c
@@ -0,0 +1,241 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * UEFI runtime variable services, runtime part
+ *
+ * Copyright (c) 2017 Rob Clark
+ */
+
+#include <efi_loader.h>
+#include <efi_runtime.h>
+#include <efi_variable.h>
+
+efi_status_t
+efi_get_variable_int(const u16 *variable_name, const efi_guid_t *vendor,
+		     u32 *attributes, efi_uintn_t *data_size, void *data,
+		     u64 *timep)
+{
+	return efi_get_variable_mem(variable_name, vendor, attributes, data_size,
+				    data, timep, 0);
+}
+
+efi_status_t
+efi_get_next_variable_name_int(efi_uintn_t *variable_name_size,
+			       u16 *variable_name, efi_guid_t *vendor)
+{
+	return efi_get_next_variable_name_mem(variable_name_size, variable_name,
+					      vendor, 0);
+}
+
+/**
+ * setvariable_allowed() - checks defined by the UEFI spec for setvariable
+ *
+ * @variable_name:	name of the variable
+ * @vendor:		vendor GUID
+ * @attributes:		attributes of the variable
+ * @data_size:		size of the buffer with the variable value
+ * @data:		buffer with the variable value
+ * Return:		status code
+ */
+efi_status_t
+setvariable_allowed(const u16 *variable_name, const efi_guid_t *vendor,
+		    u32 attributes, efi_uintn_t data_size, const void *data)
+{
+	if (!variable_name || !*variable_name || !vendor)
+		return EFI_INVALID_PARAMETER;
+
+	if (data_size && !data)
+		return EFI_INVALID_PARAMETER;
+
+	/*
+	 * EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS is deprecated.
+	 * We don't support EFI_VARIABLE_ENHANCED_AUTHENTICATED_ACCESS.
+	 */
+	if (attributes & (EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS | \
+			  EFI_VARIABLE_ENHANCED_AUTHENTICATED_ACCESS))
+		return EFI_UNSUPPORTED;
+
+	/* Make sure if runtime bit is set, boot service bit is set also */
+	if ((attributes &
+	     (EFI_VARIABLE_RUNTIME_ACCESS | EFI_VARIABLE_BOOTSERVICE_ACCESS)) ==
+	    EFI_VARIABLE_RUNTIME_ACCESS)
+		return EFI_INVALID_PARAMETER;
+
+	/* only EFI_VARIABLE_NON_VOLATILE attribute is invalid */
+	if ((attributes & EFI_VARIABLE_MASK) == EFI_VARIABLE_NON_VOLATILE)
+		return EFI_INVALID_PARAMETER;
+
+	/* Make sure HR is set with NV, BS and RT */
+	if (attributes & EFI_VARIABLE_HARDWARE_ERROR_RECORD &&
+	    (!(attributes & EFI_VARIABLE_NON_VOLATILE) ||
+	     !(attributes & EFI_VARIABLE_RUNTIME_ACCESS) ||
+	     !(attributes & EFI_VARIABLE_BOOTSERVICE_ACCESS)))
+		return EFI_INVALID_PARAMETER;
+
+	return EFI_SUCCESS;
+}
+
+efi_status_t
+efi_query_variable_info_int(u32 attributes,
+			    u64 *maximum_variable_storage_size,
+			    u64 *remaining_variable_storage_size,
+			    u64 *maximum_variable_size)
+{
+	if (!maximum_variable_storage_size ||
+	    !remaining_variable_storage_size ||
+	    !maximum_variable_size || !attributes)
+		return EFI_INVALID_PARAMETER;
+
+	/* EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS is deprecated */
+	if ((attributes & EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS) ||
+	    ((attributes & EFI_VARIABLE_MASK) == 0))
+		return EFI_UNSUPPORTED;
+
+	if ((attributes & EFI_VARIABLE_MASK) == EFI_VARIABLE_NON_VOLATILE)
+		return EFI_INVALID_PARAMETER;
+
+	/* Make sure if runtime bit is set, boot service bit is set also. */
+	if ((attributes &
+	     (EFI_VARIABLE_RUNTIME_ACCESS | EFI_VARIABLE_BOOTSERVICE_ACCESS)) ==
+	    EFI_VARIABLE_RUNTIME_ACCESS)
+		return EFI_INVALID_PARAMETER;
+
+	if (attributes & ~EFI_VARIABLE_MASK)
+		return EFI_INVALID_PARAMETER;
+
+	*maximum_variable_storage_size = EFI_VAR_BUF_SIZE -
+					 sizeof(struct efi_var_file);
+	*remaining_variable_storage_size = efi_var_mem_free();
+	*maximum_variable_size = EFI_VAR_BUF_SIZE -
+				 sizeof(struct efi_var_file) -
+				 sizeof(struct efi_var_entry);
+	return EFI_SUCCESS;
+}
+
+/**
+ * efi_query_variable_info_runtime() - runtime implementation of
+ *				       QueryVariableInfo()
+ *
+ * @attributes:				bitmask to select variables to be
+ *					queried
+ * @maximum_variable_storage_size:	maximum size of storage area for the
+ *					selected variable types
+ * @remaining_variable_storage_size:	remaining size of storage are for the
+ *					selected variable types
+ * @maximum_variable_size:		maximum size of a variable of the
+ *					selected type
+ * Returns:				status code
+ */
+efi_status_t EFIAPI efi_query_variable_info_runtime(
+			u32 attributes,
+			u64 *maximum_variable_storage_size,
+			u64 *remaining_variable_storage_size,
+			u64 *maximum_variable_size)
+{
+	if (!(attributes & EFI_VARIABLE_RUNTIME_ACCESS))
+		return EFI_INVALID_PARAMETER;
+	if ((attributes & (EFI_VARIABLE_AUTHENTICATED_WRITE_ACCESS |
+			   EFI_VARIABLE_TIME_BASED_AUTHENTICATED_WRITE_ACCESS |
+			   EFI_VARIABLE_ENHANCED_AUTHENTICATED_ACCESS)))
+		return EFI_UNSUPPORTED;
+
+	return efi_query_variable_info_int(attributes,
+					   maximum_variable_storage_size,
+					   remaining_variable_storage_size,
+					   maximum_variable_size);
+}
+
+/**
+ * efi_set_variable_runtime() - runtime implementation of SetVariable()
+ *
+ * @variable_name:	name of the variable
+ * @vendor:		vendor GUID
+ * @attributes:		attributes of the variable
+ * @data_size:		size of the buffer with the variable value
+ * @data:		buffer with the variable value
+ * Return:		status code
+ */
+efi_status_t EFIAPI
+efi_set_variable_runtime(u16 *variable_name, const efi_guid_t *vendor,
+			 u32 attributes, efi_uintn_t data_size,
+			 const void *data)
+{
+	struct efi_var_entry *var;
+	efi_uintn_t ret;
+	bool append, delete;
+	bool changed = false;
+	u64 time = 0;
+
+	if (!IS_ENABLED(CONFIG_EFI_RT_VOLATILE_STORE))
+		return EFI_UNSUPPORTED;
+
+	/*
+	 * Authenticated variables are not supported. The EFI spec
+	 * in §32.3.6 requires keys to be stored in non-volatile storage which
+	 * is tamper and delete resistant.
+	 * The rest of the checks are in setvariable_allowed()
+	 */
+	if (attributes & EFI_VARIABLE_TIME_BASED_AUTHENTICATED_WRITE_ACCESS)
+		return EFI_INVALID_PARAMETER;
+
+	ret = setvariable_allowed(variable_name, vendor, attributes, data_size,
+				  data);
+	if (ret != EFI_SUCCESS)
+		return ret;
+
+	/* check if a variable exists */
+	var = efi_var_mem_find(vendor, variable_name, NULL);
+	append = !!(attributes & EFI_VARIABLE_APPEND_WRITE);
+	attributes &= ~EFI_VARIABLE_APPEND_WRITE;
+	delete = !append && (!data_size || !attributes);
+
+	/* BS only variables are hidden deny writing them */
+	if (!delete && !(attributes & EFI_VARIABLE_RUNTIME_ACCESS))
+		return EFI_INVALID_PARAMETER;
+
+	if (var) {
+		if (var->attr & EFI_VARIABLE_READ_ONLY ||
+		    !(var->attr & EFI_VARIABLE_NON_VOLATILE))
+			return EFI_WRITE_PROTECTED;
+
+		/* attributes won't be changed */
+		if (!delete && (((var->attr & ~EFI_VARIABLE_READ_ONLY) !=
+		    (attributes & ~EFI_VARIABLE_READ_ONLY))))
+			return EFI_INVALID_PARAMETER;
+		time = var->time;
+	} else {
+		if (!(attributes & EFI_VARIABLE_NON_VOLATILE))
+			return EFI_INVALID_PARAMETER;
+		if (append && !data_size)
+			return EFI_SUCCESS;
+		if (delete)
+			return EFI_NOT_FOUND;
+	}
+
+	if (delete) {
+		/* EFI_NOT_FOUND has been handled before */
+		attributes = var->attr;
+		changed = true;
+		ret = EFI_SUCCESS;
+	} else if (append && var) {
+		u16 *old_data = (void *)((uintptr_t)var->name +
+			sizeof(u16) * (u16_strlen(var->name) + 1));
+
+		ret = efi_var_mem_ins(variable_name, vendor, attributes,
+				      var->length, old_data, data_size, data,
+				      time, &changed);
+	} else {
+		ret = efi_var_mem_ins(variable_name, vendor, attributes,
+				      data_size, data, 0, NULL, time,
+				      &changed);
+	}
+
+	if (ret != EFI_SUCCESS)
+		return ret;
+
+	if (!changed)
+		return EFI_SUCCESS;
+
+	efi_var_mem_del(var);
+
+	return EFI_SUCCESS;
+}
-- 
2.53.0

