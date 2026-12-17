Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14902606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=xnWrtilW;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NGHPunYt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A4D8060F24;
	Thu, 17 Dec 2026 12:28:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Efgs2mlRTgyb; Thu, 17 Dec 2026 12:28:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BDD8460F07
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510495;
	b=YMUmbks8bUZwPcZEfeHPoWepJBuW1U6tOVcDgdkCzTKAec/j+xeLxx1d2ToowB1SmrwP
	 xEqRHqkBkdlg6gSvORZAyccU0zgyS/zoJ64gdz7fawLviRhNErLqiiFS/tJc1bzY0xCBi
	 9drOp0ydDfQdAsQe3mNW4gfbEgGbEg5KYy+B9BGrrNRRUba23lyyjBDrOplVSDGC7Ay9t
	 mlimxEfIHs0AS9LHg53aimdw7ggfpp1BD956IwA1tePgF4GDYFpnw4ArRQfYsf1vRCw3r
	 VQn5qdQ9usvImLRJe/6Ax0JeqoaedpVNs182ZtvDf82p+CpHwqIGphfvj2w0CD2PC4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510495;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3hf3S1A3qDmQqaFX/lTsZ6jUIw0wrQp6Pd+baeXNi1w=;
	b=A6Ne5JhJpJa6DhfI1wBa1HeFVcyfEHjqacN2R1Md78fVluQSTnvjziVcpikUGMlBFJBF
	 N9CvD7OfZYbE6sN9DSb8i8LISFcHN4Tpa1tYHoPcNAXKKLFvGB1BE8JuGU0+7KHIftYpl
	 YAEewdr3ZNjtRcqf+iluPE9K0QF4Lo1FutXpkn1z/U9j+O/Ga5XUO+GDbhPp0C8rD1G/g
	 OmVCnl6tcujYKFJdo9pK1kix9ValFKwc1+/HMOLLHqohIeFaZo/uM4OsJk9QzT+EIbwyx
	 E5eROUHA/qfO/RhJFYLlyyAsNpdXDE5qW6BMVk8DVmmrE3k3eK3khVcvNXxvK38HNaQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510495;
	bh=3hf3S1A3qDmQqaFX/lTsZ6jUIw0wrQp6Pd+baeXNi1w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=xnWrtilWVR4veZSIvwqfune6dnJBRHGWu2+nMZGBF5dssweJ3y/73zcBeCoHPzPRK
	 H2w/dUSNh6w8sD/dAXHYQ/CIx0cPNTYYVHWoa4zt1PMkQaO9EFvYoPa7yzBYjwXorw
	 wjuUAE4kh6DKVGZ6062CiQ151jfxrwcSZqAsA68D5tmEPoVtCmlpVHw92R/fCejvP2
	 87FadXB/w58fuApHQUDY01nGevSiH1csRSd+RqLwUG2PF3qBkS0jgEHIevX74MhZRm
	 N8N9MDbcVSZMZS6KfGcyngAo0qHVfYoKC4ig4MC84x1drnXE3rYB9cFS9AU0nXo8Jj
	 qXTKxF7Alk12Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDD8460F07;
	Thu, 17 Dec 2026 12:28:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A538DE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 975A140C66
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hC_DMg05tBDc for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7D7E24070D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::430"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::430; helo=mail-wr1-x430.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=NGHPunYt
Received: from mail-wr1-x430.google.com (mail-wr1-x430.google.com
 [IPv6:2a00:1450:4864:20::430])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7D7E24070D
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:10 +0000 (UTC)
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4ebe34a780dso412903f8f.0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510489; x=1798115289;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3hf3S1A3qDmQqaFX/lTsZ6jUIw0wrQp6Pd+baeXNi1w=;
 b=NGHPunYttndXGXWojMAOgv6JyLlPQsDDEUoz+gUpz9JA1yxSeVc3yWFEIOWzYkljmT
 vu5rskXXGqIeTr57qojVNN7+rMwwIasjWb8Va6WJExKYMOLA3rUmfA+H9JsQ/2gRdomN
 NN/OSMII0DC1U/ZHa7Nkfa3dtalG47229Dch8QCTJ2azUOYJ+oGF+yGQcnMAw9JwCAKI
 Mkmzzo1j0FLUndLSXNZ0GaTXB6gHvPzTtIf9LMM2nLvYjr2B61n9W8RTZGW7FAZ9VEyc
 w3cHjXoXZ6GHpr6bbQqt9NDKiEAleBUMejDTPeZldMFwFbhpWb5t7O3NQ3TvtmrufZIc
 753w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510489; x=1798115289;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3hf3S1A3qDmQqaFX/lTsZ6jUIw0wrQp6Pd+baeXNi1w=;
 b=u/sK5sGXI8vAd9rr1axOqRLs3sTXMzOxgb/Ksu+3W41Hrf7qHMmFvBgLOCtqIHv45z
 MZH5HjIaRrv6DlEgKjH/FDPMfGOXZJaIIjAe4GqBrFf9KteBAvmu/l9+8oO5WOfg9KK4
 9zcSXZmkA85gaU53J8YrpwvtlmTcweM4tbi8QNVFlStECbInh0TOqwj/fKqC/VnE4f0L
 zjAFXUjgQ+2gnZ5tgTb5A5LFLxdOCqGt9vkYl2gBYpG3XzW26Ux+SRQA7K0q+bBxnxMr
 TZTEbgppOMo5szz//zhAOq5beKac1+BIYdEhJYe6kkekGQd7vqSk3oIA1yxEv+cN212S
 v4rw==
X-Forwarded-Encrypted: i=1;
 AL+hErHkV2OUFmBnTEyy/UvK/Qv0M/zy56vSKnNMdg9FN60hGKXAGODBwScE+K0U1sEjt9ByiPMDCeQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHl8UQgeAl3CRDSfhw5xQrjQ/nJTNH2SCvehwz9Da2GG8Yfkq/N
 IemwP3JAwRX1sGC97d3H18iFOyCJ/amknSS2xJ62tEv5Jb5sGn5agUeMs62DGlSIF34=
X-Gm-Gg: AZFdTZfo+7OZKg4UND64U5Kl54tok6CmJ2axa2nowR/vCTu/aW2rdAqB8Grer7b8NtU
 fOsowVWKEB/akx67a4ek3wSwGH61KgdBxp3+mJT6L8UmymAxwUUqGifGp05ECSpwoBWLDMxNYE1
 bxmzTRzWwX+soWXj5bxY8Mog/NSr4b9esDFeE5YcXfV4ByV3NnREivJX4jYUeOCpWOvqgS5g8Uq
 RqX+cxp4lsjYYvcp5Cxx6dTUVnRDX8wpHX9hAM5VsNRzyMRYBWZKpu6skhOP8fIpX664XwkjfKs
 M6g+e87ri2nYTClg0XBQX6CcGxMJEKLAXsKLuWv9R92MSg4DVfyTo+WMHf06HjoHd1DQsjZtlK+
 ljEs1IAc7MJJyvzRFOZ2q6EiZajubNs6yh+JNWiMXj0YVPaJN7jX+EFzlYThqmuzpOku13gkXyl
 9A1cg0LO1LmTXuhB5ILKPZlAsRYksL4Whxfz9C0CfrBOHerA9gWkdUtJyzprPic1RPL9RwJQLJl
 Po3qjHyfDWnTwGh0/+HyfIReS3jhiE1FVXdMFlXd+QLiMEc4Ff1kq8mLDFI2i4IoUCv0oEcmGBP
 pm0iHIM0ZCarKStQPVmj700JTaSW9RZvri19lJavqxaQME/6NniGHSU6BvKCOu12FpoMesJIav4
 HBZLGTNQADoHJIgwzjrjKc/joq4QxgtpSuFvAzWf96LdTzWv3j/d/HKFjGj1Qp3K9wKzPWLVoFQ
 hLerINaoO0O/vhsw1TKilevU26bfvh7Ur0wdVBOePJAc2ctfr1WZ9Q7KnvgJ2OfRSa5gzvfNwSS
 PzJEcgppYi+dAHTlqGLy3y5VTKNlO9oQX/4Sk+zmismEYpiSF+TqGieESLmEp3mIaTQMGTHn44N
 ol0jUh/kLiwHvdRbZpMUxY27bxrQSvfk9v+cUaMd1CNKsAlNc3FB0+Ww4FhXnXEbk+rl9lxET0s
 gJ63PRnJQI1Q/4EfRatbcZn9MmOG5zq00vPpeytEBQSbvIo9Doy2w8/w0Meg0o6ieWLCtYBkQP+
 M1xCdKFf2b/w==
X-Received: by 2002:a05:6000:2882:b0:4eb:1759:1cd4 with SMTP id
 ffacd0b85a97d-4ec1de58203mr3371220f8f.23.1797510489137; 
 Thu, 17 Dec 2026 04:28:09 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:08 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ana Bobillo <anabobillo3@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v4 02/15] efi_loader: do not start an image that cannot be
 measured
Date: Thu, 17 Dec 2026 14:26:57 +0200
Message-ID: <20261217122750.2860410-3-ilias.apalodimas@linaro.org>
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

With TCG2 measured boot, efi_load_pe() measures each image into PCR 4 or
2. When the measurement finds no TPM, the image is refused. Any other
error is ignored, so an image whose hash cannot be computed, because
efi_image_parse() rejects it, or whose PCR could not be extended is
loaded and can be started without being measured. The range checks about
to be added to efi_image_parse() make more malformed images take this
path. Such an image runs with boot services and can start the expected
boot loader itself, which is measured as usual, so the PCRs end up as
for a good boot.

Mark an image whose measurement failed as not authenticated, as
efi_load_pe() does for an image that fails Secure Boot authentication,
so that LoadImage() returns EFI_SECURITY_VIOLATION and StartImage()
refuses to start it. A full event log is no error, as in EDK2's
DxeTpm2MeasureBootLib: the PCR has been extended all the same. A missing
TPM is now handled by the same check instead of a separate one.

Fixes: 163a0d7e2cbd ("efi_loader: add PE/COFF image measurement")
Reviewed-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
---
 lib/efi_loader/efi_image_loader.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index b7fb1d383787..a32259fca9f6 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -999,12 +999,14 @@ efi_status_t efi_load_pe(struct efi_loaded_image_obj *handle,
 #if IS_ENABLED(CONFIG_EFI_TCG2_PROTOCOL)
 	/* Measure an PE/COFF image */
 	ret = tcg2_measure_pe_image(efi, efi_size, handle, loaded_image_info);
-	if (ret == EFI_SECURITY_VIOLATION) {
+	if (ret != EFI_SUCCESS && ret != EFI_VOLUME_FULL) {
 		/*
-		 * TCG2 Protocol is installed but no TPM device found,
-		 * this is not expected.
+		 * The TCG2 protocol is installed but no TPM device is found,
+		 * the image cannot be hashed or the PCR cannot be extended.
+		 * Do not start an image that has not been measured. A full
+		 * event log is no error: the PCR has been extended all the same.
 		 */
-		EFI_PRINT("PE image measurement failed, no tpm device found\n");
+		EFI_PRINT("PE image measurement failed\n");
 		handle->auth_status = EFI_IMAGE_AUTH_FAILED;
 	}
 #endif
-- 
2.53.0

