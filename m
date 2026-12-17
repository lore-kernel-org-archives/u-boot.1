Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D38606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=E0t9YEi+;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vyinAW7g
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 787888219B;
	Thu, 17 Dec 2026 12:28:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ozPy21lyOcY7; Thu, 17 Dec 2026 12:28:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C72FF821BA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510518;
	b=SZ2xMjACktIQRPNNnGk5S1fby1qt8OC4b2opsrZ0Fjx8ymzOfOwGG6oFen+fZLYwCSAg
	 5ALst8BJXED1ZkPVxeopszfnP4XmsyAYI2ANt7L1Y7hwZac3arSKlecEAH6huId0Xd/+q
	 RTxuJ64OE2RX3hwllaNRkxS68eG13sSoPZLeHpKawfUPhYnPviB++gvHC7Nf3r8dQI6TZ
	 keBBYcUtH8x5MQ0bY6klD9CrIyZEOxIovXTMAAMsF6YQcvizvaC1FIoQn5Bei2/6ts7t9
	 LfTVP+/2ZS7//PK55jzviUzaKvm8jBan8jbVIhaFD2XQK+0PCmuD2QATw6MJx0DcMXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510518;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=BAWHCGB5gzoEQMliZPXvDiZ9ZNcNOJxxhbcOfo0ZoTE=;
	b=rkEG9UYCrWIOv+mmpwZuermxyIBau71fRTrANkQcYaC1ADhATdqFfHhMOoaQMoXhInH4
	 yh0lg3iASS2sTlllMMlpq36i6te6abrGOicITRHdWy8e1VTUxOZv5p1R60zBgzNN1Rum7
	 PqqlyF/ztCU2utugo4TnTIXjjUbK1EWe04/c23kU91U/5h+GooJ5P8Gyt6WrGlPBbGeQd
	 jCuf3Jgiix1GGqE4iG8l3S147EHDAmgY00+ecNrN0cMxt23q2dUTUuRMxzIwNn8bkhi9l
	 7d7Z6pHot4PTA6SUSYOPfNqU5v7OgPPM8vmcZa09AX31EAuQYxGFKZ3sI/ih4V3cVsg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510517;
	bh=BAWHCGB5gzoEQMliZPXvDiZ9ZNcNOJxxhbcOfo0ZoTE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E0t9YEi+ouATrJHBc9E1zQkmyhWZu2zHvqNHrPAnR3mAfwPybrvV2E5zv9AT4KHwk
	 qvCSZO/ekXeEgvtQJhFi4lcg8UGQh6yLw3WJjO0Eu8k/ka8t9W+IeqC9sz5nTJ1Ht7
	 164QoTJN9Gtz1AcJuZCY1KE/cTNAaGuyWly6ACoFFPdmcpRgIyF5DeQThVAlwzUBQJ
	 +MZeVPx9gd4dv5VhuDHpsIghILy1gvaLwgi8eWiaqNZDDPyOe29afQH5N0SRPLAVKk
	 1U9V5Xz5cqSlFoy962TXpwBL8xVYV1xH0zgQN7xyJI+vC7cWmVRLiOut/UVLAUlITV
	 /zYXKNDMRk24Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C72FF821BA;
	Thu, 17 Dec 2026 12:28:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3AACF75E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2070D4070D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XYkd78jcG5_n for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3169F40722
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=vyinAW7g
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3169F40722
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:34 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so507387f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510513; x=1798115313;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BAWHCGB5gzoEQMliZPXvDiZ9ZNcNOJxxhbcOfo0ZoTE=;
 b=vyinAW7grDCUuh6g+sOB0lmLQ+bnWBxJz0ptOdzzTatuUTLNKOVq7y5rc956mcEbN8
 Askeutp+Q8XahIaGY/cGLx7IECRZPIWguhHljBr1hB0g4DKWqD8309LBAygDP23+Uc++
 7ZkU1KSaNLJErZJIXtMxn5Cy9hKK8QHNHNHn1OPznRDQBVPgYm6q3qGcViM3/xWycGDX
 NjTgjunLhXhGKelHmyJpH8NhEevPr8P4EX6f62M4czXvReG5LAhYXltUr/Ds2L0/nxPE
 Ty7AUXq1lfxt+M2vm383Ds8/dDuydunPx9x+qj8uuXp+OqW6K73WSCcmvixFmBPfIiaG
 H7bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510513; x=1798115313;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BAWHCGB5gzoEQMliZPXvDiZ9ZNcNOJxxhbcOfo0ZoTE=;
 b=VyJE97d0wew0w8K23U+Ci4uXEmOYIKhbKrkOFHk0xNOYzieHvR5JWz/cZ7HK9m3VNP
 6jKtZaVhU2DWw3OSurRgcO/CWIJxVy8oqlpMD76qUCg3aSfZu6CMol+PVwMdfkN1Jduh
 U8lWQtVSDHFLz/VqSnSDqL84UwLgKFSxtSYw0N0IjXPdaHaAzkKveqYIbSx6EJlDh4V+
 OpP6w7l3mTPTmeEUScFL/3KE3Dr3PEOPcFIv9ppbvnPA6XaBPkgtpR1DCn+8c8v/RdL1
 roRoFp6LjgBVpuXoW6b/VHBXwHS38DoMuvbQFembO1M+AiWazYvLZKi055sh5WomUfXO
 cs8g==
X-Forwarded-Encrypted: i=1;
 AL+hErExooK1EfYhDiKEIkSoEIVdg6ClGmJdgiuZac5QOPDyYeUA4Sl0q6O9zNsBfqqyFIbX4ErdTo0=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEbfz6tYezVZkUGTbtDtxbJpuRR9dTftILohLBnmMHSCIwElsIg
 c8aAPo494zuW8ypvmUvwZvmhgW91htzX3aPyNtpcPZ6oTywz3l5v6kJHygILWkB46Ag=
X-Gm-Gg: AZFdTZdvutgFBjRAJ6RYjpH/FLPQViYp10ZP4kpNPxaV4WDlG0LEMqSADdGER6egkmR
 oFtlW9Nn04bVAoTpesmu1HW30BMUE/cr2qQlvCsU83bAYEwOXa2W0simFjaLBhb1lgLzGC24Z3a
 i3BR2wY5XptSSDx2fbKt1FwC3lMfu8SPGT1ptZRK0J8wn9hVVZVf4DkpO1vH1f8Tv/I1isHG1A2
 3Bev5Y3r42/SsnjxA8R4IPLlaKzNhkuShXBzbANxCsq2wfGBgd5sk59QOO2S51/mHrSWXfEtkRw
 T7+7x4Gj5HAvqqYPpVN+/WraKeE9ZuB4lK3Qbafir1mK9fKI00pMug41/IL/gPlCi37D8M9xSc1
 moK7xAragsSnmjusOJMd8BgOSl6AR7zZC1ArDgD5Ajzx9lsifto4nFCM8XDJx58wg1YqDnxX5gi
 BBqVWHS04FR2RrV6EckLABLIZbxfMwoCvkULOchWkLP8T/URW3WtwoIGhn+BpWH4CndLRkd1kXF
 CZd7oqvoTOy2e7osPuj2aoKK59iuJsc7072j5EYScdFWwElxSZSkvA/A7xQDfKU36A2meB5lyid
 MKSZOwC7WbWtmZwxgsXSBcClOWnhirz7u6Hhb0DFX4gvcQ9nttNm/IkI4mRxbVwbDdbyCay9mit
 9RtY2DAuNrSH4ueXW+HXHLW+1b0IDN5WCJ+/mGq4sxbaS5WbN/HZ46XCWJESK5IjhA6YLQVT6Lb
 CqyrwX57V1RCWhC5M2wAxqg+F4BKYXbsVioLF/0BJ7OHt/L3gA6mOq/iXuMGuByWXVqstRmswDe
 UJFQ3ec6oT05mHyiXr80HwWyB15m3pWDHk2/3MGNvnCyvtCfdAA2u/Cs5lFJm1JTAZ/c3iPLvM+
 7/Rk92S+KyYnF+Ld3OwuAiObvX7ZWTKiKwPSNmL/rTDiBVwlrVg/lQyZPwqAxnhZCE5NSqCPhZw
 o1c410YLYpxF0XVLrV1p3rv69H19Oduw/GVxS8ZtuyO9o8QDfZ/QajDFMk9ZThriosahP+EeSTE
 ruWuO1BMOUhdzxtyraNZwLJ3614rsr44c=
X-Received: by 2002:a05:600c:4e12:b0:4bb:56bb:1196 with SMTP id
 5b1f17b1804b1-4bd9e0ced1bmr32385935e9.23.1797510512696; 
 Thu, 17 Dec 2026 04:28:32 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:32 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ana Bobillo <anabobillo3@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v4 09/15] efi_loader: check PE section raw data against the
 image size
Date: Thu, 17 Dec 2026 14:27:04 +0200
Message-ID: <20261217122750.2860410-10-ilias.apalodimas@linaro.org>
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

efi_load_pe() copies each section from PointerToRawData in the image
without checking that the copied bytes lie within the image, so a
section pointing near or past the end of the image is read out of
bounds.

Reject a section whose raw data does not lie within the image before the
image is allocated, also when VirtualSize is smaller and only part of
the raw data is copied. barebox, whose EFI loader is based on this file,
checks the copied part since 552a54e4d357 ("efi: loader: validate
section raw data bounds against image size").

This runs before the image is rejected when Secure Boot fails to verify
it.

Fixes: cb149c66342c ("efi_loader: Add PE image loader")
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
Reviewed-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 lib/efi_loader/efi_image_loader.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index 808ce258e526..4d64d247c247 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -1070,6 +1070,13 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 			return EFI_LOAD_ERROR;
 		}
 
+		/* The raw data of the section must lie within the image */
+		if (!pe_range_ok(efi_size, sec->PointerToRawData,
+				 sec->SizeOfRawData)) {
+			EFI_PRINT("Section %d exceeds image size\n", i);
+			return EFI_LOAD_ERROR;
+		}
+
 		virt_size = max_t(unsigned long, virt_size, end);
 	}
 
-- 
2.53.0

