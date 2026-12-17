Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFE8606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qHVTZehn;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MyM4hdj/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5EFC782225;
	Thu, 17 Dec 2026 12:28:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sxioyVqBmP2M; Thu, 17 Dec 2026 12:28:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8A28B82215
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510530;
	b=cl+CvBC+XIEqbgxlcTxYy0wBA4+oxiUhMfoqvFFVF7wYlw0EDNoq60fF5t6z55PDrdWk
	 jM2ti1RQ6vw3cSSstXXg7uiKAMSvdVS78S+y7ajsD2i6jTY9aLtV7YRPxXifqqthcHpgb
	 HDH2yEV5YzBkfA1zl8IP1n4x4SztqC4ozAT+F7/9/TYijVCc+ULNaHWMDMFgGkkM1J1RX
	 Tfvm4tW9Ik/DytzYcama1vEdOQuoJtv8VGWzpjOkIJ6sVh6KcQcUwmDWH38L1qpVmoyg4
	 o2Hk5iKOlpvQD5ZSOcApQo5Mtt06FroPjYA4srcmRcPpa+TmZFBxinA9bgith5hpAeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510530;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ieoCUelE6hUSjHJrSvGGE5QQu8m87E5PfdLDaMiAY+k=;
	b=p7D8SRqmCRktY2GSHFZS4IhLMgDlzeEu3hyweth0V/lEoo9ufxiXPdjjOogPHJJo8ux3
	 y0pmvEjBtuIKsAPtexexXYAdYuh/EgSbnYFi31/02Wvy2jB9A56IBZYfhsy3vR4Y7Vabr
	 H4uyJHzKO02JIyRPObv80a2zlHIdKdURQZdaXOO+g9GiMNVq8pnv2OAf637BuxjQD8snL
	 UDd/mHHhSBqiQiYjaLoP4z9JhmFG9gQPRLIt1usbr2TZPPXXyEKV47upyGF4xyV2YefeX
	 NR6EgUtG2knOaAt0VT/uWSOI8hQlHw7qopkv+OzRnmxiXxD1LPyde5Aqb4Gir7NPsuw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510530;
	bh=ieoCUelE6hUSjHJrSvGGE5QQu8m87E5PfdLDaMiAY+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qHVTZehns8LaqjOhxuobhMUPAuwtfTiC3XAHPo3CoPizjWlCQ8DGO6QFGX7sohnNx
	 rH4hmuKP1Dbv4ZI1IZZ37FCpWrif7oWdWW2zqvK+Rl6lnkrfW00TCGdBMroQ3fVFd1
	 CARS4JMhUESp08EypQR23pIN1F3RilhmCduGsAZeKEi+xlwdf0b3DhcoqhqHSm1uqA
	 9amuQ2qYZZVwnRMjZ/rB8u1nFuyjVLAYVdIMqrN3H9wWyTEaVIOTuAGZJ18Kmm4fvB
	 oBVGBKi8KT6AsifxYcV1p/IK3vHyczQotiDBtUef6d7RQIhVwDeA/rMuwzWXUWkryP
	 /EZWRB8N4A+Cw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8A28B82215;
	Thu, 17 Dec 2026 12:28:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EC2FD7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8559160F35
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vejCGKEtrYys for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 75C4860F3A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=MyM4hdj/
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 75C4860F3A
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:48 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4ebc89fc808so474218f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510526; x=1798115326;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ieoCUelE6hUSjHJrSvGGE5QQu8m87E5PfdLDaMiAY+k=;
 b=MyM4hdj/08J7LhA5s0BszJaWCwZfZFM4moNUIRb6Zahp9ook1wsbZmbqMWGBdwdmoU
 0oZgNpeUwFmc7V5c0vxpju5bTMG5AYDj1iFXAFkVmFPr6Umf4TlARyeSuDUApUG3uIw6
 OAjsyTT43HP2T2rhniPdaB4qqj6Ubjfy7JNhO8hYQAdzKI4XhLi49UE5++S0OL4G72x8
 8tewnW2ihMxFrw+AOnPEbkpHHS8oFTPJfnBpVaR+emXXqFubuwkO129B+IMyZsJ/L8nu
 Ls1ePHtnhB23cLDbeP48g5r0dmsJc3Yqy2vjNpK3+seHE7Vuq+nhZDPeMDVIx5o1znJK
 23gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510526; x=1798115326;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ieoCUelE6hUSjHJrSvGGE5QQu8m87E5PfdLDaMiAY+k=;
 b=UjkOy0RnW/r6lQ+EnfBMEV7MJKpL3TzIah9uo2m2CNbc5c/hAtwiaYiL7ySIWPBeyJ
 vneqhJbV14ipZhwVReAuOf79Fbp7MoTs2cVfSlZcbdVve/vZvMYgXGYYvyMRH2EeK/vo
 qPACXuq6xa1fOLIAo7WmjCNzY6lFGhHaiyxYvR97fUAquuvCjDS2AdVzKTmXri4PUKYG
 3KLyMYTtAblki5B38uAqIeHPNDAhqO61DDWZ9S9yJrUbfnVz1MloI8hCG9bZAvr+GcH+
 bYjhoEJZnbbnXu8cAwh25vktnqQMoo66jSqjqWpigEHUnZozlq4uTGXZdk9v7Zzot19l
 EdPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFFNDdqHquVNQsVGODSkgXU94Xzd2+CtN+LrSNevHFX7BvC7esnAHZ4nBxZpDau04dLQfx3/SM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFZvzjbdMW6DpY4dw0lW0psVt3NdSwlx8wssdBF7usDu+kuwf9J
 BE22zSyNeTH3AAFIyEJD0B8OTNTvNtaBsZ1TSRY/LKw1HmQ3tXXqAa6/Ck57VdhIiSFINYunMOv
 SUTEYLuk=
X-Gm-Gg: AZFdTZcjn4Elqyj3fmEKH1AIUuTe7MrWLoHMnsAW3P2S16WxM5aEoOj8u6q7qkq4n8u
 sINuxMNYg+hMHS9bkmSNLLYQnkLA8L02LnQ+JOTlyi9A3gb1SdFRuJ8c1v0IhVpWSzHIRS/PT2X
 Bk4lniKoR27Fpg/A/0idENFVyiKX24DcVS26w7UNh0ZkbKiEYRJ5/j4xL5Uyi8lk9RT/U0Bfr3i
 A0Id+6RLh2CsCquZ9pxnNyfUJxdS4Es3rSgqecHPT1ij/lQjl8lpx0TSqC8RCbgrwDzlMGARqw/
 PRs/IjSn+bG2pmnxQrDewphhu/j1W3PCNUadOf5KRZRVvTUbvmV8D2p1bmseU7sme83NppW6iN3
 9OYGfy165h5vhDWQQ3i15bOaSFWI821y/lQoJzzu0n8i6bgU2vSmSN8ZCzUPtTe1ng2/jKX85Sk
 qbs6lZg3t/noB0KqGfGLs1qqBCfJbxQKPLa6ELiF6JVCuoluH7SpPeQNBXWYC5s1eq2jB+cSRSk
 bgn5PMXJ/IwJ21paUP5wuELD/mdzQ2c9bV4rbcflqAbPgB6uY7CXNrfBdxBQo9ClHrgvTsqpjJi
 2GDyzDYsWxGyf8rXU+0Ywm+oV+PfnVGERF3H+f2s+RJwYVZdRHH7NcXMqaJWwj/7PHhhWOWpBlX
 /cufn4WK9S8lVHV0Escr3x/pZA9zK4GcLdCBdlrCMV7BYYibCC0A9svCXwsBsMRh7peC+N5NHaB
 pXoOy2121daDQU6WNeGh/m/lXdmL4/mck7jefkkQkMchNhYJlkAMSlr3idiujRB2k1Pto/EtzeM
 u2LpnCB0ah8y3i5cQJlXzBiuJjZ9Y2YNjT2urNss99beExdEZT+fxWaPjxbo4Ui7K/VWpn/z/Xk
 MnrHSv03iz87yatqsmIuOQ9vJUxOKOdpRfl04BX80AP3CFoCfr7W7vo3g0lIctgbwxBo31jyMdK
 07wKvkzWbNsnJt2sqHlZkJPOMO5SnpTcK4iEbk/dL0RlLX768WDjHbPJGTlcUa04xehcCnW0jOV
 JUnIBG3QPxJEEJUiPm/ziUhcwKp9eIRjU=
X-Received: by 2002:a5d:5d0c:0:b0:4eb:c89f:c7c4 with SMTP id
 ffacd0b85a97d-4ec1fb495b3mr2907485f8f.32.1797510526471; 
 Thu, 17 Dec 2026 04:28:46 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:45 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ana Bobillo <anabobillo3@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v4 13/15] efi_loader: refuse a PE image of an unknown subsystem
Date: Thu, 17 Dec 2026 14:27:08 +0200
Message-ID: <20261217122750.2860410-14-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
References: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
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

From: Ana Bobillo <anabobillo3@gmail.com>

efi_load_pe() loads an image whose Subsystem field is none of the UEFI
image types as an application: efi_set_code_and_data_type() only logs
"invalid image type". Such an image is then not measured by
tcg2_measure_pe_image(), so with measured boot it is refused only as an
image that cannot be measured, and without measured boot it is loaded
with an application's memory types.

The UEFI specification defines subsystems 10, 11 and 12 for UEFI images,
and LoadImage() returns EFI_UNSUPPORTED for an image type that is not
supported. EDK2 does so in CoreLoadPeImage(). Do the same here, also
for IMAGE_SUBSYSTEM_EFI_ROM, which was given a runtime driver's memory
types but could not be measured either.

Fixes: 36b41a3cedd6 ("efi_loader: allocate correct memory type for EFI image")
Suggested-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
Reviewed-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 lib/efi_loader/efi_image_loader.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index 69d4ee34aee4..fcb35dd37555 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -253,8 +253,10 @@ static efi_status_t efi_loader_relocate(const IMAGE_BASE_RELOCATION *rel,
  * @loaded_image_info:	image descriptor
  * @image_type:		field Subsystem of the optional header for
  *			Windows specific field
+ * Return:		status code, EFI_UNSUPPORTED if @image_type is not
+ *			one of the UEFI image types
  */
-static void efi_set_code_and_data_type(
+static efi_status_t efi_set_code_and_data_type(
 			struct efi_loaded_image *loaded_image_info,
 			uint16_t image_type)
 {
@@ -268,17 +270,15 @@ static void efi_set_code_and_data_type(
 		loaded_image_info->image_data_type = EFI_BOOT_SERVICES_DATA;
 		break;
 	case IMAGE_SUBSYSTEM_EFI_RUNTIME_DRIVER:
-	case IMAGE_SUBSYSTEM_EFI_ROM:
 		loaded_image_info->image_code_type = EFI_RUNTIME_SERVICES_CODE;
 		loaded_image_info->image_data_type = EFI_RUNTIME_SERVICES_DATA;
 		break;
 	default:
 		EFI_PRINT("invalid image type: %u\n", image_type);
-		/* Let's assume it is an application */
-		loaded_image_info->image_code_type = EFI_LOADER_CODE;
-		loaded_image_info->image_data_type = EFI_LOADER_DATA;
-		break;
+		return EFI_UNSUPPORTED;
 	}
+
+	return EFI_SUCCESS;
 }
 
 /**
@@ -1127,7 +1127,10 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 		IMAGE_NT_HEADERS64 *nt64 = (void *)nt;
 		IMAGE_OPTIONAL_HEADER64 *opt = &nt64->OptionalHeader;
 		image_base = opt->ImageBase;
-		efi_set_code_and_data_type(loaded_image_info, opt->Subsystem);
+		ret = efi_set_code_and_data_type(loaded_image_info,
+						 opt->Subsystem);
+		if (ret != EFI_SUCCESS)
+			goto err;
 		handle->image_type = opt->Subsystem;
 		efi_reloc = efi_alloc_aligned_pages(virt_size,
 						    loaded_image_info->image_code_type,
@@ -1144,7 +1147,10 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 	} else if (nt->OptionalHeader.Magic == IMAGE_NT_OPTIONAL_HDR32_MAGIC) {
 		IMAGE_OPTIONAL_HEADER32 *opt = &nt->OptionalHeader;
 		image_base = opt->ImageBase;
-		efi_set_code_and_data_type(loaded_image_info, opt->Subsystem);
+		ret = efi_set_code_and_data_type(loaded_image_info,
+						 opt->Subsystem);
+		if (ret != EFI_SUCCESS)
+			goto err;
 		handle->image_type = opt->Subsystem;
 		efi_reloc = efi_alloc_aligned_pages(virt_size,
 						    loaded_image_info->image_code_type,
-- 
2.53.0

