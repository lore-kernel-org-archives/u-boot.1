Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141C3606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RJzkpj0S;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iRkfVC5L
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E4E6360F04;
	Thu, 17 Dec 2026 12:28:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bpKlCqW21Nf6; Thu, 17 Dec 2026 12:28:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 40C1D60F23
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510514;
	b=qzimLgUCIZz+RKg6dCLOjCTZsBwY1RWiXCLdxIkTrnPEEf2GjDlmuS0dZqr3ICGV2B0r
	 ijjSiWFfpHP6neUquOYB8V1UQKUE/UmlgcaBC1L1FJbiGviEYQuNqtNK3NGWZ+7Vos1Tp
	 vDbTZaS8BDjQRc+KZp+Hh2hNDcB74BUp1nQlzH3GisnXBiBURnAqN9IS+WwM66Sl7Wd1J
	 ANO1/ORCwWBIP1g/KXJ97O/g8eVTBjWgQo5dI3FUNqqUEhYT8ksrF+g9EDmfySM1gkf8c
	 6Q0l/12wjoJJzbKitzBzh8pgvYrDJsFh6Zs7S1Y+GZf1wdo3AvWhnyv+nIwdzycmtIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510514;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=FdsflADU0YIAau9mzldKFAVfZk4GOZZq3oRMQc+FdqY=;
	b=NeNS0QSnlB0ft41u5KniHBwUAU+3Me9RLkBmBHK4D4do/fGPxTDxPJn/0eca6o20DiNg
	 zjKaOyWmUI1By4fBNeMl604RWR9Xa8b0l2NsFcaYGhz1p5umN9rRmdluLWe8AUPLM26Id
	 0uFTV8PCmzkDmXTz1fwP/idOtBU8BZCbBvsbmkg8LTVdmi8DQ2uWQqth5RRYUcjIitRzc
	 VGnA9AkMIEsse2y8+4KR/sniUDGIOIjy2uBrgso03WD1ujnNMdwybjV0wXHop/Tb5MFqJ
	 hXlsjxMGLuENGm8tJsGU4CP95b+M+5sdtgy80WBOmdhRXkgEANpxXnEgY8egTdJ2uRA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510514;
	bh=FdsflADU0YIAau9mzldKFAVfZk4GOZZq3oRMQc+FdqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RJzkpj0Si+Q27SOntEbex2slcV/G1rPjq2RUm12qnB9+p56dKK9kDuimBXj15AzJq
	 tRM6FvdkIz621df2DR7QH0VdhzuQtMR1fy3q3lGbLmSJdKLUr7MeCmzK7ZmjMEHqPC
	 CijsSo3pI7ah7NAj9fdD435i39rjQVnezcxM2qVuVw/glizvkxdAoJDVzst9JRfTmZ
	 vphlZCUdKArn7hlWB3UjWyemF8eIuwGlvmjLg64/5Ip3baBNh0uKX85rNSAc1fEDqo
	 Vs57xvrlsM5WLq/j+q8llwXJPoS9NcIrfPSKD7RNNJUnJDmcC2MXgwgHB2b9aLbD6V
	 GqtHFcFF+20cA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 40C1D60F23;
	Thu, 17 Dec 2026 12:28:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B23011BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A406D40B9B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2lajtOriog6e for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A061E40B83
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=iRkfVC5L
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A061E40B83
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:31 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so547692f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510509; x=1798115309;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FdsflADU0YIAau9mzldKFAVfZk4GOZZq3oRMQc+FdqY=;
 b=iRkfVC5Lwg1ihd4XOg4ZZq5gVrEpd5Kq/JJCbVtzrVnr+CHNYaPBK+OtJ6FRk8sg4X
 cMTmXlcYIuSeYeMIL6acjAFwkvpk7p76zWL8w8q2nvIvDqU2NHGWjRyre9XL5tiMSDfj
 eNQ8qGGEMgKkon32Y7uDWiYrjeF1XMgbfn6+gegZcSIvVg1TI3hYC115VnZO5lRoxxon
 l/HDCtxBlwe6Ijt8TPocwQ2yqeM1z6xzT3AOQUVK5kQmPY4PCQjRa13MOgAPtu15A7pJ
 Yu99bMFcSBpZ41k/6Cq3pQtZ5bJxPoLh0/jVdblfHTYJoEgP8gv3T5dSGyHkcECFredN
 BDKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510509; x=1798115309;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FdsflADU0YIAau9mzldKFAVfZk4GOZZq3oRMQc+FdqY=;
 b=dzD7SROCEN/4djcdgDdzdTuenFpsyN7vK/C1TIv2PkftPbDjBtBMOzGNjAgDDmE+rx
 GaYVsM7Ju78Uf824F+RCwwqUBGdEDlK0+A9Rtb9pki3SmeOrh3WQUqGo/Vj5Em4DIGez
 +PufRNGnAhWvK1msNCTkQNf/k56MqkaKsEfun1Wiql9rEz927p/YH/8loLPHNWFMx8ur
 7Y1CYmdPoqBIcj06NYE7A/4Oej5ySn0W+bXIwzQsYVNxxK4luH+f8cEO3j3okaNdK1OO
 1lOeUPrBsE3NmMd3T/6sZVy+yCufvwhWUW9efRAS+dGHjBn7FO8lZxvv7Y88+hWMbISC
 cbeg==
X-Forwarded-Encrypted: i=1;
 AL+hErEbWoR+AUy0zHW4t5pFxae0+Ei59iXHzsKtju3GTshaStuYL4Db0KDH/NuuIYFbI/nKHDIAufA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGH7ED5JfGTFGF98gsdL4oi5AovYC0Qphx7Hiu/OxU6B5WKizux
 X6gEP88I6XXbjfpSVu+TFyHi8NpvpHbb6dTXj9kQ0eHiAh0mqd3RRhYrApBVUz7B+Zg=
X-Gm-Gg: AZFdTZdjYMqhOmsFSfs1L7ovGT/Yj1Go37F7md9qtundhUCLoz6wClJZMvVVf3Bei3v
 7UH1JNW5tTcSGO5lXOIIsLn3QurMsZiqkiTg/AFwNtDHKe1Z1o6DqnMCEytLYnHJmU4rFPjb+hp
 wymdF7l4XdPxLKL7zY8J6RwLn1zCClXBpFid62nht6VyDTtXWKnlGa7c96dk7mOr9ZuYnN4It6R
 kWwnVNxiCxxlGLG4Ja7CfZgEHaXMC6GKUNv5XV60c8Wp4Q9YVq/DfW1m3zOjY0otiASusE9GyAz
 8hi5wpM62btpYILiNEkGdvqirqX08pqKFKON/tPgUPSQ9skUAYoRWBk5iqDIQPd9ywk2TNT7oPS
 S6kpgqiqDmRIPQKI142O4zO+kzfClOyOUzyHtH0sC/3q31WoO7ZZYfebIyl4h+Zs53wK12QvTfI
 8mS8UzsDMdQtC6mD1NMrOi1Qx/b6saTwMabrSkk3XG9qivKN8b+wGhypF9nqfD8nP1ImvLEFqzO
 SfQZ8LXqRttP1Pt5PRGvJOSQudnLW+/wi9oSdbgBEchFHyKt4rfLF/XYNOxU1nOb0SrWm3iZ8d7
 LJvGBNNMG6+wWNzb55WpUYlqgTS+SiG2/L1yzjcHW9uiFxu1b+4/0HjFB0vPeR+ji34k/nVPIkz
 W5SuvpdxOIxiW7dLeaTEuPaYn9rnQ8R0nLbrrZ/FrY+OTBvmrDVr7+t/tKPMBL8IzMyHrSmxD3e
 Wqlb0O9Zkcem4kbiRBHsDh49K3vG3qZB0Y2TWMxvmEwBOUrXwSc7L69AP00BoU78JuFcoAnmdpi
 xOj+6UzngANSc7NJRG9tS0DVynZdi8dfxxpJqv1/0RzXWRkfz3D25Zp8sgslM5jhUDI/VPQIln6
 aWaRn7yllyyftTmIwqYyaiiapJNFrzCjuO/7+vGaDBDErBcA2h+v3TTiBi4b/TZfyvMsT/ZU0FD
 nU4ltIr4mMr8MoJlRqWmfejRwpzej7inYvi5gCNYFaGpT2c2mD3zMsQIwcr3rVe1YiSCDocu9WL
 bJy9EUHvTFNLHTSTPsXaNi1OjebGfPNzE=
X-Received: by 2002:a05:6000:2402:b0:4a6:d298:8328 with SMTP id
 ffacd0b85a97d-4ec1edcbff0mr3114473f8f.54.1797510509332; 
 Thu, 17 Dec 2026 04:28:29 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:28 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ana Bobillo <anabobillo3@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v4 08/15] efi_loader: reject a PE section whose end wraps
 around
Date: Thu, 17 Dec 2026 14:27:03 +0200
Message-ID: <20261217122750.2860410-9-ilias.apalodimas@linaro.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ana Bobillo <anabobillo3@gmail.com>

efi_load_pe() computes the end of each section as the sum of its
VirtualAddress and its size, both u32, so the sum wraps around before it
is widened to unsigned long. A section near 4 GiB then yields a small
virt_size, and the memset() and memcpy() of the section write far past
the allocated image.

Relative virtual addresses are 32 bit, so reject a section whose end
does not fit into 32 bits. barebox, whose EFI loader is based on this
file, fixed the same in b6598389d46d ("efi: loader: fix integer overflow
in PE virt_size calculation").

This runs before the image is rejected when Secure Boot fails to verify
it.

Fixes: cb149c66342c ("efi_loader: Add PE image loader")
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
Reviewed-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 lib/efi_loader/efi_image_loader.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index eda18d86b6f9..808ce258e526 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -1056,9 +1056,21 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 	/* Calculate upper virtual address boundary */
 	for (i = num_sections - 1; i >= 0; i--) {
 		IMAGE_SECTION_HEADER *sec = &sections[i];
+		u32 end;
 
-		virt_size = max_t(unsigned long, virt_size,
-				  sec->VirtualAddress + section_size(sec));
+		/*
+		 * VirtualAddress and section_size() are both u32, so their sum
+		 * wraps around at 4 GiB, on 64bit systems too. A wrapped end
+		 * would make virt_size too small for the memset() and memcpy()
+		 * below.
+		 */
+		if (__builtin_add_overflow(sec->VirtualAddress,
+					   section_size(sec), &end)) {
+			EFI_PRINT("Section %d virtual address overflow\n", i);
+			return EFI_LOAD_ERROR;
+		}
+
+		virt_size = max_t(unsigned long, virt_size, end);
 	}
 
 	/* Read 32/64bit specific header bits */
-- 
2.53.0

