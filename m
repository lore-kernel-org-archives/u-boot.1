Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1350606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wEa4vBIX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDzuI541
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B215C80DC9;
	Sun, 27 Dec 2026 00:18:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id foCVm7c86xEk; Sun, 27 Dec 2026 00:18:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 05CA580DD1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330695;
	b=FC1IsMOsx7g5h6CZbcScjMMBDG2MebyEaa97UDasMKgGbWhKrNC5YBrO/DiW8/ORyoHx
	 iGDE5oKI7SlRnURvdINAWBCn4vTSbN0vxfgNj49ExB+9IunKUh2lZScv5odkvh3+GRs2D
	 GWsaKnl5s7mIZSYaE5v8llVlw0g0LfTnCsADKSe/8TP9HrKSglX04Cg0kBVe3OJ0OAWTk
	 Bt9AGwls3fz3UWMECjdqIiWtM9ZwwWJPSVN8eXu8dXk9DrB8xW6ZhvQN/j0OdcpAZwg+2
	 ul5zqGid0dMqgKBBLJvhaKHwhAXtuGQbz/LJqcrxnfEz6VBSbBqvUuuAEOZ7vtfFvUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330695;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lYsMfsasKHkdGJyjlJYfs5LMsRKt7265sSbOUJaUKY4=;
	b=afGaF/GM07wEgKn8DPXzlo4qBrtQaWjZvyXzp23OWmLexSbPsbOPzDmRSYIPweUNzgV7
	 QG1kbp4S8DgIgDnar46yGScwYXDhV5yA7qIOY6/DJKMdzZPU5844MdjSLnSjq051PYRM7
	 T0H3bWtTZCIgNnRPy4pX+lIvlaztYvuQMn63v3Zm6k8aRF1G6t5JPolhCQllQAoL3OZ+Q
	 ZwQrX5xItcqNCnLYu1yrjCCYpCTE52T7/VEgRtyPPuV/l9inWDGeWNrGUaJtcyOf+2/oY
	 QZLv2UdH4TuRGfvSwut+4nSBXpGYMqCmeKo5j6rkjYatL4p4JrTtpiJoqC8Xij9Ra3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330695;
	bh=lYsMfsasKHkdGJyjlJYfs5LMsRKt7265sSbOUJaUKY4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wEa4vBIXrNCI8hut6UhHCM/hAIP+w8fI5PzJfmbxWKC1Jh5cAeSCe4XSn74CLyCUp
	 cMuBmgJREucKiYMxfiWaXio+NYyBUgF1FcMu8rfaX2wnND95YLjJldu5VyIFq5VdTN
	 +dgFkeUGgkSpRtvD5hIEdx7BFBr7KQ+TxKb3eTxyiS8FITlmTSOept/R6+NrDU/CLr
	 FsfPDwSWd97pFzhahgk7oIc7SjO0oN1/Sa4RVZTuAOH4yBbqZGL9cQsx3meLcK3JPl
	 PI6dDtrSOBp5R7eMl7KZVs+FMZzvXqde8UQAokk0MGpl4XiTouYxvvm8HA567C+adr
	 R2WS9fwWWtoEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 05CA580DD1;
	Sun, 27 Dec 2026 00:18:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 19A362A8
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F3AE3406BE
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zQkoiAJE_t7H for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:18:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 04C7F405BA
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32f; helo=mail-ot1-x32f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GDzuI541
Received: from mail-ot1-x32f.google.com (mail-ot1-x32f.google.com
 [IPv6:2607:f8b0:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 04C7F405BA
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:03 +0000 (UTC)
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-86672d0af34so1983011a34.3
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:18:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330683; x=1798935483;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lYsMfsasKHkdGJyjlJYfs5LMsRKt7265sSbOUJaUKY4=;
 b=GDzuI541kRxzuCaORpjeyU8dQJc/4McERXfFndNSjy/zdGlrSy5yRtrtSiyvToq7c2
 M+EpsN9aK6FCS8SMqMSnTTJzC7FWsLTV56XEhptBj8MsrLzRTltoc/AQ8Tc7/JQKYpi/
 9bg0J5EzdHoL4AcsnVdcChOdxcAcv51qi9k6o8DMIgBKczr6xQ849ZmndIliTS1l0rMP
 bZ7FejwsL7B0KFcxz9bTacFUxfukbSXBxsfBcK70jSkyEv/wZvB/K0bY4P6DEWsFvXLR
 uku4drr1cvHVqbzB90JOZKbN4LFOkJDXGTsZlNBDwBcxa1WpX8nEbA4ZrC+6ULDwfzsp
 dWKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330683; x=1798935483;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lYsMfsasKHkdGJyjlJYfs5LMsRKt7265sSbOUJaUKY4=;
 b=cSZeG8VO2/d/EOmstpw7DGCvEojTd4PdAUArGAg3ccm7oRLvYEpZZuYHLoKIurGTym
 XsQk2FglF6b/qZk3IAHIMl8vbkOQIjQodRoZ7pE0OdX8hI/3Twrs3xLbnRTDddoPBC9L
 MvpenZr989tIu70CtRZr//HOU8x41BN6MEKW4DJDUtmBkms6QfQKd/NJSneJoQMNs3qB
 2tts0K2Mnr6cb9lu9Hah9btdva9gSnFv0jdbZW4s9paSfo//iAzu3M3pV/AKAAqnKNFd
 mtZQOMou+8SHlv/P+tgykNLeo618qIRMjY9SWLXjFTvg/rQRGpePtyUbyVc8FXBFtdS4
 99KA==
X-Forwarded-Encrypted: i=1;
 AL+hErGOZNR4f9viy20rYLwrfNB65VjLVgcbWueTgb/SlUzgk6f2YLZ+GENsgBBR8Sgfg4IA2cCWwaA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFrF6J0xjp+BX35olqXY1HonpGefzMLsJp21bx55nhzD5DW4FLM
 F8uUVkh94zgn3T4b6JE82Ox9yRs5hZZiQ7wGjJB4csTrKO3L4AZyFiaU
X-Gm-Gg: AZFdTZdwGiYwymwsjm3extinLVWFFzI0nlcab3J2rA6oeqVuBswS3WIDpCldb1lm2gI
 fVuHwytyZMk18sLb+mGbyTckRKpxuQd0OIHSDUfa+9gvOfetLROsOmSvEDJTe3eYmCWC+UsMEIR
 Di6l176LoF35hW8tSm53zLgFMObDuNboXLgiMeWmPLiKevMazRJlK9jrjo7hDsMi88PE4/3dCXj
 5pAs17lb3trqr5EFFSmNMZNaAQuF72ijrFEJkPbK6K7pvdi+mha1RUp7L9LlUdmk0cqIkCcGiiR
 TV6632ILsi028wjw2mqa5C0dc9jKOTLajWDuqhC1C4abMyzStcvmYR/F2ZRThrlxc7EkLRNPM0w
 iFfvj3YdCD3S6E5uuO71C8UQUrtGPeX7/lbU35GywaR3DKbMTLVIy6mn3TmXFF3sw4q68Kc4meL
 5fEWBQDxPgabveZNBgwOdSK+Y/iuACFe8g9PGoYY4YKbXMh0NtWK6hZTfgvKbPX3a1yfMaUVpl5
 WFzaODrPL3SF6wgrwHrLXObFsWWkfG5k6lNjJlfuMZo8UruDe8BXaDrOBMXa2k0DNjY6JAC5x7c
 J1trwDxB94BivDde+Q2YaBwE+Sukw1QZm89FrT7HNYpjAY+r7fJwt8iUgG/Fu3y+clF6CVirk02
 kle8grD4ns9L1paq/dVxiTbrBjpi0KUUdOjtaYKQD5SW9AzjkHZredyZieyguQPHngTcHYe5Vkv
 UtAQ2kRhXtkzSD271V3fbyB+VAAgr8epmrgrQ9BU0rz08SRn4V8eVECfFzRE96/XxGCg6e6qu2f
 5cJ
X-Received: by 2002:a05:6830:314a:b0:866:7863:cbb3 with SMTP id
 46e09a7af769-86684055eaemr11938718a34.15.1798330682703; 
 Sat, 26 Dec 2026 16:18:02 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.18.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:18:02 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 26 Dec 2026 17:17:31 -0700
Subject: [PATCH v10 12/17] spl: fit: support encrypted payloads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-submit-ce-series-v2-v10-12-923fb363742a@gmail.com>
References: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
In-Reply-To: <20261226-submit-ce-series-v2-v10-0-923fb363742a@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Ion Agorria <ion@agorria.com>, 
 Aspeed BMC SW team <BMC-SW@aspeedtech.com>, Joel Stanley <joel@jms.id.au>, 
 u-boot@lists.u-boot-project.org
Cc: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
 Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Thierry Reding <treding@nvidia.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, 
 Raymond Mao <raymondmaoca@gmail.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Philippe Reynes <philippe.reynes@softathome.com>, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add SPL_FIT_CIPHER and decrypt FIT image data before post-processing,
decompression or moving it to the final load address.

SPL cannot always allocate a new output buffer while loading FIT images,
so use the caller-provided decrypt-to-buffer helper. External encrypted
images are read into scratch memory first, then decrypted in place before
the existing copy or decompression path consumes them. Embedded encrypted
images decrypt into the final load buffer, or into scratch memory when
decompression is still required.

Defer mapping the final destination until the board post-processing hook
has finalized the source and length. The direct embedded-decrypt path maps
early because the hardware needs its destination, but tracks and extends
that mapping if post-processing grows the payload. Map decompression output
for CONFIG_SYS_BOOTM_LEN rather than the compressed input length.

Use IMAGE_ENABLE_DECRYPT in the common FIT image-load path so FIT cipher
support is selected by phase. Keep that path disabled for host tools,
since the target-side decrypt helper depends on the U-Boot control FDT
and runtime crypto providers.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 boot/Kconfig         |  9 ++++++
 boot/image-fit.c     |  2 +-
 common/spl/spl_fit.c | 87 +++++++++++++++++++++++++++++++++++++++++++++++-----
 3 files changed, 90 insertions(+), 8 deletions(-)

diff --git a/boot/Kconfig b/boot/Kconfig
index d188505ba02..9753be91790 100644
--- a/boot/Kconfig
+++ b/boot/Kconfig
@@ -172,6 +172,15 @@ config FIT_CIPHER
 	  Enable the feature of data ciphering/unciphering in the tool mkimage
 	  and in the u-boot support of the FIT image.
 
+config SPL_FIT_CIPHER
+	bool "Enable decrypting data in SPL FIT images"
+	depends on SPL_LOAD_FIT
+	depends on SPL_DM_AES
+	depends on SPL_OF_CONTROL
+	help
+	  Enable decrypting FIT image data in SPL. This allows SPL to
+	  decrypt an encrypted U-Boot proper FIT image through an AES driver.
+
 config FIT_VERITY
 	bool "dm-verity boot parameter generation from FIT metadata"
 	depends on FIT && OF_LIBFDT
diff --git a/boot/image-fit.c b/boot/image-fit.c
index 43ec9301d7b..8f0d9a376e0 100644
--- a/boot/image-fit.c
+++ b/boot/image-fit.c
@@ -2580,7 +2580,7 @@ static int fit_image_load_alloc(struct bootm_headers *images, ulong addr,
 	}
 
 	/* Decrypt data before uncompress/move */
-	if (IS_ENABLED(CONFIG_FIT_CIPHER) && IMAGE_ENABLE_DECRYPT) {
+	if (!tools_build() && IMAGE_ENABLE_DECRYPT) {
 		puts("   Decrypting Data ... ");
 		if (fit_image_uncipher(fit, noffset, images->verify,
 				       &buf, &size)) {
diff --git a/common/spl/spl_fit.c b/common/spl/spl_fit.c
index 0c4e7270f14..f03764cd156 100644
--- a/common/spl/spl_fit.c
+++ b/common/spl/spl_fit.c
@@ -231,6 +231,34 @@ static void fit_fill_image_info(const void *fit, int node,
 		image_info->entry_point = FDT_ERROR;
 }
 
+static int spl_fit_image_decrypt(const void *fit, int node, int cipher_node,
+				 void **data, size_t *size, void *dst)
+{
+	size_t dst_size;
+	int ret;
+
+	puts("   Decrypting Data ... ");
+	ret = fit_image_decrypt_data_to(fit, node, cipher_node, *data, *size,
+					dst, &dst_size);
+	if (ret) {
+		puts("Error\n");
+		return ret;
+	}
+
+	*data = dst;
+	*size = dst_size;
+
+	puts("OK\n");
+
+	return 0;
+}
+
+static bool spl_image_needs_decomp(uint8_t image_comp)
+{
+	return (IS_ENABLED(CONFIG_SPL_GZIP) && image_comp == IH_COMP_GZIP) ||
+	       (IS_ENABLED(CONFIG_SPL_LZMA) && image_comp == IH_COMP_LZMA);
+}
+
 /**
  * load_simple_fit(): load the image described in a certain FIT node
  * @info:	points to information about the device to load data from
@@ -259,12 +287,16 @@ static int load_simple_fit(struct spl_load_info *info, ulong fit_offset,
 	size_t length;
 	ulong size;
 	ulong load_addr;
-	void *load_ptr;
+	void *load_ptr = NULL;
+	size_t load_map_len = 0;
 	void *src;
 	uint8_t image_comp = -1, type = -1;
 	const void *data;
 	const void *fit = ctx->fit;
 	bool external_data = false;
+	bool encrypted;
+	bool needs_decomp = false;
+	int cipher_node = -ENOENT;
 	int ret;
 
 	log_debug("starting\n");
@@ -296,6 +328,7 @@ static int load_simple_fit(struct spl_load_info *info, ulong fit_offset,
 	if (spl_decompression_enabled()) {
 		fit_image_get_comp(fit, node, &image_comp);
 		debug("%s ", genimg_get_comp_name(image_comp));
+		needs_decomp = spl_image_needs_decomp(image_comp);
 	}
 
 	if (fit_image_get_load(fit, node, &load_addr)) {
@@ -307,6 +340,14 @@ static int load_simple_fit(struct spl_load_info *info, ulong fit_offset,
 		load_addr = image_info->load_addr;
 	}
 
+	cipher_node = fdt_subnode_offset(fit, node, FIT_CIPHER_NODENAME);
+	if (cipher_node >= 0 && !CONFIG_IS_ENABLED(FIT_CIPHER)) {
+		printf("Can't load %s: encrypted image without SPL_FIT_CIPHER\n",
+		       fit_get_name(fit, node, NULL));
+		return -ENOSYS;
+	}
+	encrypted = cipher_node >= 0;
+
 	if (!fit_image_get_data_position(fit, node, &offset)) {
 		external_data = true;
 	} else if (!fit_image_get_data_offset(fit, node, &offset)) {
@@ -365,11 +406,12 @@ static int load_simple_fit(struct spl_load_info *info, ulong fit_offset,
 		}
 		read_offset = fit_offset + aligned_offset;
 
-		if (spl_decompression_enabled() &&
-		    (image_comp == IH_COMP_GZIP || image_comp == IH_COMP_LZMA))
-			src_ptr = map_sysmem(ALIGN(CONFIG_SYS_LOAD_ADDR, ARCH_DMA_MINALIGN), len);
+		if (needs_decomp || encrypted)
+			src_ptr = map_sysmem(ALIGN(CONFIG_SYS_LOAD_ADDR,
+						   ARCH_DMA_MINALIGN), len);
 		else
-			src_ptr = map_sysmem(ALIGN(load_addr, ARCH_DMA_MINALIGN), len);
+			src_ptr = map_sysmem(ALIGN(load_addr, ARCH_DMA_MINALIGN),
+					     len);
 		length = len;
 
 		/*
@@ -427,10 +469,40 @@ static int load_simple_fit(struct spl_load_info *info, ulong fit_offset,
 		puts("OK\n");
 	}
 
+	if (encrypted) {
+		void *decrypt_ptr;
+
+		if (external_data) {
+			decrypt_ptr = src;
+		} else if (needs_decomp) {
+			decrypt_ptr = map_sysmem(ALIGN(CONFIG_SYS_LOAD_ADDR,
+						       ARCH_DMA_MINALIGN),
+						 length);
+		} else {
+			load_map_len = length;
+			load_ptr = map_sysmem(load_addr, load_map_len);
+			decrypt_ptr = load_ptr;
+		}
+
+		ret = spl_fit_image_decrypt(fit, node, cipher_node, &src, &length,
+					    decrypt_ptr);
+		if (ret)
+			return ret;
+	}
+
 	if (CONFIG_IS_ENABLED(FIT_IMAGE_POST_PROCESS))
 		board_fit_image_post_process(fit, node, &src, &length);
 
-	load_ptr = map_sysmem(load_addr, length);
+	size = needs_decomp ? CONFIG_SYS_BOOTM_LEN : length;
+	if (!load_ptr || size > load_map_len) {
+		void *old_load_ptr = load_ptr;
+
+		load_ptr = map_sysmem(load_addr, size);
+		load_map_len = size;
+		if (src == old_load_ptr)
+			src = load_ptr;
+	}
+
 	if (IS_ENABLED(CONFIG_SPL_GZIP) && image_comp == IH_COMP_GZIP) {
 		size = length;
 		if (gunzip(load_ptr, CONFIG_SYS_BOOTM_LEN, src, &size)) {
@@ -448,7 +520,8 @@ static int load_simple_fit(struct spl_load_info *info, ulong fit_offset,
 			return -EIO;
 		}
 		length = loadEnd - CONFIG_SYS_LOAD_ADDR;
-	} else {
+	} else if (src != load_ptr) {
+		/* Direct decrypt of an embedded image can already be in place. */
 		memmove(load_ptr, src, length);
 	}
 

-- 
2.53.0

