Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90266606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 00:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rqoQDH4b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G+N91ifs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5BBE580D8C;
	Sun, 27 Dec 2026 00:18:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RMmjfOXiYHr1; Sun, 27 Dec 2026 00:18:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8E06E80D9C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798330693;
	b=iz7U4NXQjDix0vLGo4IbN3Dt+DHlJWUUseSVrxLF/l/bnwoEjUEpLVBWS/Tgj1y/7Xbc
	 BQyhWRqlpw4iKTQhJaXdAAo10GQ28kP0aTxxmF9hY0kGbwTHAMPQDo9k7VGEUnB1b3Ski
	 qItJY7oHGiFhup3hRthQn6fCCxet38DsZuRy+c/aKUjI9KBFW9lS8rXoQNXgLeYppwRYP
	 YSAh6NjFHTPRB1CPFrUkgmb2fgk36smdedTy+SlI3JjeSxG3nHpMoHqwcJMf/Ybp7RpGQ
	 ML2sVNOmOUns0a+FdC3fScwVf0PCxiD9Zn3csi3V0x9ixw2o20zTMOpMI9pINa0IRMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798330693;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Pf4ZInOtS1o8NcudLr9sdoyxZno4DR00GL8ZpSHTn0E=;
	b=C28pX8PA8PckHz9kWDmljNH9RL2J3jwC9xZWd4Ad+DLHPKYN1NbO2MzlTkVFwO8bTEyM
	 KaIrfkHmI1JNSlGCLU1un/9piRJxV42PnBcojV4JXS5kDyQLPx+xuNuUrPpjDbAzA1FO3
	 8pTIgvSg3njqE+or1FVYnQdjEF6bpjXG7Ro5R0zubeoIje+ugnklC+YgGmXNHxwr4GA18
	 tJA+IkInmi7Qx/DWQpj1wnL2GxkY4W5l/+QbHkodSL9B7UI3+WJS2+sryV6NOCLUmQXNu
	 RjlpclRKmiL4zWLufxkmgQ0HtWE7kkroidEgtx9E8qDfEuzzFKLMvGibqLj56siMN/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798330693;
	bh=Pf4ZInOtS1o8NcudLr9sdoyxZno4DR00GL8ZpSHTn0E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rqoQDH4b3uRXYG21w4lUzTuosz6DkSVjwZbF2dLwEifCieNMPwpxk6Udt9oc0h1oS
	 f18hc0mh5E0o8RjVoHT71kGXGp8Me9paP0HN5Noh/YnINq7WbreC14AONKlZywVJYi
	 mG800BoIWGwjpgjiJY4AzCrp3gOVFgbWTOUjAscmDaVKmFJJLzzx4JUN/F5JIyWb63
	 b8lVUPzspw2Rai89acmMHzUkG/mUWg5fYFNTaHGpkB6gr4LeETnaHeA6SbRWi7Et+t
	 3NmNIPGvoQIHzMMHThGRHFR9XAphl6drKBif9kJAkCJbn7EFdwfFS2iZ1ICCm6y36e
	 1k8DcT4M6Z0Vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8E06E80D9C;
	Sun, 27 Dec 2026 00:18:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A98E2A8
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8C1F340087
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 67EqtOc3UG-e for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 00:18:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1516A40055
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=G+N91ifs
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com
 [IPv6:2607:f8b0:4864:20::331])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1516A40055
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 00:18:02 +0000 (UTC)
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-866709790c8so2333337a34.0
 for <u-boot@lists.u-boot-project.org>; Sat, 26 Dec 2026 16:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798330682; x=1798935482;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Pf4ZInOtS1o8NcudLr9sdoyxZno4DR00GL8ZpSHTn0E=;
 b=G+N91ifs2hN4ka+AQvNpAXbvBY1B/qsukSkTfu2B3qefUS6Jnp3LYbCF4zAHf8Wmkq
 UjHIecPV+zBD7WKC8/z52KFaGFr2ZLaBUcwuysk122GiCQ6boRxWXDW4MIzQaMyIH2PW
 MYQeCShfFP1aonaOftEiSfNWubgxan41oiqXrvffGiyp1IQ1dlhgnswkqo4xjxKVuoII
 UU1nXUgyBWea/imhgRy+VEKt71VldKvaKAxTtfcaLkuwZwfl4kiuj1r9oDDlP19U4BlH
 rm4IVJKA7OhQc/km5jbYxB1D4814imRa7MUB0pXMwVlBbX2MmynBRdl98fp15TJU/GHz
 5uWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798330682; x=1798935482;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Pf4ZInOtS1o8NcudLr9sdoyxZno4DR00GL8ZpSHTn0E=;
 b=ct4PI1ImueW8ldw1iyB1UiYM38zDoZGyiXQ72qISi6espiilElrRqQ3/0OGrYUGom2
 7b1NnqBPu0D2SvU3Ngj38nwDUhmFxlakNktvXB2ZqkTiDhNF6+LHfKfmNIZY/oXTxdi+
 5zgi3hRpPviwvisLLVw8cljwGJBhChM1zjfYeyZJiogSDEeSIEGZlVoGjZrb/swuprb9
 Cwek1muVr4WI3UV6w8/g6eizYcJqPzFbb8++yhA5KVh9b6iWw9KjfS0vL+Cs6QC4MjqD
 e7XX3ARYHY4/fbrYqvf7gHvjA0+ZzDEaZzTk0WA7lxfy9b1/Q/69dLss8SzVEeJGwtaY
 jJ4w==
X-Forwarded-Encrypted: i=1;
 AL+hErGc4PrGV3oVB1QXStuQLKKatcSU1EIOuGlCOaoJ7c0XBwLBTjnl1cVpCaQ01D5cV/XZ7df0Wqg=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEvys/ZrkN5SkE2BiPtZs3wC1e9Sb4h149ZHWPL9f55um3GXQcz
 9uQh501KB5GR6A2HTfzxQecMFmh/wuOamNmgVm9WgZMNIoCOslGajQwR
X-Gm-Gg: AZFdTZdJDbP009JbuMH3RZDmmlRW3vV5Dpl5YCmOyYe1GTzMFomXmixFW1CPSPMqjvu
 JI0igicVYNR+FYDVzYABkYUlwcL3ufyb9vUPM7cATzlxIKIGY7jlMnzd2ewGV6kp7+C7W64wOXw
 7MrqYGtXZik+1SProxGp1NeiFtOAQop8MsvKmCwBrW1xzNZMAKmtg5zMRAHfRrN/NOqdLijI2bO
 vjd1gF2Rk8VmZcU0Vib53slIj3qbSQSIQgSLvS5EP1nSNtWNHi9gk55SKqn07XsXBSebtLkH2eH
 Zyfo04Dja0NQuFO1tF47dxO9VuBjmfNn75p+e+TfekVXlunVhQufs3L4sJajUZ1BVXgA1MdoQZj
 2VxREgnxdDfDYD6oUJNEpTMM1J5F8/7QLlp+JrJ33rJ56R1I8gm9MzHwD04qqNCWVLKqKoI1i79
 KV0JGr+LK9D8I2OOWF+jaYqy3pmTfMFSn/1J/OWUUcC/o1uG6dBuguNL3dgXyblxXz9hanvgF8k
 PygUMI9tBIrfDDTXBDT6pHzE/0IaH1EYkI1LkUWxrfozLINxoSnGxNgX3XKxLMCOkqqIYSknfz9
 ZeLkIu1RL3NLfP+w42zyGpSHD5h4UULPDy8Xfzx52pMVmWTnxvtgbXF5HiDWyEDbjhrC7305DJt
 6SqNJ8K66a3kSfNUWClEkBDIU7iBGH+FNg08O8Z2Ll8vN0Bj8fcOu20fXOuQV7ZGw+g1WdH/ol9
 HwDCYB/AIWiRlDhEs0ISayWtmMGLoQw2JQRLK1d91JbGOA2IAOSNf+DEW48AfiTwsnS1GHnp6Ky
 cw=
X-Received: by 2002:a05:6830:44a5:b0:866:61fa:ec14 with SMTP id
 46e09a7af769-86684038c69mr14107318a34.19.1798330681241; 
 Sat, 26 Dec 2026 16:18:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8664d1ab624sm23389338a34.4.2026.12.26.16.17.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 16:18:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 26 Dec 2026 17:17:30 -0700
Subject: [PATCH v10 11/17] boot: image: add FIT decrypt-to-buffer helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261226-submit-ce-series-v2-v10-11-923fb363742a@gmail.com>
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

FIT cipher support currently allocates the output buffer inside the AES
helper. SPL often needs to decrypt directly into a caller-selected
buffer, for example a load buffer or a scratch buffer used before
decompression.

Add a decrypt_to callback to the FIT cipher algorithm and wire it up for
AES. The existing allocating decrypt path becomes a wrapper around the
new helper.

Validate the FIT cipher key length, IV length and unciphered-size
property while preparing decryption, and build lib/aes/ by phase when
FIT_CIPHER is enabled so the target-side decrypt helper is available to
SPL builds. Use the DM AES provider helper when enabled, retaining the
software implementation only when no provider supports the operation.

For U-Boot proper, use decrypt_to for in-place decryption when the FIT
payload is already in writable RAM and has a non-ignored payload hash.
The encrypted data is no longer needed after hash verification, and this
avoids a full-size allocation for encrypted payloads loaded into DRAM.

When normal image verification is disabled, verify the payload hash
before overwriting the ciphertext. A repeated load then fails the hash
check before AES sees the plaintext. Keep using the allocating path for
payloads with absent or entirely ignored hashes so their ciphertext
remains reusable, and leave signed FIT metadata unchanged.

On host builds, make both decrypt helpers return -ENOSYS instead of
reporting success without producing output.

Add sandbox coverage for out-of-place and in-place AES-256 decrypt and
malformed key, IV and size inputs. Exercise repeated FIT loads with
absent, ignored, enabled and mixed payload hashes.

Reviewed-by: Simon Glass <sjg@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 boot/image-cipher.c              |  47 +++++++++++++---
 boot/image-fit.c                 |  65 +++++++++++++++++++--
 include/image.h                  |  38 +++++++++++++
 include/u-boot/aes.h             |  10 ++++
 lib/Makefile                     |   2 +-
 lib/aes/aes-decrypt.c            | 110 ++++++++++++++++++++++++++----------
 test/lib/Makefile                |   3 +
 test/lib/test_aes_decrypt.c      |  89 +++++++++++++++++++++++++++++
 test/py/tests/test_fit_cipher.py | 118 +++++++++++++++++++++++++++++++++++++++
 9 files changed, 438 insertions(+), 44 deletions(-)

diff --git a/boot/image-cipher.c b/boot/image-cipher.c
index 535c671317d..c044cf94a14 100644
--- a/boot/image-cipher.c
+++ b/boot/image-cipher.c
@@ -25,6 +25,7 @@ struct cipher_algo cipher_algos[] = {
 #endif
 		.encrypt = image_aes_encrypt,
 		.decrypt = image_aes_decrypt,
+		.decrypt_to = image_aes_decrypt_to,
 		.add_cipher_data = image_aes_add_cipher_data
 	},
 	{
@@ -36,6 +37,7 @@ struct cipher_algo cipher_algos[] = {
 #endif
 		.encrypt = image_aes_encrypt,
 		.decrypt = image_aes_decrypt,
+		.decrypt_to = image_aes_decrypt_to,
 		.add_cipher_data = image_aes_add_cipher_data
 	},
 	{
@@ -47,6 +49,7 @@ struct cipher_algo cipher_algos[] = {
 #endif
 		.encrypt = image_aes_encrypt,
 		.decrypt = image_aes_decrypt,
+		.decrypt_to = image_aes_decrypt_to,
 		.add_cipher_data = image_aes_add_cipher_data
 	}
 };
@@ -70,6 +73,7 @@ static int fit_image_setup_decrypt(struct image_cipher_info *info,
 				   int cipher_noffset)
 {
 	const void *fdt = gd_fdt_blob();
+	int key_len, iv_len;
 	const char *node_name;
 	char node_path[128];
 	int noffset;
@@ -94,7 +98,7 @@ static int fit_image_setup_decrypt(struct image_cipher_info *info,
 		return -1;
 	}
 
-	info->iv = fdt_getprop(fit, cipher_noffset, FIT_IV_PROP, NULL);
+	info->iv = fdt_getprop(fit, cipher_noffset, FIT_IV_PROP, &iv_len);
 	info->ivname = fdt_getprop(fit, cipher_noffset, FIT_IV_HINT, NULL);
 
 	if (!info->iv && !info->ivname) {
@@ -115,7 +119,7 @@ static int fit_image_setup_decrypt(struct image_cipher_info *info,
 						 &info->size_unciphered);
 	if (ret) {
 		printf("Can't get size of unciphered data\n");
-		return -1;
+		return ret;
 	}
 
 	/*
@@ -136,20 +140,28 @@ static int fit_image_setup_decrypt(struct image_cipher_info *info,
 	}
 
 	/* read key */
-	info->key = fdt_getprop(fdt, noffset, "key", NULL);
+	info->key = fdt_getprop(fdt, noffset, "key", &key_len);
 	if (!info->key) {
 		printf("Can't get key in cipher node '%s'\n", node_path);
 		return -1;
 	}
+	if (key_len != info->cipher->key_len) {
+		printf("Bad key length in cipher node '%s'\n", node_path);
+		return -1;
+	}
 
 	/* read iv */
 	if (!info->iv) {
-		info->iv = fdt_getprop(fdt, noffset, FIT_IV_PROP, NULL);
+		info->iv = fdt_getprop(fdt, noffset, FIT_IV_PROP, &iv_len);
 		if (!info->iv) {
 			printf("Can't get IV in cipher node '%s'\n", node_path);
 			return -1;
 		}
 	}
+	if (iv_len != info->cipher->iv_len) {
+		printf("Bad IV length for cipher in image '%s'\n", node_name);
+		return -1;
+	}
 
 	return 0;
 }
@@ -165,11 +177,28 @@ int fit_image_decrypt_data(const void *fit,
 	ret = fit_image_setup_decrypt(&info, fit, image_noffset,
 				      cipher_noffset);
 	if (ret < 0)
-		goto out;
+		return ret;
+
+	return info.cipher->decrypt(&info, data_ciphered, size_ciphered,
+				    data_unciphered, size_unciphered);
+}
+
+int fit_image_decrypt_data_to(const void *fit,
+			      int image_noffset, int cipher_noffset,
+			      const void *data_ciphered, size_t size_ciphered,
+			      void *data_unciphered, size_t *size_unciphered)
+{
+	struct image_cipher_info info;
+	int ret;
+
+	ret = fit_image_setup_decrypt(&info, fit, image_noffset,
+				      cipher_noffset);
+	if (ret < 0)
+		return ret;
 
-	ret = info.cipher->decrypt(&info, data_ciphered, size_ciphered,
-				   data_unciphered, size_unciphered);
+	if (!info.cipher->decrypt_to)
+		return -ENOSYS;
 
- out:
-	return ret;
+	return info.cipher->decrypt_to(&info, data_ciphered, size_ciphered,
+				       data_unciphered, size_unciphered);
 }
diff --git a/boot/image-fit.c b/boot/image-fit.c
index 51844500f34..43ec9301d7b 100644
--- a/boot/image-fit.c
+++ b/boot/image-fit.c
@@ -1044,7 +1044,7 @@ int fit_image_get_data_size(const void *fit, int noffset, u32 *data_size)
  *
  * @fit: pointer to the FIT image header
  * @noffset: component image node offset
- * @data_size: holds the data-size property
+ * @data_size: holds the data-size-unciphered property
  *
  * returns:
  *     0, on success
@@ -1647,8 +1647,37 @@ int fit_all_configurations_verify(const void *fit)
 }
 #endif
 
+#ifndef USE_HOSTCC
+static bool fit_image_has_enabled_hash(const void *fit, int image_noffset)
+{
+	int noffset;
+
+	fdt_for_each_subnode(noffset, fit, image_noffset) {
+		const char *name = fit_get_name(fit, noffset, NULL);
+		int ignore;
+
+		if (strncmp(name, FIT_HASH_NODENAME, strlen(FIT_HASH_NODENAME)))
+			continue;
+
+		fit_image_hash_get_ignore(fit, noffset, &ignore);
+		if (!ignore)
+			return true;
+	}
+
+	return false;
+}
+
+static bool fit_range_in_writable_ram(const void *data, size_t size)
+{
+	ulong start = map_to_sysmem(data);
+
+	return start >= gd->ram_base && start <= gd->ram_top &&
+	       size <= gd->ram_top - start;
+}
+#endif
+
 static int fit_image_uncipher(const void *fit, int image_noffset,
-			      void **data, size_t *size)
+			      bool verified, void **data, size_t *size)
 {
 	int cipher_noffset, ret;
 	void *dst;
@@ -1659,15 +1688,40 @@ static int fit_image_uncipher(const void *fit, int image_noffset,
 	if (cipher_noffset < 0)
 		return 0;
 
+#ifndef USE_HOSTCC
+	if (!tools_build()) {
+		/*
+		 * Avoid a full-size allocation when the FIT payload is already
+		 * in writable DRAM. Require a non-ignored payload hash so a
+		 * repeated attempt detects the consumed ciphertext before
+		 * decrypting it again, even when verification is disabled.
+		 */
+		if (fit_range_in_writable_ram(*data, *size) &&
+		    fit_image_has_enabled_hash(fit, image_noffset)) {
+			if (!verified && !fit_image_verify(fit, image_noffset)) {
+				ret = -EACCES;
+				goto out;
+			}
+			ret = fit_image_decrypt_data_to(fit, image_noffset,
+							cipher_noffset,
+							*data, *size, *data,
+							&size_dst);
+			if (ret != -ENOSYS)
+				goto out;
+		}
+	}
+#endif
+
 	ret = fit_image_decrypt_data(fit, image_noffset, cipher_noffset,
 				     *data, *size, &dst, &size_dst);
 	if (ret)
 		goto out;
 
 	*data = dst;
-	*size = size_dst;
+out:
+	if (!ret)
+		*size = size_dst;
 
- out:
 	return ret;
 }
 
@@ -2528,7 +2582,8 @@ static int fit_image_load_alloc(struct bootm_headers *images, ulong addr,
 	/* Decrypt data before uncompress/move */
 	if (IS_ENABLED(CONFIG_FIT_CIPHER) && IMAGE_ENABLE_DECRYPT) {
 		puts("   Decrypting Data ... ");
-		if (fit_image_uncipher(fit, noffset, &buf, &size)) {
+		if (fit_image_uncipher(fit, noffset, images->verify,
+				       &buf, &size)) {
 			puts("Error\n");
 			return -EACCES;
 		}
diff --git a/include/image.h b/include/image.h
index 405f67d7a7f..f57d6f8bab2 100644
--- a/include/image.h
+++ b/include/image.h
@@ -1938,11 +1938,45 @@ int fit_image_check_sig(const void *fit, int noffset, const void *data,
 			size_t size, const void *key_blob, int required_keynode,
 			char **err_msgp);
 
+/**
+ * fit_image_decrypt_data() - Decrypt a FIT image payload
+ *
+ * @fit:		FIT image
+ * @image_noffset:	Offset of the image node to decrypt
+ * @cipher_noffset:	Offset of the cipher node for the image
+ * @data:		Encrypted image payload
+ * @size:		Size of encrypted image payload
+ * @data_unciphered:	Returns allocated decrypted payload
+ * @size_unciphered:	Returns size of decrypted payload
+ * Return: 0 on success, <0 on error
+ */
 int fit_image_decrypt_data(const void *fit,
 			   int image_noffset, int cipher_noffset,
 			   const void *data, size_t size,
 			   void **data_unciphered, size_t *size_unciphered);
 
+/**
+ * fit_image_decrypt_data_to() - Decrypt a FIT image payload to a buffer
+ *
+ * @fit:		FIT image
+ * @image_noffset:	Offset of the image node to decrypt
+ * @cipher_noffset:	Offset of the cipher node for the image
+ * @data:		Encrypted image payload
+ * @size:		Size of encrypted image payload
+ * @data_unciphered:	Destination buffer for decrypted payload. The caller
+ *			must provide at least @size bytes.
+ * @size_unciphered:	Returns size of decrypted payload
+ *
+ * If @data and @data_unciphered are the same buffer, successful decryption
+ * overwrites the encrypted payload.
+ *
+ * Return: 0 on success, <0 on error
+ */
+int fit_image_decrypt_data_to(const void *fit,
+			      int image_noffset, int cipher_noffset,
+			      const void *data, size_t size,
+			      void *data_unciphered, size_t *size_unciphered);
+
 /**
  * fit_region_make_list() - Make a list of regions to hash
  *
@@ -2059,6 +2093,10 @@ struct cipher_algo {
 	int (*decrypt)(struct image_cipher_info *info,
 		       const void *cipher, size_t cipher_len,
 		       void **data, size_t *data_len);
+
+	int (*decrypt_to)(struct image_cipher_info *info,
+			  const void *cipher, size_t cipher_len,
+			  void *data, size_t *data_len);
 };
 
 int fit_image_cipher_get_algo(const void *fit, int noffset, char **algo);
diff --git a/include/u-boot/aes.h b/include/u-boot/aes.h
index d72322c1013..8fd43f02adc 100644
--- a/include/u-boot/aes.h
+++ b/include/u-boot/aes.h
@@ -35,6 +35,9 @@ static inline int image_aes_add_cipher_data(struct image_cipher_info *info,
 int image_aes_decrypt(struct image_cipher_info *info,
 		      const void *cipher, size_t cipher_len,
 		      void **data, size_t *size);
+int image_aes_decrypt_to(struct image_cipher_info *info,
+			 const void *cipher, size_t cipher_len,
+			 void *data, size_t *size);
 #else
 static inline int image_aes_decrypt(struct image_cipher_info *info,
 				    const void *cipher, size_t cipher_len,
@@ -42,6 +45,13 @@ static inline int image_aes_decrypt(struct image_cipher_info *info,
 {
 	return -ENXIO;
 }
+
+static inline int image_aes_decrypt_to(struct image_cipher_info *info,
+				       const void *cipher, size_t cipher_len,
+				       void *data, size_t *size)
+{
+	return -ENXIO;
+}
 #endif /* IMAGE_ENABLE_DECRYPT */
 
 #endif
diff --git a/lib/Makefile b/lib/Makefile
index f2b6a0ca8b7..d49b4c310b8 100644
--- a/lib/Makefile
+++ b/lib/Makefile
@@ -18,7 +18,6 @@ obj-$(CONFIG_ARCH_AT91) += at91/
 obj-$(CONFIG_OPTEE_LIB) += optee/
 
 obj-$(CONFIG_AES) += aes.o
-obj-$(CONFIG_AES) += aes/
 obj-$(CONFIG_$(PHASE_)BINMAN_FDT) += binman.o
 
 obj-$(CONFIG_FW_LOADER) += fw_loader.o
@@ -90,6 +89,7 @@ obj-$(CONFIG_$(PHASE_)ASN1_DECODER_LEGACY) += asn1_decoder.o
 
 obj-$(CONFIG_$(PHASE_)ZLIB) += zlib/
 obj-$(CONFIG_$(PHASE_)ZSTD) += zstd/
+obj-$(CONFIG_$(PHASE_)FIT_CIPHER) += aes/
 obj-$(CONFIG_$(PHASE_)GZIP) += gunzip.o
 obj-$(CONFIG_$(PHASE_)STREAM_SINK) += stream_sink.o
 obj-$(CONFIG_$(PHASE_)LZO) += lzo/
diff --git a/lib/aes/aes-decrypt.c b/lib/aes/aes-decrypt.c
index 5d616983082..3085e416955 100644
--- a/lib/aes/aes-decrypt.c
+++ b/lib/aes/aes-decrypt.c
@@ -4,56 +4,108 @@
  */
 
 #ifndef USE_HOSTCC
+#include <dm.h>
 #include <malloc.h>
 #endif
 #include <image.h>
 #include <uboot_aes.h>
 
-int image_aes_decrypt(struct image_cipher_info *info,
-		      const void *cipher, size_t cipher_len,
-		      void **data, size_t *size)
-{
 #ifndef USE_HOSTCC
-	unsigned char key_exp[AES256_EXPAND_KEY_LENGTH];
-	unsigned int aes_blocks, key_len = info->cipher->key_len;
-
-	/*
-	 * The ciphertext is a whole number of AES blocks by construction, and
-	 * the decryption below writes one full block at a time, so anything
-	 * else would overflow the output buffer.
-	 */
+static int image_aes_validate(struct image_cipher_info *info,
+			      const void *cipher, size_t cipher_len,
+			      void *data, size_t *size)
+{
+	if (!info || !info->cipher || !info->key || !info->iv || !cipher ||
+	    !data || !size)
+		return -EINVAL;
+	if (info->cipher->iv_len != AES_BLOCK_LENGTH ||
+	    (info->cipher->key_len != AES128_KEY_LENGTH &&
+	     info->cipher->key_len != AES192_KEY_LENGTH &&
+	     info->cipher->key_len != AES256_KEY_LENGTH))
+		return -EINVAL;
+	/* Decryption writes complete blocks, never beyond the ciphertext size. */
 	if (!cipher_len || cipher_len % AES_BLOCK_LENGTH) {
 		printf("Invalid ciphertext length\n");
 		return -EINVAL;
 	}
-
-	/*
-	 * Decryption produces exactly cipher_len bytes, so the unciphered
-	 * size the image claims cannot be larger than that.
-	 */
 	if (info->size_unciphered > cipher_len) {
 		printf("Invalid unciphered size\n");
 		return -EINVAL;
 	}
 
+	return 0;
+}
+#endif
+
+int image_aes_decrypt_to(struct image_cipher_info *info,
+			 const void *cipher, size_t cipher_len,
+			 void *data, size_t *size)
+{
+#ifdef USE_HOSTCC
+	return -ENOSYS;
+#else
+	unsigned int aes_blocks, key_len;
+	int ret;
+
+	ret = image_aes_validate(info, cipher, cipher_len, data, size);
+	if (ret)
+		return ret;
+	key_len = info->cipher->key_len;
+	aes_blocks = cipher_len / AES_BLOCK_LENGTH;
+
+	if (CONFIG_IS_ENABLED(DM_AES)) {
+		ret = dm_aes_cbc_decrypt_with_key(key_len * 8, (u8 *)info->key,
+						  (u8 *)info->iv, (u8 *)cipher,
+						  data, aes_blocks);
+		if (!ret) {
+			*size = info->size_unciphered;
+			return 0;
+		}
+		if (ret != -ENODEV && ret != -EOPNOTSUPP)
+			return ret;
+	}
+
+	if (!IS_ENABLED(CONFIG_XPL_BUILD)) {
+		unsigned char key_exp[AES256_EXPAND_KEY_LENGTH];
+
+		/* First we expand the key. */
+		aes_expand_key((u8 *)info->key, key_len, key_exp);
+
+		aes_cbc_decrypt_blocks(key_len, key_exp, (u8 *)info->iv,
+				       (u8 *)cipher, data, aes_blocks);
+		*size = info->size_unciphered;
+		return 0;
+	}
+
+	return -ENOSYS;
+#endif
+}
+
+int image_aes_decrypt(struct image_cipher_info *info,
+		      const void *cipher, size_t cipher_len,
+		      void **data, size_t *size)
+{
+#ifdef USE_HOSTCC
+	return -ENOSYS;
+#else
+	int ret;
+
+	ret = image_aes_validate(info, cipher, cipher_len, data, size);
+	if (ret)
+		return ret;
+
 	*data = malloc(cipher_len);
 	if (!*data) {
 		printf("Can't allocate memory to decrypt\n");
 		return -ENOMEM;
 	}
-	*size = info->size_unciphered;
-
-	memcpy(&key_exp[0], info->key, key_len);
-
-	/* First we expand the key. */
-	aes_expand_key((u8 *)info->key, key_len, key_exp);
 
-	/* Calculate the number of AES blocks to encrypt. */
-	aes_blocks = cipher_len / AES_BLOCK_LENGTH;
+	ret = image_aes_decrypt_to(info, cipher, cipher_len, *data, size);
+	if (ret) {
+		free(*data);
+		*data = NULL;
+	}
 
-	aes_cbc_decrypt_blocks(key_len, key_exp, (u8 *)info->iv,
-			       (u8 *)cipher, *data, aes_blocks);
+	return ret;
 #endif
-
-	return 0;
 }
diff --git a/test/lib/Makefile b/test/lib/Makefile
index 726961e4025..9db652709ba 100644
--- a/test/lib/Makefile
+++ b/test/lib/Makefile
@@ -34,6 +34,9 @@ obj-$(CONFIG_ERRNO_STR) += test_errno_str.o
 obj-$(CONFIG_UT_LIB_ASN1) += asn1.o
 obj-$(CONFIG_UT_LIB_RSA) += rsa.o
 obj-$(CONFIG_AES) += test_aes.o
+ifeq ($(CONFIG_FIT_CIPHER)$(CONFIG_DM_AES),yy)
+obj-y += test_aes_decrypt.o
+endif
 obj-$(CONFIG_SHA256) += test_sha256_hmac.o
 obj-$(CONFIG_HKDF_MBEDTLS) += test_sha256_hkdf.o
 obj-$(CONFIG_GETOPT) += getopt.o
diff --git a/test/lib/test_aes_decrypt.c b/test/lib/test_aes_decrypt.c
new file mode 100644
index 00000000000..3b498e23e4b
--- /dev/null
+++ b/test/lib/test_aes_decrypt.c
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Tests for target-side FIT AES decryption
+ *
+ * Copyright (C) 2026 James Hilliard
+ */
+
+#include <image.h>
+#include <u-boot/aes.h>
+#include <uboot_aes.h>
+#include <test/lib.h>
+#include <test/test.h>
+#include <test/ut.h>
+
+static int lib_test_image_aes_decrypt(struct unit_test_state *uts)
+{
+	u8 key[AES256_KEY_LENGTH] = { };
+	u8 key_exp[AES256_EXPAND_KEY_LENGTH];
+	u8 iv[AES_BLOCK_LENGTH] = { };
+	u8 plain[2 * AES_BLOCK_LENGTH];
+	u8 cipher[sizeof(plain)];
+	u8 output[sizeof(plain)];
+	struct cipher_algo algo = {
+		.name = "aes256",
+		.key_len = sizeof(key),
+		.iv_len = sizeof(iv),
+	};
+	struct image_cipher_info info = {
+		.cipher = &algo,
+		.key = key,
+		.iv = iv,
+		.size_unciphered = sizeof(plain),
+	};
+	size_t size;
+	int i, ret;
+
+	for (i = 0; i < sizeof(key); i++)
+		key[i] = i;
+	for (i = 0; i < sizeof(iv); i++)
+		iv[i] = 0x80 + i;
+	for (i = 0; i < sizeof(plain); i++)
+		plain[i] = 0x40 + i;
+
+	aes_expand_key(key, sizeof(key), key_exp);
+	aes_cbc_encrypt_blocks(sizeof(key), key_exp, iv, plain, cipher,
+			       ARRAY_SIZE(cipher) / AES_BLOCK_LENGTH);
+
+	size = 0;
+	ut_assertok(image_aes_decrypt_to(&info, cipher, sizeof(cipher), output,
+					 &size));
+	ut_asserteq(sizeof(plain), size);
+	ut_asserteq_mem(plain, output, sizeof(plain));
+
+	memcpy(output, cipher, sizeof(cipher));
+	size = 0;
+	ut_assertok(image_aes_decrypt_to(&info, output, sizeof(output), output,
+					 &size));
+	ut_asserteq(sizeof(plain), size);
+	ut_asserteq_mem(plain, output, sizeof(plain));
+
+	size = 0x55;
+	ret = image_aes_decrypt_to(&info, cipher, sizeof(cipher) - 1, output,
+				   &size);
+	ut_asserteq(-EINVAL, ret);
+	ut_asserteq(0x55, size);
+
+	info.size_unciphered = sizeof(cipher) + 1;
+	ret = image_aes_decrypt_to(&info, cipher, sizeof(cipher), output, &size);
+	ut_asserteq(-EINVAL, ret);
+	info.size_unciphered = sizeof(plain);
+
+	info.key = NULL;
+	ret = image_aes_decrypt_to(&info, cipher, sizeof(cipher), output, &size);
+	ut_asserteq(-EINVAL, ret);
+	info.key = key;
+	info.iv = NULL;
+	ret = image_aes_decrypt_to(&info, cipher, sizeof(cipher), output, &size);
+	ut_asserteq(-EINVAL, ret);
+	info.iv = iv;
+	info.cipher = NULL;
+	ret = image_aes_decrypt_to(&info, cipher, sizeof(cipher), output, &size);
+	ut_asserteq(-EINVAL, ret);
+	ret = image_aes_decrypt_to(NULL, cipher, sizeof(cipher), output, &size);
+	ut_asserteq(-EINVAL, ret);
+
+	return 0;
+}
+
+LIB_TEST(lib_test_image_aes_decrypt, 0);
diff --git a/test/py/tests/test_fit_cipher.py b/test/py/tests/test_fit_cipher.py
new file mode 100644
index 00000000000..4adb18988d8
--- /dev/null
+++ b/test/py/tests/test_fit_cipher.py
@@ -0,0 +1,118 @@
+# SPDX-License-Identifier: GPL-2.0+
+# Copyright 2026 James Hilliard
+
+"""Check encrypted FIT loading and retries with enabled or ignored hashes."""
+
+import hashlib
+from pathlib import Path
+import shutil
+
+import pytest
+
+import fit_util
+import utils
+
+
+# First two blocks of the public AES-256-CBC vector in NIST SP 800-38A.
+KEY = bytes.fromhex('603deb1015ca71be2b73aef0857d7781'
+                    '1f352c073b6108d72d9810a30914dff4')
+IV = bytes(range(16))
+PLAIN = bytes.fromhex('6bc1bee22e409f96e93d7e117393172a'
+                      'ae2d8a571e03ac9c9eb76fac45af8e51')
+CIPHER = bytes.fromhex('f58c4c04d6e5f1ba779eabfb5f7bfbd6'
+                       '9cfc4e967edb808d679f777bc6702c7d')
+
+FIT = '''/dts-v1/;
+/ {
+    description = "Encrypted FIT retry test";
+    #address-cells = <1>;
+    timestamp = <1>;
+    images {
+        kernel {
+            description = "AES-256-CBC test vector";
+            data = [%(cipher)s];
+            data-size-unciphered = <32>;
+            type = "kernel";
+            arch = "sandbox";
+            os = "linux";
+            compression = "none";
+            load = <0x4000000>;
+            entry = <0x4000000>;
+            cipher {
+                algo = "aes256";
+                key-name-hint = "retry";
+                iv = [%(iv)s];
+            };
+            %(hashes)s
+        };
+    };
+    configurations {
+        default = "conf";
+        conf {
+            kernel = "kernel";
+        };
+    };
+};
+'''
+
+
+@pytest.mark.boardspec('sandbox')
+@pytest.mark.buildconfigspec('fit_cipher')
+@pytest.mark.buildconfigspec('cmd_bootm')
+@pytest.mark.buildconfigspec('cmd_fdt')
+@pytest.mark.requiredtool('dtc')
+@pytest.mark.requiredtool('fdtput')
+@pytest.mark.parametrize('hash_mode', ('absent', 'ignored', 'enabled', 'mixed'))
+@pytest.mark.parametrize('verify', ('yes', 'no'))
+def test_fit_cipher_retry(ubman, hash_mode, verify):
+    """Only a checked payload hash can guard destructive in-place decryption."""
+    checked = hash_mode in ('enabled', 'mixed')
+    hashes = ''
+    if hash_mode in ('ignored', 'mixed'):
+        hashes += 'hash-ignored { algo = "sha256"; uboot-ignore = <1>; };'
+    if checked:
+        digest = hashlib.sha256(CIPHER).digest().hex(' ')
+        hashes += f'hash-checked {{ algo = "sha256"; value = [{digest}]; }};'
+
+    name = f'fit-cipher-{hash_mode}-{verify}'
+    fit = fit_util.make_dtb(ubman, FIT % {
+        'cipher': CIPHER.hex(' '), 'iv': IV.hex(' '), 'hashes': hashes,
+    }, name)
+    dtb = fit_util.make_fname(ubman, f'{name}-control.dtb')
+    payload = fit_util.make_fname(ubman, f'{name}-payload.bin')
+    loaded = fit_util.make_fname(ubman, f'{name}-loaded.bin')
+    old_dtb = ubman.config.dtb
+    shutil.copyfile(old_dtb, dtb)
+    utils.run_and_log(ubman, ['fdtput', '-p', '-t', 'bx', dtb,
+                            '/cipher/key-aes256-retry', 'key',
+                            *KEY.hex(' ').split()])
+
+    try:
+        ubman.config.dtb = dtb
+        ubman.restart_uboot()
+        ubman.run_command(f'setenv verify {verify}')
+        ubman.run_command(f'host load hostfs - 1000000 {fit}')
+
+        for attempt in range(2):
+            output = ubman.run_command('bootm start 1000000')
+            if attempt and checked:
+                # A retry must reject the already consumed ciphertext.
+                assert 'Bad hash value' in output
+                assert 'Decrypting Data ... OK' not in output
+            else:
+                result = output.split('Decrypting Data ... ', 1)[1]
+                assert result.splitlines()[0].endswith('OK')
+                ubman.run_command('bootm loados')
+                ubman.run_command(f'host save hostfs - 4000000 {loaded} 20')
+                assert Path(loaded).read_bytes() == PLAIN
+
+            ubman.run_command_list([
+                'fdt addr 1000000',
+                'fdt get addr fit_cipher_data /images/kernel data',
+                f'host save hostfs - $fit_cipher_data {payload} 20',
+            ])
+            # Ignored/absent hashes must retain the allocating fallback.
+            assert Path(payload).read_bytes() == (PLAIN if checked else CIPHER)
+    finally:
+        ubman.config.dtb = old_dtb
+        ubman.restart_uboot()

-- 
2.53.0

