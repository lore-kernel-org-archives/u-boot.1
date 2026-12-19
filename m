Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C579A606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 09:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FWBHN+sW;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MAl/edib
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D93F41026;
	Sat, 19 Dec 2026 09:43:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kThaaOugWWvw; Sat, 19 Dec 2026 09:43:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C13E340CD7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797673396;
	b=tJLHUgItlN1p3SyWJ3v4iGSvJcn8VlU47jaQ7OXGqd5S9q5A0w3iqXB21SFhwzI2uzRt
	 lnyDrlnBC+8vKcvGsuhWCEq8uWwiBDz+52sfI0W4G0zp+DvHKF2JsAxkOnSzOshIbdf3V
	 7Z+FGpqtk3AhBM4aU9cw0gKGLTtLop2iV3dA03LDjUO5clAqCZCpHHVq9+Oe8yfz5rKI4
	 5sCVX4hWohUWg67rgkM8JL/hQAAMyxLEmGpNFKAl8FdImea4wGiTJe7EQL0xl1I4sj55J
	 QNSkggW95jApZVTFZ/M4i8RVHI6uMoYd58byuh4pTecsOhy7QWuD2HrV6yEc+9u9lGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797673396;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=dRIJwHVK2UzMyyRofywRNPIHmne8rSn3jQ96y/4E+t4=;
	b=q+hz835irVaFlHpDLqGFI2b0Mk3WAEPbe3RA8hWKt2xhRMvLug18RjBGDEjKMUZxpgl0
	 YcJo4xdWZJP2A2dM4nxxXXSXD/1bAeHDgd6QrKpK9qXEWv5KQtcLtkZCwcTeZZHYB6JUD
	 jxeHXGDGhORnKu0X8N1LhlUXgLv2isqdt603T6mPuxasUdNWTd3fa5cEOIHYx/vRmVywD
	 iz8K9c3I0aHYykjT/SZmDb43LW5q934Tvj7fDZ9xR2OFZoPPt6kB+AISWJipw4YEYI4wf
	 2cQ0ahwr/WBU7wRpHa+an+PP1CsGBBSYYOg5pGvLP7IK4zZ1fgfmP8vP6V2+sZ4t5sw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797673396;
	bh=dRIJwHVK2UzMyyRofywRNPIHmne8rSn3jQ96y/4E+t4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FWBHN+sW9k62NcF0Zuoq1WeyTCj7JQILPLcZIBDW5+BaOcYkuqJxXDed8mp4wqoLC
	 ARi+8a3waYNQ+WXAFVikaazaFNF5Jv8fgXTKLfpsYmXlV201FkLM9gqMQO185FR++0
	 dhVYP7aw62FlIZzoW9PGfRCpm5CVYME5KgtneOJgrhJLD9Ofws8eSj7+kFg02cDHDu
	 5C0aNpbvtHYMl1gs8sto3q+YlXosVQyxhTQ/+oex9H6WePJMfaFLPkvekZ0DcD3S9l
	 r3CG5sKUcvuB2LlvribWS9s+bxSbijAKCGYz6bmpMxWuWELUvwTTHTZmKJvS4Ls+9H
	 jZDPEEk1GBGbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C13E340CD7;
	Sat, 19 Dec 2026 09:43:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E67BAC6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D8577820A0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lxHJW-vLYtEu for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:43:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 10D1E82048
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=MAl/edib
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 10D1E82048
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:43:13 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso21811495e9.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 01:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797673392; x=1798278192;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dRIJwHVK2UzMyyRofywRNPIHmne8rSn3jQ96y/4E+t4=;
 b=MAl/edibweU/H+sHSdxAO6rc17fy6qR4If8PkSEXqBG8mX8WyBDCytYO43u+yOICSs
 5b8hwoiZvVam0wIR2RGaqD47gr3ptElF+KScmskkqSpX5ykGppQZWNNxP5vGzpTvgCD9
 JCVGJM90Kw1QhCXbuHdFH/VBFLfS0Y0yFdz4E0X6YdSIbFZKZ93MfEoNLyiY/AZ3GML3
 TxD2EnnF027PVu+7WKBax1ds+yBVtKpV0C9KhNig4SdMPZAAHgCj83ukDUn7f4UJUq89
 o/LjwxAjgBm1UB+AgTAwkVe1tDt87lyo5K0QK4bEqMBYAljczo/iC1GMvSoIux7FiXXg
 2TlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797673392; x=1798278192;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dRIJwHVK2UzMyyRofywRNPIHmne8rSn3jQ96y/4E+t4=;
 b=L5goITPG7pgvV3CS8AuDGgB51H2mRcimEFPr5WU9LSR/iaSS8GTEXmYJbLJYW61Ldj
 I8KOwIpKY+8WH0DAw8nG8Kz1Ah/zaMV05xKO2koZWLSAQZSch/ev6AW+/nCviNTU4SNU
 XiWYqLubB5iUAcvk9tBiOzAudEMGZBblg3d9oQ4Cfua1smwKkqm/c2ZYkUDnPlfQwirH
 E22H2eSfgyEb8tCueUTQt7ZKbZznvIUU4nKPt251wMnjbaEDtjjsQJq4ey4HbCcJhHLd
 ssaof8vr3qTqo5dgc5UAaTiSnB3gbb+NuiC+IzHoY3t7OU4IY0MMaH1sX7tqCB2SqBW9
 Ve5w==
X-Forwarded-Encrypted: i=1;
 AL+hErHyNV9CgrAVoykuv80w45E6s024lfEyBUhpM8wpY7AvoQY3QVAM3IVOCW/ic00Q0it/f8r/emk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFXot2v8WnRC9nU+AWzaBUJYVqpVQq+w/+ZrMtKr+ZK1JfMAnS3
 JsD828EnvA1swrRm/LmAQbUGuG3+FENEEY9PzD8iTN6XK5VgL2SBKZa+LWVvTKddIMQ=
X-Gm-Gg: AZFdTZfD5ug3TXRL+CplqfVmG0NSe+RFELAcfFlg37gfqZh2wssf5CQpuK5pEJ2oMcH
 qNxiBHpQV8n/GFJ7D1Si0QDoldjzs5ZbX3GV+lBxNeXbSr8FXXiP7/XP0dCZpS4i4bRjDjbQQ7l
 8hr62RY6hIOrImbddeE3eGQQHIFpraTaWXQ0P4ZAYmTH/z2bh864j9SS+ooyypH3rCv4Mt7s4Bj
 ZNJZhEyuNwsJdcwvyLh9prjPh6eluID4JcQh76bvrA9uJ1tg5Wvpfz7CJ0m2HTRBXORVtaqqDPo
 KlbG09f4TgcSv4a8Q3Qk4cV6CGl8nm781p+zRAd0Fyu7/RcdoYRLr68YyplMecbH+ZUzSvIZz25
 qeLNYeRcpupnkdMcf5WL6OluRw49PfSh8PJsaXoVFbG4V1KqAIyJAxbbRKS0NG0SNB6WWuaa1Fg
 0LHUytIszyqd4YJoSOP3JmtUkwWCpw/RsAhtPjf1a2UbHIUqYNn0/heDL6sdInCRXVzNzHPclyU
 ch6Sv9VD6WX4b9nrlG+XVGJgXAK3qNoyntRaUFtCfEy5FX664HmvAKvpEz8Ab6czu6+ozEs+l1J
 Rwq8exGTDELeZk4zHmDkEHKNsr2d9uX2iRZ0okEzyf4nOZxE4UuTbbdb3kM1XM7Zsbm8G8wg0o5
 ICOYFu5INtiLI/zX9DtaLEEhlu8oWoT1GOSPUtcWUWcjAWA7LBJ3qogQhdQhqPMtIZZUQ6YPGWR
 IHuufObl3V5nlc8TAjRVt3zsTskVnnt3vbEK6YsPa3JlVygbqmaxtqfScTfSg6O5mlGYtHhCS7i
 em/4we/NJjC1mT7LaEJCfKcgKzhIJoww5+b8E9t6LIKXcEMs1ZL2zUPdjUel3k3Q5BenUQqCzOC
 raZSxBVougM4X7J6jXF3rmFOHtZBzsirGbyt+GnfPHQdLNpQnBxZgz93jZM5Kx75Ez14FoV2/ji
 jyshIqw/Xo8/mslSqwVH8pkSMG8AP24lXxbMk8aSyed1YrUdBmocfTJHJuaqZrdt/PlQeTd6DAt
 Ybe0S+1ArN9sA=
X-Received: by 2002:a05:600c:37c9:b0:4bc:3399:c9a6 with SMTP id
 5b1f17b1804b1-4bdb2557592mr17118505e9.16.1797673391022; 
 Sat, 19 Dec 2026 01:43:11 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee1419c5dsm3107283f8f.26.2026.12.19.01.43.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 01:43:10 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 06/22] efi_loader: Move the runtime part of efi_var_mem.c
Date: Sat, 19 Dec 2026 11:40:51 +0200
Message-ID: <20261219094219.1582403-7-ilias.apalodimas@linaro.org>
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Continue moving runtime services to their own self contained .o.
Move the memory backed variable store, which serves variable services
after ExitBootServices(), to lib/efi_loader/runtime/efi_var_mem.c.

Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 include/efi_runtime.h                |   5 +
 include/efi_variable.h               |   6 +-
 lib/efi_loader/efi_var_mem.c         | 387 +-------------------------
 lib/efi_loader/runtime/Makefile      |   1 +
 lib/efi_loader/runtime/efi_var_mem.c | 391 +++++++++++++++++++++++++++
 5 files changed, 401 insertions(+), 389 deletions(-)
 create mode 100644 lib/efi_loader/runtime/efi_var_mem.c

diff --git a/include/efi_runtime.h b/include/efi_runtime.h
index 9d2a4589db44..0f2907791adf 100644
--- a/include/efi_runtime.h
+++ b/include/efi_runtime.h
@@ -52,6 +52,11 @@ efi_status_t EFIAPI efi_set_virtual_address_map(efi_uintn_t memory_map_size,
 						uint32_t descriptor_version,
 						struct efi_mem_desc *virtmap);
 
+/* Defined in lib/efi_loader/runtime/efi_var_mem.c */
+extern struct efi_var_file *efi_var_buf;
+void EFIAPI efi_var_mem_notify_virtual_address_map(struct efi_event *event,
+						   void *context);
+
 #endif /* CONFIG_IS_ENABLED(EFI_LOADER) */
 
 #endif /* _EFI_RUNTIME_H */
diff --git a/include/efi_variable.h b/include/efi_variable.h
index c3229c717d89..e2bc5fe6f905 100644
--- a/include/efi_variable.h
+++ b/include/efi_variable.h
@@ -284,7 +284,7 @@ const efi_guid_t *efi_auth_var_get_guid(const u16 *name);
  *
  * Return: status code
  */
-efi_status_t __efi_runtime
+efi_status_t
 efi_get_next_variable_name_mem(efi_uintn_t *variable_name_size, u16 *variable_name,
 			       efi_guid_t *vendor, u32 mask);
 /**
@@ -303,7 +303,7 @@ efi_get_next_variable_name_mem(efi_uintn_t *variable_name_size, u16 *variable_na
  *                      attributes match. Use 0 to skip matching
  * Return:		status code
  */
-efi_status_t __efi_runtime
+efi_status_t
 efi_get_variable_mem(const u16 *variable_name, const efi_guid_t *vendor,
 		     u32 *attributes, efi_uintn_t *data_size, void *data,
 		     u64 *timep, u32 mask);
@@ -346,7 +346,7 @@ efi_get_next_variable_name_runtime(efi_uintn_t *variable_name_size,
  */
 void efi_var_buf_update(struct efi_var_file *var_buf);
 
-efi_status_t __efi_runtime efi_var_collect_mem(struct efi_var_file *buf,
+efi_status_t efi_var_collect_mem(struct efi_var_file *buf,
 					       efi_uintn_t *lenp,
 					       u32 check_attr_mask);
 
diff --git a/lib/efi_loader/efi_var_mem.c b/lib/efi_loader/efi_var_mem.c
index 8d5f99f48703..1b62d4de3d12 100644
--- a/lib/efi_loader/efi_var_mem.c
+++ b/lib/efi_loader/efi_var_mem.c
@@ -8,242 +8,10 @@
 #define LOG_CATEGORY LOGC_EFI
 
 #include <efi_loader.h>
+#include <efi_runtime.h>
 #include <efi_variable.h>
 #include <u-boot/crc.h>
 
-/*
- * The variables efi_var_file and efi_var_entry must be static to avoid
- * referencing them via the global offset table (section .got). The GOT
- * is neither mapped as EfiRuntimeServicesData nor do we support its
- * relocation during SetVirtualAddressMap().
- */
-static struct efi_var_file __efi_runtime_data *efi_var_buf;
-static struct efi_var_entry __efi_runtime_data *efi_current_var;
-static const u16 __efi_runtime_rodata vtf[] = u"VarToFile";
-
-/**
- * efi_var_mem_compare() - compare GUID and name with a variable
- *
- * @var:	variable to compare
- * @guid:	GUID to compare
- * @name:	variable name to compare
- * @next:	pointer to next variable
- * Return:	true if match
- */
-static bool __efi_runtime
-efi_var_mem_compare(struct efi_var_entry *var, const efi_guid_t *guid,
-		    const u16 *name, struct efi_var_entry **next)
-{
-	int i;
-	u8 *guid1, *guid2;
-	const u16 *data, *var_name;
-	bool match = true;
-
-	for (guid1 = (u8 *)&var->guid, guid2 = (u8 *)guid, i = 0;
-	     i < sizeof(efi_guid_t) && match; ++i)
-		match = (guid1[i] == guid2[i]);
-
-	for (data = var->name, var_name = name;; ++data) {
-		if (match)
-			match = (*data == *var_name);
-		if (!*data)
-			break;
-		if (*var_name)
-			++var_name;
-	}
-
-	++data;
-
-	if (next)
-		*next = (struct efi_var_entry *)
-			ALIGN((uintptr_t)data + var->length, 8);
-
-	if (match)
-		efi_current_var = var;
-
-	return match;
-}
-
-/**
- * efi_var_entry_len() - Get the entry len including headers & name
- *
- * @var:	pointer to variable start
- *
- * Return:	8-byte aligned variable entry length
- */
-
-u32 __efi_runtime efi_var_entry_len(struct efi_var_entry *var)
-{
-	if (!var)
-		return 0;
-
-	return ALIGN((sizeof(u16) * (u16_strlen(var->name) + 1)) +
-		     var->length + sizeof(*var), 8);
-}
-
-struct efi_var_entry __efi_runtime
-*efi_var_mem_find(const efi_guid_t *guid, const u16 *name,
-		  struct efi_var_entry **next)
-{
-	struct efi_var_entry *var, *last;
-
-	last = (struct efi_var_entry *)
-	       ((uintptr_t)efi_var_buf + efi_var_buf->length);
-
-	if (!*name) {
-		if (next) {
-			*next = efi_var_buf->var;
-			if (*next >= last)
-				*next = NULL;
-		}
-		return NULL;
-	}
-	if (efi_current_var &&
-	    efi_var_mem_compare(efi_current_var, guid, name, next)) {
-		if (next && *next >= last)
-			*next = NULL;
-		return efi_current_var;
-	}
-
-	var = efi_var_buf->var;
-	if (var < last) {
-		for (; var;) {
-			struct efi_var_entry *pos;
-			bool match;
-
-			match = efi_var_mem_compare(var, guid, name, &pos);
-			if (pos >= last)
-				pos = NULL;
-			if (match) {
-				if (next)
-					*next = pos;
-				return var;
-			}
-			var = pos;
-		}
-	}
-	if (next)
-		*next = NULL;
-	return NULL;
-}
-
-void __efi_runtime efi_var_mem_del(struct efi_var_entry *var)
-{
-	u16 *data;
-	struct efi_var_entry *next, *last;
-
-	if (!var)
-		return;
-
-	last = (struct efi_var_entry *)
-	       ((uintptr_t)efi_var_buf + efi_var_buf->length);
-	if (var <= efi_current_var)
-		efi_current_var = NULL;
-
-	for (data = var->name; *data; ++data)
-		;
-	++data;
-	next = (struct efi_var_entry *)
-	       ALIGN((uintptr_t)data + var->length, 8);
-	efi_var_buf->length -= (uintptr_t)next - (uintptr_t)var;
-
-	/* efi_memcpy_runtime() can be used because next >= var. */
-	efi_memcpy_runtime(var, next, (uintptr_t)last - (uintptr_t)next);
-	efi_var_buf->crc32 = crc32(0, (u8 *)efi_var_buf->var,
-				   efi_var_buf->length -
-				   sizeof(struct efi_var_file));
-}
-
-efi_status_t __efi_runtime efi_var_mem_ins(
-				const u16 *variable_name,
-				const efi_guid_t *vendor, u32 attributes,
-				const efi_uintn_t size1, const void *data1,
-				const efi_uintn_t size2, const void *data2,
-				const u64 time, bool *changep)
-{
-	u16 *data;
-	struct efi_var_entry *var;
-	u32 var_name_len;
-
-	if (changep)
-		*changep = true;
-
-	/*
-	 * If this is not an append (size2 == 0), check whether the variable
-	 * already exists with identical attributes and data. When nothing
-	 * changed we can skip the write and avoid superfluous erases.
-	 */
-	if (!size2 && changep) {
-		struct efi_var_entry *old;
-
-		old = efi_var_mem_find(vendor, variable_name, NULL);
-		if (old && old->attr == attributes &&
-		    old->length == size1 && old->time == time) {
-			u16 *old_data;
-
-			for (old_data = old->name; *old_data; ++old_data)
-				;
-			++old_data;
-
-			if (!efi_memcmp_runtime(old_data, data1, size1)) {
-				*changep = false;
-				return EFI_SUCCESS;
-			}
-		}
-	}
-
-	var = (struct efi_var_entry *)
-	      ((uintptr_t)efi_var_buf + efi_var_buf->length);
-	var_name_len = u16_strlen(variable_name) + 1;
-	data = var->name + var_name_len;
-
-	if ((uintptr_t)data - (uintptr_t)efi_var_buf + size1 + size2 >
-	    EFI_VAR_BUF_SIZE)
-		return EFI_OUT_OF_RESOURCES;
-
-	var->attr = attributes;
-	var->length = size1 + size2;
-	var->time = time;
-
-	efi_memcpy_runtime(&var->guid, vendor, sizeof(efi_guid_t));
-	efi_memcpy_runtime(var->name, variable_name,
-			   sizeof(u16) * var_name_len);
-	efi_memcpy_runtime(data, data1, size1);
-	efi_memcpy_runtime((u8 *)data + size1, data2, size2);
-
-	var = (struct efi_var_entry *)
-	      ALIGN((uintptr_t)data + var->length, 8);
-	efi_var_buf->length = (uintptr_t)var - (uintptr_t)efi_var_buf;
-	efi_var_buf->crc32 = crc32(0, (u8 *)efi_var_buf->var,
-				   efi_var_buf->length -
-				   sizeof(struct efi_var_file));
-
-	return EFI_SUCCESS;
-}
-
-u64 __efi_runtime efi_var_mem_free(void)
-{
-	if (efi_var_buf->length + sizeof(struct efi_var_entry) >=
-	    EFI_VAR_BUF_SIZE)
-		return 0;
-
-	return EFI_VAR_BUF_SIZE - efi_var_buf->length -
-	       sizeof(struct efi_var_entry);
-}
-
-/**
- * efi_var_mem_notify_exit_boot_services() - SetVirtualMemoryMap callback
- *
- * @event:	callback event
- * @context:	callback context
- */
-static void EFIAPI __efi_runtime
-efi_var_mem_notify_virtual_address_map(struct efi_event *event, void *context)
-{
-	efi_convert_pointer(0, (void **)&efi_var_buf);
-	efi_current_var = NULL;
-}
-
 efi_status_t efi_var_mem_init(void)
 {
 	u64 memory;
@@ -270,159 +38,6 @@ efi_status_t efi_var_mem_init(void)
 	return ret;
 }
 
-/**
- * efi_var_collect_mem() - Copy EFI variables matching attributes mask from
- *                         efi_var_buf
- *
- * @buf:	buffer containing variable collection
- * @lenp:	buffer length
- * @mask:	mask of matched attributes
- *
- * Return:	Status code
- */
-efi_status_t __efi_runtime
-efi_var_collect_mem(struct efi_var_file *buf, efi_uintn_t *lenp, u32 mask)
-{
-	static struct efi_var_file __efi_runtime_data hdr = {
-		.magic = EFI_VAR_FILE_MAGIC,
-	};
-	struct efi_var_entry *last, *var, *var_to;
-
-	hdr.length = sizeof(struct efi_var_file);
-
-	var = efi_var_buf->var;
-	last = (struct efi_var_entry *)
-	       ((uintptr_t)efi_var_buf + efi_var_buf->length);
-	if (buf)
-		var_to = buf->var;
-
-	while (var < last) {
-		u32 len = efi_var_entry_len(var);
-
-		if ((var->attr & mask) != mask) {
-			var = (void *)((uintptr_t)var + len);
-			continue;
-		}
-
-		hdr.length += len;
-
-		if (buf && hdr.length <= *lenp) {
-			efi_memcpy_runtime(var_to, var, len);
-			var_to = (void *)var_to + len;
-		}
-		var = (void *)var + len;
-	}
-
-	if (!buf && hdr.length <= *lenp) {
-		*lenp = hdr.length;
-		return EFI_INVALID_PARAMETER;
-	}
-
-	if (!buf || hdr.length > *lenp) {
-		*lenp = hdr.length;
-		return EFI_BUFFER_TOO_SMALL;
-	}
-	hdr.crc32 = crc32(0, (u8 *)buf->var,
-			  hdr.length - sizeof(struct efi_var_file));
-
-	efi_memcpy_runtime(buf, &hdr, sizeof(hdr));
-	*lenp = hdr.length;
-
-	return EFI_SUCCESS;
-}
-
-efi_status_t __efi_runtime
-efi_get_variable_mem(const u16 *variable_name, const efi_guid_t *vendor,
-		     u32 *attributes, efi_uintn_t *data_size, void *data,
-		     u64 *timep, u32 mask)
-{
-	efi_uintn_t old_size;
-	struct efi_var_entry *var;
-	u16 *pdata;
-
-	if (!variable_name || !vendor || !data_size)
-		return EFI_INVALID_PARAMETER;
-	var = efi_var_mem_find(vendor, variable_name, NULL);
-	if (!var)
-		return EFI_NOT_FOUND;
-
-	/*
-	 * This function is used at runtime to dump EFI variables.
-	 * The memory backend we keep around has BS-only variables as
-	 * well. At runtime we filter them here
-	 */
-	if (mask && !((var->attr & mask) == mask))
-		return EFI_NOT_FOUND;
-
-	if (attributes)
-		*attributes = var->attr;
-	if (timep)
-		*timep = var->time;
-
-	if (!u16_strcmp(variable_name, vtf))
-		return efi_var_collect_mem(data, data_size, EFI_VARIABLE_NON_VOLATILE);
-
-	old_size = *data_size;
-	*data_size = var->length;
-	if (old_size < var->length)
-		return EFI_BUFFER_TOO_SMALL;
-
-	if (!data)
-		return EFI_INVALID_PARAMETER;
-
-	for (pdata = var->name; *pdata; ++pdata)
-		;
-	++pdata;
-
-	efi_memcpy_runtime(data, pdata, var->length);
-
-	return EFI_SUCCESS;
-}
-
-efi_status_t __efi_runtime
-efi_get_next_variable_name_mem(efi_uintn_t *variable_name_size,
-			       u16 *variable_name, efi_guid_t *vendor,
-			       u32 mask)
-{
-	struct efi_var_entry *var;
-	efi_uintn_t len, old_size;
-	u16 *pdata;
-
-	if (!variable_name_size || !variable_name || !vendor)
-		return EFI_INVALID_PARAMETER;
-
-skip:
-	len = *variable_name_size >> 1;
-	if (u16_strnlen(variable_name, len) == len)
-		return EFI_INVALID_PARAMETER;
-
-	if (!efi_var_mem_find(vendor, variable_name, &var) && *variable_name)
-		return EFI_INVALID_PARAMETER;
-
-	if (!var)
-		return EFI_NOT_FOUND;
-
-	for (pdata = var->name; *pdata; ++pdata)
-		;
-	++pdata;
-
-	old_size = *variable_name_size;
-	*variable_name_size = (uintptr_t)pdata - (uintptr_t)var->name;
-
-	if (old_size < *variable_name_size)
-		return EFI_BUFFER_TOO_SMALL;
-
-	efi_memcpy_runtime(variable_name, var->name, *variable_name_size);
-	efi_memcpy_runtime(vendor, &var->guid, sizeof(efi_guid_t));
-
-	if (mask && !((var->attr & mask) == mask)) {
-		*variable_name_size = old_size;
-		goto skip;
-	}
-
-	return EFI_SUCCESS;
-}
-
 void efi_var_buf_update(struct efi_var_file *var_buf)
 {
 	memcpy(efi_var_buf, var_buf, EFI_VAR_BUF_SIZE);
diff --git a/lib/efi_loader/runtime/Makefile b/lib/efi_loader/runtime/Makefile
index c806b143d022..e7078727ca30 100644
--- a/lib/efi_loader/runtime/Makefile
+++ b/lib/efi_loader/runtime/Makefile
@@ -5,6 +5,7 @@
 # Copyright (c) 2026, Ilias Apalodimas <ilias.apalodimas@linaro.org>
 
 rt-y += efi_runtime.o
+rt-y += efi_var_mem.o
 
 # Sources U-Boot proper builds as well, built a second time for the runtime
 rt-y += lib-crc32.o
diff --git a/lib/efi_loader/runtime/efi_var_mem.c b/lib/efi_loader/runtime/efi_var_mem.c
new file mode 100644
index 000000000000..f27a50c74d22
--- /dev/null
+++ b/lib/efi_loader/runtime/efi_var_mem.c
@@ -0,0 +1,391 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * File interface for UEFI variables, runtime part
+ *
+ * Copyright (c) 2020, Heinrich Schuchardt
+ */
+
+#include <efi_loader.h>
+#include <efi_runtime.h>
+#include <efi_variable.h>
+#include <u-boot/crc.h>
+
+struct efi_var_file *efi_var_buf;
+static struct efi_var_entry *efi_current_var;
+static const u16 vtf[] = u"VarToFile";
+
+/**
+ * efi_var_mem_compare() - compare GUID and name with a variable
+ *
+ * @var:	variable to compare
+ * @guid:	GUID to compare
+ * @name:	variable name to compare
+ * @next:	pointer to next variable
+ * Return:	true if match
+ */
+static bool
+efi_var_mem_compare(struct efi_var_entry *var, const efi_guid_t *guid,
+		    const u16 *name, struct efi_var_entry **next)
+{
+	int i;
+	u8 *guid1, *guid2;
+	const u16 *data, *var_name;
+	bool match = true;
+
+	for (guid1 = (u8 *)&var->guid, guid2 = (u8 *)guid, i = 0;
+	     i < sizeof(efi_guid_t) && match; ++i)
+		match = (guid1[i] == guid2[i]);
+
+	for (data = var->name, var_name = name;; ++data) {
+		if (match)
+			match = (*data == *var_name);
+		if (!*data)
+			break;
+		if (*var_name)
+			++var_name;
+	}
+
+	++data;
+
+	if (next)
+		*next = (struct efi_var_entry *)
+			ALIGN((uintptr_t)data + var->length, 8);
+
+	if (match)
+		efi_current_var = var;
+
+	return match;
+}
+
+/**
+ * efi_var_entry_len() - Get the entry len including headers & name
+ *
+ * @var:	pointer to variable start
+ *
+ * Return:	8-byte aligned variable entry length
+ */
+
+u32 efi_var_entry_len(struct efi_var_entry *var)
+{
+	if (!var)
+		return 0;
+
+	return ALIGN((sizeof(u16) * (u16_strlen(var->name) + 1)) +
+		     var->length + sizeof(*var), 8);
+}
+
+struct efi_var_entry
+*efi_var_mem_find(const efi_guid_t *guid, const u16 *name,
+		  struct efi_var_entry **next)
+{
+	struct efi_var_entry *var, *last;
+
+	last = (struct efi_var_entry *)
+	       ((uintptr_t)efi_var_buf + efi_var_buf->length);
+
+	if (!*name) {
+		if (next) {
+			*next = efi_var_buf->var;
+			if (*next >= last)
+				*next = NULL;
+		}
+		return NULL;
+	}
+	if (efi_current_var &&
+	    efi_var_mem_compare(efi_current_var, guid, name, next)) {
+		if (next && *next >= last)
+			*next = NULL;
+		return efi_current_var;
+	}
+
+	var = efi_var_buf->var;
+	if (var < last) {
+		for (; var;) {
+			struct efi_var_entry *pos;
+			bool match;
+
+			match = efi_var_mem_compare(var, guid, name, &pos);
+			if (pos >= last)
+				pos = NULL;
+			if (match) {
+				if (next)
+					*next = pos;
+				return var;
+			}
+			var = pos;
+		}
+	}
+	if (next)
+		*next = NULL;
+	return NULL;
+}
+
+void efi_var_mem_del(struct efi_var_entry *var)
+{
+	u16 *data;
+	struct efi_var_entry *next, *last;
+
+	if (!var)
+		return;
+
+	last = (struct efi_var_entry *)
+	       ((uintptr_t)efi_var_buf + efi_var_buf->length);
+	if (var <= efi_current_var)
+		efi_current_var = NULL;
+
+	for (data = var->name; *data; ++data)
+		;
+	++data;
+	next = (struct efi_var_entry *)
+	       ALIGN((uintptr_t)data + var->length, 8);
+	efi_var_buf->length -= (uintptr_t)next - (uintptr_t)var;
+
+	/* efi_memcpy_runtime() can be used because next >= var. */
+	efi_memcpy_runtime(var, next, (uintptr_t)last - (uintptr_t)next);
+	efi_var_buf->crc32 = crc32(0, (u8 *)efi_var_buf->var,
+				   efi_var_buf->length -
+				   sizeof(struct efi_var_file));
+}
+
+efi_status_t efi_var_mem_ins(
+				const u16 *variable_name,
+				const efi_guid_t *vendor, u32 attributes,
+				const efi_uintn_t size1, const void *data1,
+				const efi_uintn_t size2, const void *data2,
+				const u64 time, bool *changep)
+{
+	u16 *data;
+	struct efi_var_entry *var;
+	u32 var_name_len;
+
+	if (changep)
+		*changep = true;
+
+	/*
+	 * If this is not an append (size2 == 0), check whether the variable
+	 * already exists with identical attributes and data. When nothing
+	 * changed we can skip the write and avoid superfluous erases.
+	 */
+	if (!size2 && changep) {
+		struct efi_var_entry *old;
+
+		old = efi_var_mem_find(vendor, variable_name, NULL);
+		if (old && old->attr == attributes &&
+		    old->length == size1 && old->time == time) {
+			u16 *old_data;
+
+			for (old_data = old->name; *old_data; ++old_data)
+				;
+			++old_data;
+
+			if (!efi_memcmp_runtime(old_data, data1, size1)) {
+				*changep = false;
+				return EFI_SUCCESS;
+			}
+		}
+	}
+
+	var = (struct efi_var_entry *)
+	      ((uintptr_t)efi_var_buf + efi_var_buf->length);
+	var_name_len = u16_strlen(variable_name) + 1;
+	data = var->name + var_name_len;
+
+	if ((uintptr_t)data - (uintptr_t)efi_var_buf + size1 + size2 >
+	    EFI_VAR_BUF_SIZE)
+		return EFI_OUT_OF_RESOURCES;
+
+	var->attr = attributes;
+	var->length = size1 + size2;
+	var->time = time;
+
+	efi_memcpy_runtime(&var->guid, vendor, sizeof(efi_guid_t));
+	efi_memcpy_runtime(var->name, variable_name,
+			   sizeof(u16) * var_name_len);
+	efi_memcpy_runtime(data, data1, size1);
+	efi_memcpy_runtime((u8 *)data + size1, data2, size2);
+
+	var = (struct efi_var_entry *)
+	      ALIGN((uintptr_t)data + var->length, 8);
+	efi_var_buf->length = (uintptr_t)var - (uintptr_t)efi_var_buf;
+	efi_var_buf->crc32 = crc32(0, (u8 *)efi_var_buf->var,
+				   efi_var_buf->length -
+				   sizeof(struct efi_var_file));
+
+	return EFI_SUCCESS;
+}
+
+u64 efi_var_mem_free(void)
+{
+	if (efi_var_buf->length + sizeof(struct efi_var_entry) >=
+	    EFI_VAR_BUF_SIZE)
+		return 0;
+
+	return EFI_VAR_BUF_SIZE - efi_var_buf->length -
+	       sizeof(struct efi_var_entry);
+}
+
+/**
+ * efi_var_mem_notify_virtual_address_map() - SetVirtualMemoryMap callback
+ *
+ * @event:	callback event
+ * @context:	callback context
+ */
+void EFIAPI
+efi_var_mem_notify_virtual_address_map(struct efi_event *event, void *context)
+{
+	efi_convert_pointer(0, (void **)&efi_var_buf);
+	efi_current_var = NULL;
+}
+
+/**
+ * efi_var_collect_mem() - Copy EFI variables matching attributes mask from
+ *                         efi_var_buf
+ *
+ * @buf:	buffer containing variable collection
+ * @lenp:	buffer length
+ * @mask:	mask of matched attributes
+ *
+ * Return:	Status code
+ */
+efi_status_t
+efi_var_collect_mem(struct efi_var_file *buf, efi_uintn_t *lenp, u32 mask)
+{
+	static struct efi_var_file hdr = {
+		.magic = EFI_VAR_FILE_MAGIC,
+	};
+	struct efi_var_entry *last, *var, *var_to;
+
+	hdr.length = sizeof(struct efi_var_file);
+
+	var = efi_var_buf->var;
+	last = (struct efi_var_entry *)
+	       ((uintptr_t)efi_var_buf + efi_var_buf->length);
+	if (buf)
+		var_to = buf->var;
+
+	while (var < last) {
+		u32 len = efi_var_entry_len(var);
+
+		if ((var->attr & mask) != mask) {
+			var = (void *)((uintptr_t)var + len);
+			continue;
+		}
+
+		hdr.length += len;
+
+		if (buf && hdr.length <= *lenp) {
+			efi_memcpy_runtime(var_to, var, len);
+			var_to = (void *)var_to + len;
+		}
+		var = (void *)var + len;
+	}
+
+	if (!buf && hdr.length <= *lenp) {
+		*lenp = hdr.length;
+		return EFI_INVALID_PARAMETER;
+	}
+
+	if (!buf || hdr.length > *lenp) {
+		*lenp = hdr.length;
+		return EFI_BUFFER_TOO_SMALL;
+	}
+	hdr.crc32 = crc32(0, (u8 *)buf->var,
+			  hdr.length - sizeof(struct efi_var_file));
+
+	efi_memcpy_runtime(buf, &hdr, sizeof(hdr));
+	*lenp = hdr.length;
+
+	return EFI_SUCCESS;
+}
+
+efi_status_t
+efi_get_variable_mem(const u16 *variable_name, const efi_guid_t *vendor,
+		     u32 *attributes, efi_uintn_t *data_size, void *data,
+		     u64 *timep, u32 mask)
+{
+	efi_uintn_t old_size;
+	struct efi_var_entry *var;
+	u16 *pdata;
+
+	if (!variable_name || !vendor || !data_size)
+		return EFI_INVALID_PARAMETER;
+	var = efi_var_mem_find(vendor, variable_name, NULL);
+	if (!var)
+		return EFI_NOT_FOUND;
+
+	/*
+	 * This function is used at runtime to dump EFI variables.
+	 * The memory backend we keep around has BS-only variables as
+	 * well. At runtime we filter them here
+	 */
+	if (mask && !((var->attr & mask) == mask))
+		return EFI_NOT_FOUND;
+
+	if (attributes)
+		*attributes = var->attr;
+	if (timep)
+		*timep = var->time;
+
+	if (!u16_strcmp(variable_name, vtf))
+		return efi_var_collect_mem(data, data_size, EFI_VARIABLE_NON_VOLATILE);
+
+	old_size = *data_size;
+	*data_size = var->length;
+	if (old_size < var->length)
+		return EFI_BUFFER_TOO_SMALL;
+
+	if (!data)
+		return EFI_INVALID_PARAMETER;
+
+	for (pdata = var->name; *pdata; ++pdata)
+		;
+	++pdata;
+
+	efi_memcpy_runtime(data, pdata, var->length);
+
+	return EFI_SUCCESS;
+}
+
+efi_status_t
+efi_get_next_variable_name_mem(efi_uintn_t *variable_name_size,
+			       u16 *variable_name, efi_guid_t *vendor,
+			       u32 mask)
+{
+	struct efi_var_entry *var;
+	efi_uintn_t len, old_size;
+	u16 *pdata;
+
+	if (!variable_name_size || !variable_name || !vendor)
+		return EFI_INVALID_PARAMETER;
+
+skip:
+	len = *variable_name_size >> 1;
+	if (u16_strnlen(variable_name, len) == len)
+		return EFI_INVALID_PARAMETER;
+
+	if (!efi_var_mem_find(vendor, variable_name, &var) && *variable_name)
+		return EFI_INVALID_PARAMETER;
+
+	if (!var)
+		return EFI_NOT_FOUND;
+
+	for (pdata = var->name; *pdata; ++pdata)
+		;
+	++pdata;
+
+	old_size = *variable_name_size;
+	*variable_name_size = (uintptr_t)pdata - (uintptr_t)var->name;
+
+	if (old_size < *variable_name_size)
+		return EFI_BUFFER_TOO_SMALL;
+
+	efi_memcpy_runtime(variable_name, var->name, *variable_name_size);
+	efi_memcpy_runtime(vendor, &var->guid, sizeof(efi_guid_t));
+
+	if (mask && !((var->attr & mask) == mask)) {
+		*variable_name_size = old_size;
+		goto skip;
+	}
+
+	return EFI_SUCCESS;
+}
-- 
2.53.0

