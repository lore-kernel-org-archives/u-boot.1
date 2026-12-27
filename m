Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD913606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=z+0txtBJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3eTVOcT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B985080CA3;
	Sun, 27 Dec 2026 00:18:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C82RE3Glp9m7; Sun, 27 Dec 2026 00:18:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3663D80C74
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330690;
	b=SXkI0ccaXIHXboeUbiOm+u0KSSJlWJ1/z6VgNydXxxa3IAWMUJ9niPBMkoA4GiUQL8/3
	 SXnrBGLFbWe9me86PETCniZKuK13fn+hP2mTQelRXKvAP2XcD4D/hz+Gmwx5OGwZDQcjC
	 ap/y1jj0JNRHS0M7La6tfnXk95ngvrCCsV0MnZGV3MM/ss+/fVsm2pCBaxCX3kidbtOqi
	 FWN/L78VScAfV1s18+Ba8WIMOytjT5WRgZJQ0wP5wSiZUIPK6AjGEtipFXzZlMN265x3B
	 ngevpo/GWCbaZ/KLn6oISToqSFrdYKrVddIXxD2jThQYmQwTTJBqemOBquy+R6yV1sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330690;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ZAu7WHmBPwrqUkzlY5HMDYVjYootzchjEKqYoV/JvFM=;
	b=LwPSmG3A65AnKti+DWUwlZ6PMI0p8DP4reTe/86w6ZPGfBS0++Y8XLLgqflqgz73tOSs
	 4O85DNcIpRNZLFRqhjcKdstwsBWxhwi8V0q4OUR4XLN0tke2p63id4QyIqYxoA+KdmTt9
	 oZlGdhEsT3THEudor0iquyHXtOAiiG2Gfn/mTV5AnhhDPDkXqEPSMEnQG24gzts7sj7A0
	 B2mVYuqcFEJOgqXJ/9Z/grCsAILxMSUVz/q12g+C9o1SRB/Nfv4a+bSGeywfBgpWUx8iy
	 zUmApNiZ2NtPkwcTxq2yhREFtD6+5278OvDMQPRCEvK6i3QAUbp0NdiS9bcksAlm3lw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3eTVOcT;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330690;
	bh=ZAu7WHmBPwrqUkzlY5HMDYVjYootzchjEKqYoV/JvFM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=z+0txtBJPB013moULQ6wnIJieUO8w4/98mfRBfv1o8hWLwR2+o5vokzhmTzDbH0js
	 pTKEFtpr8pD3l9Er6fMv4Sbv3F2dho0KkOQqqZq0EPBXj4Z13D2YcNVaJGxiC1iOr7
	 yv+Lo/Bex69peeZKVKKqV2KnGl8AtRXM5jocq6iGn93Y3+tHqBBHovs9C0GsimTdiz
	 DN1NfarOthOgpMS/SOtfUb2bNsh93ypv/nYHnkXuXDPPNlVOfGuu0CXErK3X8ysJfL
	 6C07P6DUnMqa1+KVwFKBvdIvPTRGtt+OZb+qj+Mo5x3LAOpOyyrW0oHxSR6lDXzrIL
	 6tiy+kgpOKkEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3663D80C74;
	Sun, 27 Dec 2026 00:18:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 88CAF49D
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7A29880D16
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xmrtR-gZXSMZ for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:18:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0775180CCC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32c; helo=mail-ot1-x32c.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Q3eTVOcT
Received: from mail-ot1-x32c.google.com (mail-ot1-x32c.google.com
 [IPv6:2607:f8b0:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0775180CCC
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:17:59 +0000 (UTC)
Received: by mail-ot1-x32c.google.com with SMTP id
 46e09a7af769-86672d0adb5so2824275a34.1
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330679; x=1798935479;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZAu7WHmBPwrqUkzlY5HMDYVjYootzchjEKqYoV/JvFM=;
 b=Q3eTVOcTW4yMcCGv7Gz47uDAzIRYRdRrtXuHn2+1gobwhFVy5CvetMvAYaZbsGIW3O
 fB9JzQQkZ0aNZkZPUbKuw2ESQTGcx/h/spu6kUqVZ/MAroojaqiHRKYN6JXd03Vq7XWM
 NT+MFS69wZfOHCITSd7prrRHtg0h6LiA1aadwE626Fj08GQvQDaMzD+GEO77o10kjv5d
 dhCRUN27pleHCqDaWS8Yrx4h0THHOA78j/149xSg5QkxltH85f9RAALJMsk3ydijZsmu
 4ELq8aKf8x0e4d5NVjRPabET1/PINUnSbsyNAdG9abBm+hO0/vhlwMKS7a7HNKDqd8PJ
 evOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330679; x=1798935479;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZAu7WHmBPwrqUkzlY5HMDYVjYootzchjEKqYoV/JvFM=;
 b=ha5hOTx3C0UCEnrZ8hF57VK3mr7QnpuiFb6rFPLUWPVeYJBaRX7pWLHGlAZBqdl2Gh
 f9WM53wsYf53AFyfkN6EdRRO/a9T/o05fjWCMEUIgU1nbnIKVsANuqgPg3Qv16BPrPPW
 yr4nxCH/H5XXK4dsaLTV/RhSgpx96Z2aKuWX/7xBWPPhVNMC1i7JLo0ac16KjCpDhiOk
 07B2M/tlrheO2pDmelfuJcFPBP4wAipt5xmReYUcXg5GaJVMSRRcQW7YUPrEy2qg0zkM
 +K3rhpvt1iOy82oanyiPArQfHfGM8h+cZbYsEjrxFzePdJqRnDPwroGROovhXqNQRqNk
 SbOA==
X-Forwarded-Encrypted: i=1;
 AL+hErEaCTdrGUEiZ7OMJBEXTAAjMGfENT3/bd2Opf6GglDINzPFGCco6wKkHdfXDLljcVIP76Bu4ms=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGzYCeUQ/OlluZgR0RL4JX3arPW6T2a9cqzomsyzf6UAUFMj4yv
 Lsl4Rve/7IcuPopjpg7FF8qES9jHbzKrsj8m/PoLNp+TIp9Nb/2wmszE
X-Gm-Gg: AZFdTZdCkcEw0DjAQB7qv7s+a6O5CYyGczA02XUX6SpwC5ASUdNHakWdnmNKZ5qvFhK
 53ZPcl1zKdYRG7oux8MSFMdnJvTNU1gLzJQ6I5nOO8he1b69jZ900xZCxZda8SBg3NGTinZHMP8
 rgn6RDy8XKimQXz6roswCGpi8F/bvZUsdJPeEApfpMJkxnPP9F8fULyIb1FDve7cM99hWFKWIOq
 42pozEOPNtxVc1iocAPkR9berFBNF9na5K5yUA8FcCCwYjh2hGC9acp3jZahOKAGO2yxeKnPGdF
 Q2nVew8rr7TLb3bw7RcfmGsY6LYCOOALXXQu+RlzhFd5Rhfy0Mj2fg0NMl7lH9rvsHYjnFai1/m
 LAEpC0fLvLW1oWytGSgNtjabMQihbN2GrWvbKtnmEYEGxgFQE4vJdENcIU6xCTrAu7L8/XqVMyP
 LLSWXHETSKqceSXlZZDcwHLk9VQ3EHJDshun/HBR9sSRi2LLvL85oq5lNtC5sMWYyyBF2AdKcKi
 oZPHXTQ70MAKw1+PXaHAQamedPeNLga4gSDfBTaOv7gxfzYErgcP+Rk9AtouZLrLX/AQwk99pJ5
 8wEPrEX+4oC2okJEnL8YoKgin9tfoEfT3/ny8/HCd73KZR83/eBcymw6KhljuV8KFGOiV+VzaGy
 x2NMK6jTojqXpf8CK6/tNYKeTZVy9QJroFnJ2l7yr78ui+I/m4ek8PWfC9A44mpgbrm0S05N8f8
 aKPhoLUYbPxzauPOZmBD2EodiYEDiEbtVR/VRDpWWUQ+QlkvPMSdQbb9ihfK/yZjCmRPcgUTEdO
 IE=
X-Received: by 2002:a05:6830:4c0d:b0:864:4bad:2e74 with SMTP id
 46e09a7af769-8668404ecd3mr13897582a34.15.1798330678708; 
 Sat, 26 Dec 2026 16:17:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.17.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:17:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 26 Dec 2026 17:17:28 -0700
Subject: [PATCH v10 09/17] crypto: tegra: preserve AES key sizes and engine
 failures
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-submit-ce-series-v2-v10-9-923fb363742a@gmail.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Tegra AES provider stores its selected key size in an eight-bit field,
although the interface and hardware register use a bit count. Selecting
AES-256 therefore programs a zero key length. Keep the full bit count and
initialize the default in the same units.

An idle-wait timeout currently logs an error but returns success unless a
hardware error bit is also set. Command submission ignores intermediate
wait failures, and the probe-time SBK test discards both selection and
engine errors. Callers can therefore continue programming the engine or
consume IRAM as a completed result after an unsuccessful operation.

Return -ETIMEDOUT for a busy engine and -EIO for hardware error status.
Preserve these failures through configuration, key loading and selection,
command submission and block processing. Stop before submitting another
command or copying an unfinished result. Wait for idle before writing the
SBK test input, and fail probe if that test cannot complete instead of
publishing an unusable provider.

Resource acquisition can also publish an unusable provider: a failed main
clock lookup returns the previous successful reset lookup's zero status.
VDE lookup failures are only logged, so hardware initialization can
dereference an error clock pointer or an uninitialized reset handle.
Return the actual lookup errors before initializing the engine. Select
the VDE dependency from the compatible: BSEV requires both VDE resources,
while BSEA has neither and must not try to acquire them.

Use an unsigned value for the counter-control mask so shifting it into the
upper register bits is defined.

Fixes: b01f0a7c1d9d ("crypto: tegra: Add Tegra AES engine driver")
Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/crypto/tegra/tegra_aes.c | 107 ++++++++++++++++++++++++++-------------
 1 file changed, 71 insertions(+), 36 deletions(-)

diff --git a/drivers/crypto/tegra/tegra_aes.c b/drivers/crypto/tegra/tegra_aes.c
index 55a4cec525b..716158510c6 100644
--- a/drivers/crypto/tegra/tegra_aes.c
+++ b/drivers/crypto/tegra/tegra_aes.c
@@ -64,7 +64,7 @@ static_assert(sizeof(void *) == sizeof(u32));
 #define TEGRA_AES_SECURE_KEY_INDEX_SHIFT	20
 #define TEGRA_AES_SECURE_KEY_INDEX_FIELD	(0x1f << TEGRA_AES_SECURE_KEY_INDEX_SHIFT)
 #define TEGRA_AES_SECURE_CTR_CNT_SHIFT		16
-#define TEGRA_AES_SECURE_CTR_CNT_FIELD		(0xffff << TEGRA_AES_SECURE_CTR_CNT_SHIFT)
+#define TEGRA_AES_SECURE_CTR_CNT_FIELD		(0xffffU << TEGRA_AES_SECURE_CTR_CNT_SHIFT)
 #define TEGRA_AES_BSE_MODE_FIELD		0x1f
 #define TEGRA_AES_BSE_LITTLE_ENDIAN_FIELD	BIT(10)
 #define TEGRA_AES_CMDQ_OPCODE_SHIFT		26
@@ -92,6 +92,8 @@ static_assert(sizeof(void *) == sizeof(u32));
 #define TEGRA_AES_MODE_UPDATE_IV		BIT(2)
 #define TEGRA_AES_MODE_HASH			BIT(3)
 
+#define TEGRA_AES_BSEV				BIT(0)
+
 struct tegra_aes_priv {
 	void *regs;
 	void *iram_addr;
@@ -102,7 +104,7 @@ struct tegra_aes_priv {
 	struct clk *clk;
 	struct clk *clk_parent;
 
-	u8 current_key_size;
+	u32 current_key_size;
 	bool sbk_available;
 };
 
@@ -137,13 +139,13 @@ static int tegra_aes_wait_for_idle_dma(struct tegra_aes_priv *priv, bool dma_wai
 	while (tegra_aes_is_busy(priv, dma_wait)) {
 		if (get_timer(start) > TEGRA_AES_BUSY_TIMEOUT_MS) {
 			log_err("%s: TIMEOUT!!!\n", __func__);
-			break;
+			return -ETIMEDOUT;
 		}
 		mdelay(5);
 	}
 
 	if (tegra_aes_check_error(priv))
-		return -1;
+		return -EIO;
 
 	return 0;
 }
@@ -156,9 +158,11 @@ static int tegra_aes_wait_for_idle(struct tegra_aes_priv *priv)
 static int tegra_aes_configure(struct tegra_aes_priv *priv)
 {
 	u32 value;
+	int ret;
 
-	if (tegra_aes_wait_for_idle(priv))
-		return -1;
+	ret = tegra_aes_wait_for_idle(priv);
+	if (ret)
+		return ret;
 
 	/* IRAM config */
 	writel(0, priv->regs + TEGRA_AES_IRAM_ACCESS_CFG);
@@ -191,8 +195,12 @@ static int tegra_aes_configure(struct tegra_aes_priv *priv)
 
 static int tegra_aes_select_key_slot(struct tegra_aes_priv *priv, u32 key_size, u8 slot)
 {
-	if (tegra_aes_wait_for_idle(priv))
-		return -1;
+	u32 value;
+	int ret;
+
+	ret = tegra_aes_wait_for_idle(priv);
+	if (ret)
+		return ret;
 
 	if (key_size < (AES128_KEY_LENGTH * 8) ||
 	    key_size > (TEGRA_AES_HW_MAX_KEY_LENGTH * 8))
@@ -201,7 +209,7 @@ static int tegra_aes_select_key_slot(struct tegra_aes_priv *priv, u32 key_size,
 	priv->current_key_size = key_size;
 
 	/* Select the key slot */
-	u32 value = readl(priv->regs + TEGRA_AES_SECURE_CONFIG);
+	value = readl(priv->regs + TEGRA_AES_SECURE_CONFIG);
 
 	value &= ~TEGRA_AES_SECURE_KEY_INDEX_FIELD;
 	value |= (slot << TEGRA_AES_SECURE_KEY_INDEX_SHIFT);
@@ -216,6 +224,7 @@ static int tegra_aes_call_engine(struct tegra_aes_priv *priv, u8 *src, u8 *dst,
 	u32 value;
 	const u32 ICMDQ_LENGTH = 4;
 	u32 cmdq[ICMDQ_LENGTH];
+	int ret;
 
 	log_debug("%s: 0x%p -> 0x%p blocks %d mode 0x%x\n", __func__,
 		  src, dst, nblocks, mode);
@@ -225,8 +234,9 @@ static int tegra_aes_call_engine(struct tegra_aes_priv *priv, u8 *src, u8 *dst,
 		return -1;
 	}
 
-	if (tegra_aes_configure(priv))
-		return -1;
+	ret = tegra_aes_configure(priv);
+	if (ret)
+		return ret;
 
 	/* Configure Secure Input */
 	value = 1 << TEGRA_AES_SECURE_INPUT_ALG_SEL_SHIFT |
@@ -265,12 +275,15 @@ static int tegra_aes_call_engine(struct tegra_aes_priv *priv, u8 *src, u8 *dst,
 	cmdq[3] = TEGRA_AES_CMD_DMACOMPLETE << TEGRA_AES_CMDQ_OPCODE_SHIFT;
 
 	for (int i = 0; i < ICMDQ_LENGTH; i++) {
-		tegra_aes_wait_for_idle_dma(priv, (ICMDQ_LENGTH - 1) == i);
+		ret = tegra_aes_wait_for_idle_dma(priv, (ICMDQ_LENGTH - 1) == i);
+		if (ret)
+			return ret;
 		writel(cmdq[i], priv->regs + TEGRA_AES_ICMDQUE_WR);
 	}
 
-	if (tegra_aes_wait_for_idle(priv))
-		return -1;
+	ret = tegra_aes_wait_for_idle(priv);
+	if (ret)
+		return ret;
 
 	/* Put the result from IRAM to destination if not hashing */
 	if (dst != priv->iram_addr && !(mode & TEGRA_AES_MODE_HASH))
@@ -283,6 +296,7 @@ static int tegra_aes_process_blocks(struct udevice *dev, u8 *iv, u8 *src,
 				    u8 *dst, u32 num_aes_blocks, u32 mode)
 {
 	struct tegra_aes_priv *priv = dev_get_priv(dev);
+	int ret;
 
 	log_debug("%s: 0x%p -> 0x%p blocks %d mode 0x%x\n",
 		  __func__, src, dst, num_aes_blocks, mode);
@@ -294,8 +308,10 @@ static int tegra_aes_process_blocks(struct udevice *dev, u8 *iv, u8 *src,
 
 	/* Load initial IV if CBC mode */
 	if (mode & TEGRA_AES_MODE_CBC) {
-		if (tegra_aes_call_engine(priv, iv, priv->iram_addr, 1, TEGRA_AES_MODE_CBC))
-			return -1;
+		ret = tegra_aes_call_engine(priv, iv, priv->iram_addr, 1,
+					    TEGRA_AES_MODE_CBC);
+		if (ret)
+			return ret;
 
 		/* Add update IV flag */
 		mode |= TEGRA_AES_MODE_UPDATE_IV;
@@ -305,8 +321,9 @@ static int tegra_aes_process_blocks(struct udevice *dev, u8 *iv, u8 *src,
 	while (num_aes_blocks > 0) {
 		u32 blocks = min(num_aes_blocks, (u32)TEGRA_AES_DMA_BUFFER_SIZE);
 
-		if (tegra_aes_call_engine(priv, src, dst, blocks, mode))
-			return -1;
+		ret = tegra_aes_call_engine(priv, src, dst, blocks, mode);
+		if (ret)
+			return ret;
 
 		num_aes_blocks -= blocks;
 		src += blocks * AES_BLOCK_LENGTH;
@@ -343,11 +360,13 @@ static int tegra_aes_ops_set_key_for_key_slot(struct udevice *dev, u32 key_size,
 	const u8 CMDQ_KEYTABLEID_SHIFT = 17;
 	const u8 CMDQ_TABLESEL_SHIFT = 24;
 	u32 value, addr;
+	int ret;
 
 	log_debug("%s: slot %d\n", __func__, slot);
 
-	if (tegra_aes_configure(priv))
-		return -1;
+	ret = tegra_aes_configure(priv);
+	if (ret)
+		return ret;
 
 	if (key_size < (AES128_KEY_LENGTH * 8) ||
 	    key_size > (TEGRA_AES_HW_MAX_KEY_LENGTH * 8))
@@ -400,7 +419,7 @@ static int tegra_aes_ops_aes_cbc_decrypt(struct udevice *dev, u8 *iv, u8 *src,
 					TEGRA_AES_MODE_CBC);
 }
 
-static void tegra_aes_test_loaded_sbk(struct udevice *dev)
+static int tegra_aes_test_loaded_sbk(struct udevice *dev)
 {
 	struct tegra_aes_priv *priv = dev_get_priv(dev);
 	enum fuse_operating_mode opmode = tegra_fuse_get_operation_mode();
@@ -408,15 +427,23 @@ static void tegra_aes_test_loaded_sbk(struct udevice *dev)
 		0x66, 0xe9, 0x4b, 0xd4, 0xef, 0x8a, 0x2c, 0x3b,
 		0x88, 0x4c, 0xfa, 0x59, 0xca, 0x34, 0x2b, 0x2e
 	};
+	int ret;
 
 	/* Encrypt a zero block, we use ECB so that we only care about SBK and not the IV */
+	ret = tegra_aes_select_key_slot(priv, 128, TEGRA_AES_SLOT_SBK);
+	if (ret)
+		return ret;
+
 	memset(priv->iram_addr, 0, AES_BLOCK_LENGTH);
-	tegra_aes_select_key_slot(priv, 128, TEGRA_AES_SLOT_SBK);
-	tegra_aes_call_engine(priv, priv->iram_addr, priv->iram_addr, 1, TEGRA_AES_MODE_ENCRYPT);
+	ret = tegra_aes_call_engine(priv, priv->iram_addr, priv->iram_addr, 1,
+				    TEGRA_AES_MODE_ENCRYPT);
+	if (ret)
+		return ret;
 
 	/* Evaluate the result of engine operation */
 	if (!memcmp(priv->iram_addr, AES_ZERO_BLOCK, AES_BLOCK_LENGTH)) {
 		log_err("%s: engine is not operational! (opmode 0x%x)\n", __func__, opmode);
+		return -EIO;
 	} else if (!memcmp(priv->iram_addr, ZERO_KEY_CIPHERTEXT, AES_BLOCK_LENGTH)) {
 		if (opmode == MODE_ODM_PRODUCTION_SECURE) {
 			log_warning("%s: SBK is zero or is cleared from engine! (opmode 0x%x)\n",
@@ -435,6 +462,8 @@ static void tegra_aes_test_loaded_sbk(struct udevice *dev)
 				    __func__, opmode);
 		}
 	}
+
+	return 0;
 }
 
 static int tegra_aes_hw_init(struct udevice *dev)
@@ -498,9 +527,7 @@ static int tegra_aes_hw_init(struct udevice *dev)
 
 	/* Check if SBK is loaded in SBK slot or was erased */
 	priv->sbk_available = false;
-	tegra_aes_test_loaded_sbk(dev);
-
-	return 0;
+	return tegra_aes_test_loaded_sbk(dev);
 }
 
 static int tegra_aes_probe(struct udevice *dev)
@@ -510,7 +537,7 @@ static int tegra_aes_probe(struct udevice *dev)
 	u32 value;
 	int ret;
 
-	priv->current_key_size = AES128_KEY_LENGTH;
+	priv->current_key_size = AES128_KEY_LENGTH * 8;
 
 	priv->regs = dev_read_addr_ptr(dev);
 	if (!priv->regs) {
@@ -547,18 +574,26 @@ static int tegra_aes_probe(struct udevice *dev)
 
 	priv->clk = devm_clk_get(dev, NULL);
 	if (IS_ERR(priv->clk)) {
+		ret = PTR_ERR(priv->clk);
 		log_err("%s: failed to get BSE clock: %d\n", __func__, ret);
 		return ret;
 	}
 
-	/* VDE clock and reset required by BSEV */
-	ret = reset_get_by_name(dev, "vde", &priv->reset_ctl_vde);
-	if (ret)
-		log_debug("%s: failed to get VDE reset: %d\n", __func__, ret);
+	/* Only BSEV requires the VDE clock and reset. */
+	if (dev_get_driver_data(dev) & TEGRA_AES_BSEV) {
+		ret = reset_get_by_name(dev, "vde", &priv->reset_ctl_vde);
+		if (ret) {
+			log_debug("%s: failed to get VDE reset: %d\n", __func__, ret);
+			return ret;
+		}
 
-	priv->clk_parent = devm_clk_get(dev, "vde");
-	if (IS_ERR(priv->clk_parent))
-		log_debug("%s: failed to get BSE clock: %d\n", __func__, ret);
+		priv->clk_parent = devm_clk_get(dev, "vde");
+		if (IS_ERR(priv->clk_parent)) {
+			ret = PTR_ERR(priv->clk_parent);
+			log_err("%s: failed to get VDE clock: %d\n", __func__, ret);
+			return ret;
+		}
+	}
 
 	return tegra_aes_hw_init(dev);
 }
@@ -575,9 +610,9 @@ static const struct aes_ops tegra_aes_ops = {
 
 static const struct udevice_id tegra_aes_ids[] = {
 	{ .compatible = "nvidia,tegra20-bsea" },
-	{ .compatible = "nvidia,tegra20-bsev" },
+	{ .compatible = "nvidia,tegra20-bsev", .data = TEGRA_AES_BSEV },
 	{ .compatible = "nvidia,tegra30-bsea" },
-	{ .compatible = "nvidia,tegra30-bsev" },
+	{ .compatible = "nvidia,tegra30-bsev", .data = TEGRA_AES_BSEV },
 	{ }
 };
 

-- 
2.53.0

