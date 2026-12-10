Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C11606A325
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 15:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EGTxv3LM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0UcFQym
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 793EB40B48;
	Thu, 10 Dec 2026 15:20:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HFIW3WnunRt1; Thu, 10 Dec 2026 15:20:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 96D7740B8F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796916010;
	b=hcrcfqFQv90CiCqFg9XwnVtZ/TRGS7ipsdp8dNhqZrVPUozkQhPca4dX7ClzlDKQZ/97
	 iIfBfEhCGLvLP3AatxoXIbSndzEzo2xh7//oMX/iA3z/nppZ56+7Mnc6W2xrCCgByu6kv
	 aSj1EWQt9dmv3WFemBr6KOqHUUpV+Gq4NwNugwnFLELbmcreHygIgkqPzhbic89I/YShx
	 cCnR0v+vBarLIinLpKrk6hjUbej+vlKGoJ5sYo+PrVHSWjVrpeUtOJsKE2cecmf0GFE3G
	 hNYeBxnmBs84xQhuMfgXkCHHuuO7GSMxWlSNDH77I5zviOLdw6b+znBljAc+xGyWtdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796916010;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned:X-Virus-Status:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=mzlhU2VfB6DILNyWE4sVCkhiTmEQLbM6ubA9JRIO2vg=;
	b=H8BowVkDa2ZRdaXJgN7UHhm7jqLbyWoaO9kJBknb23DQLo0z4D/xD0TpALLqZCnYL3RW
	 SpEDQ1nekEovnch79aoLIoPHWqSyYgTVn1QoZt5kGDOoSkEcwfLgFOu/xgpLsQVwBoIHc
	 cRlVwS5Ae8uwGAsw7NuDA8MArtRAzxZJ2pW3dLq30vm8hUrbQJqir5hjNRI/ls2ct1mk8
	 sz5DzavCnpSlIyO6pvX0msQPy0zP9VkYpmvDYWQhDCwtPwByaIu8nlyhR/p8RCPBrwcsW
	 Y+fde/ayGzMn6/EDpJqQ2yn79qjy32oq6syKGpYOx5lHbq5yAVe51vR3Y+c4vcDrAyQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796916010;
	bh=mzlhU2VfB6DILNyWE4sVCkhiTmEQLbM6ubA9JRIO2vg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=EGTxv3LMz/+Cj3k2XgJ5pYuWnWaqmkBlDbRLwFcFmc5YxCb+2xylzW7tkrjK3zDqX
	 jP2a+AZtR8isJSTL8gE6iCosIpojH4LwL8ikloJZiiuL4CsyS2VE5gUuf0ygTC1BXD
	 Wladv3yKP9LyobPhAM3lau1JVxKmYXf0otB9AMNrbOrj3f31L0bM4ckBWbUHTnh7v3
	 OlD0BZIxpgkkJ0v0eZxrCHg8//s6oDQ1wN6gg3BY8YhCIjTRfpmcxhNIMONGYaGjyH
	 4p1+FlcVr7BnurBrufPmq4KbV0k/mJnY3ymULX5hcewYUp95mBxmKb3+7MzRAKtFXp
	 O3CQFLr5lCM9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 96D7740B8F;
	Thu, 10 Dec 2026 15:20:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EAFF3372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:20:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4EF3C60A9C
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:20:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DUc9RkphCP63 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 15:20:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 083CA60A4D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.214.62.61
X-Comment: SPF check N/A for local connections - client-ip=85.214.62.61;
 helo=phobos.denx.de; envelope-from=clamor95@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; spf=fail smtp.mailfrom=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=C0UcFQym
Received: from phobos.denx.de (phobos.denx.de [85.214.62.61])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 083CA60A4D
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 15:20:02 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 872D2847DF; Thu, 10 Dec 2026 16:20:00 +0100 (CET)
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id 7D4B183108
 for <u-boot@lists.denx.de>; Thu, 10 Dec 2026 16:19:53 +0100 (CET)
Authentication-Results: phobos.denx.de;
 dmarc=fail (p=none dis=none) header.from=gmail.com
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=clamor95@gmail.com
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c55ca0025c1so64258966b.0
 for <u-boot@lists.denx.de>; Thu, 10 Dec 2026 07:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796915993; x=1797520793; darn=lists.denx.de;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mzlhU2VfB6DILNyWE4sVCkhiTmEQLbM6ubA9JRIO2vg=;
 b=C0UcFQym3DOGMEdRH4OI0wkbewdXtvI6KsT/yjkh9lm/CL2gFy9gqmmAJ1WvTQUImd
 VcuUrQTbGURD/pfoUTv8g2lN22zvrrjSLe5gV2AsJn030cBojN+vjafLw9OY/XHU4eYw
 Y74+fMmifNdo8FDYiNPJwrILqIMVvNHHLODO3EjD0pGQJSDCL9Nz46JxkRXinio/FAXX
 6kqdT7sv8WWJj/E+dn63Y5Rra2s8adCbiWsY/cElTdvJUGuZWuZaLMkrZTuhnbw6SDHw
 xUZxnAyDTvNIeLWjrUmCHB0zOuohrcPxPhlYwXt8ha9F7/vqtAlE2uGLNgoBtkOjq6js
 jL0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915993; x=1797520793;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mzlhU2VfB6DILNyWE4sVCkhiTmEQLbM6ubA9JRIO2vg=;
 b=hDSXAnwV6CTssQFvGcW4UTlVSkEgM0mDrme3kPFTFdssHoyM4outf3Aru5O6L95RPF
 X/2UYalzcZnNJS0lxjbtHKiHHZRRLHroUse47eWR3hlNiwVD+UG0qRQIFDqrpNdVMnFj
 OSuyR0lM9lbiVW4NgJVJXirPM8CS1grr4zzeuQ27HpuK5WdVmxcsiJ00vtnAtKiBz27L
 ELY4KKkuEGbyHzvY2gKykcz0LmY+PS8Ax2PSq1UqGH+/a+TimNIYZF9u/L76CSXbZjk2
 k9wW/b3u6kephc3niXuWZ+fg31fZFMhdCvKaMt+HJF9aORvdcqG7JGI9OQZ9vFQ5VNao
 cHJA==
X-Gm-Message-State: AB4q+uGi3ZJwO3P+aHnYm11/v7rkjQZ9/22Bsiu7il4MYG3HYC/RZ4nW
 Hi8kFVNWpfhgsK8UD9fXmtLLDpfMNaLsabbRD0uDEgCPDzBkhoRkCyNa
X-Gm-Gg: AZFdTZcO+vtu1/52YPsqXiN0SxUM1kLWRNxhvKeSoQPvDiIueQaAJ6zTM4cAMsQNQq4
 tA1eBnde8M1YXxKrFwf9njlaDOzHfvhiYWrQbJNWzREsRy8H+1oH051MlecjExeoMiyQanKlaqd
 JnbB9lZ78tecCCXHgMdsvcIPg+y2sxA/+EJ3qEOkOBOhophqf4Q9ydSIp4hHiEp4XU4uGiG4ffC
 vkhT9loC047har2s/9UZXoEM60HURzF17+2STgtQWJI/4yUbAo33SxYL+bNCf6vkrw8F58i/Te+
 6LWn3KpftlYZy/sWEKrypL6h4zR+5pfhoOhS92M8dLq4i3K1+opvlW6msIZctJ546+zJhSZk+wA
 z7zZCL6DhggZ16+XxZs5201RsHTV42zTll7DwJs32uO4YUlp8v//fSs8YKEygy0unOV+Aq4RBio
 +7JuFOEdBKUiuRhMGzrlHiCJHNTJglZEfDLP9TkEiwJ1bNiP+Ywa+Cq+U50amdFwFiKmb0F3x2R
 FvRLy1BH3X2jERWtIXxYL6xonqe9XlrpZY9iiPVBwbYUqH04JO6xveQnkE2U7NjNyBiHKKe1LiW
 AR5zIMGr+xG8W3LRdl4OaSVmN639iKO4/CjUh5T5P6wB5AyELXa/AwSBPr28S/CLgFW6otVWLjl
 46aWQyjUgkw==
X-Received: by 2002:a17:906:c155:b0:c42:2d07:4c38 with SMTP id
 a640c23a62f3a-c55961c5f41mr531352466b.26.1796915992513; 
 Thu, 10 Dec 2026 07:19:52 -0800 (PST)
Received: from xeon ([188.163.112.48]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597d79774sm201086566b.31.2026.12.10.07.19.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:19:51 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Svyatoslav Ryhel <clamor95@gmail.com>, Thierry Reding <treding@nvidia.com>,
 Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 =?UTF-8?q?Jonas=20Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>,
 Ion Agorria <ion@agorria.com>, Peter Geis <pgwipeout@gmail.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Guillaume La Roque <glaroque@baylibre.com>
Cc: u-boot@lists.denx.de
Subject: [PATCH v3] fastboot: Add board_fastboot_flash/erase/get_part_info
 hooks
Date: Thu, 10 Dec 2026 17:19:25 +0200
Message-ID: <20261210151926.134574-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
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

From: Ion Agorria <ion@agorria.com>

This allows boards to intercept fastboot flash/erase and modify/change
behavior according to board specifics like AES encryption or RSA signing.
Add board_fastboot_get_part_info to provide info as fastboot tool queries
during flash/erase.

Signed-off-by: Ion Agorria <ion@agorria.com>
Reviewed-by: Mattijs Korpershoek <mkorpershoek@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
Changes in v2:
- rebased on uboot/next
- switched returns to -ENOTSUPP (asked by Mattijs Korpershoek)
- added more documentation and function descriptions

Changes in v3:
- removed FASTBOOT_FLASH config checks
- added info about "userdata" and "metadata" skips
- added __maybe_unused attributes
- all tegra related patches dropped (picked via Tegra tree)
---
 doc/android/fastboot.rst      | 28 +++++++++++++
 drivers/fastboot/fb_command.c | 74 +++++++++++++++++++++++++++++++++++
 drivers/fastboot/fb_getvar.c  | 29 ++++++++++++++
 3 files changed, 131 insertions(+)

diff --git a/doc/android/fastboot.rst b/doc/android/fastboot.rst
index 8e15f287f9b..e97a20365a7 100644
--- a/doc/android/fastboot.rst
+++ b/doc/android/fastboot.rst
@@ -331,6 +331,34 @@ In this case, ``cmd_parameter`` argument of the function ``fastboot_oem_board()`
 will contain string "write_bootloader" and ``data`` argument is a pointer to
 fastboot input buffer, which contains the contents of bootloader.img file.
 
+Adding Custom Flashing/Erasing Hooks
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+
+U-Boot allows adding a custom hook that intercepts fastboot flash and erase
+commands for partitions requiring special handling. The hook requires
+FASTBOOT_FLASH to be enabled and is implemented via the ``board_fastboot_flash()``,
+``board_fastboot_erase()``, and ``board_fastboot_get_part_info()`` helpers.
+
+``board_fastboot_flash()`` and ``board_fastboot_erase()`` intercept flash and erase
+operations. The ``char *cmd_parameter`` argument contains the partition name and
+should be used to determine which partition to operate on, even if it is not a
+physical partition. For example, Tegra devices require the bootloader to be
+encrypted with the internal AES engine (for production devices pre-Tegra 4) and
+the BCT to be decrypted, updated, and re-encrypted. This hook lets you perform
+this operation seamlessly for the end user via just::
+
+    $ fastboot flash bootloader u-boot-dtb-tegra.bin
+
+``board_fastboot_get_part_info()`` reports the size of special partitions. For
+example, Tegra devices use boot0/boot1 to store the bootloader and BCT. This
+allows exposing the entire mmcblk0 to the user without risking the boot chain,
+while none of those special partitions can be exposed through standard means.
+This helper resolves that limitation.
+
+Helpers that handle the request must return 0, after which no further handlers
+for this parameter are called. Returning -ENOTSUPP continues normal execution,
+while returning a negative error code (-error) aborts.
+
 References
 ----------
 
diff --git a/drivers/fastboot/fb_command.c b/drivers/fastboot/fb_command.c
index 63b0f5705fe..677ccbac3c1 100644
--- a/drivers/fastboot/fb_command.c
+++ b/drivers/fastboot/fb_command.c
@@ -27,6 +27,57 @@
 
 #define FASTBOOT_DOT_LINE_WIDTH_DEFAULT	74
 
+/**
+ * board_fastboot_flash() - board-specific hook for flashing
+ *
+ * @cmd_parameter: Pointer to command parameter
+ * @download_buffer: Pointer to fastboot download parameter
+ * @download_bytes: Size of downloaded file in bytes
+ * @response: Pointer to fastboot response buffer
+ *
+ * Implement a board-specific hook for partitions that require specific
+ * treatment, such as encryption, dependency updates, etc.
+ *
+ * This call is triggered first, before any other fastboot flash helpers.
+ *
+ * Return: 0 on success, or a negative errno on failure, which will trigger an
+ * abort of any fastboot flash events. Returning -ENOTSUPP will not trigger a
+ * stop of fastboot flash events.
+ */
+__weak __maybe_unused int board_fastboot_flash(char *cmd_parameter,
+					       void *download_buffer,
+					       u32 download_bytes,
+					       char *response)
+{
+	return -ENOTSUPP;
+}
+
+/**
+ * board_fastboot_erase() - board-specific hook for erasing
+ *
+ * @cmd_parameter: Pointer to command parameter
+ * @response: Pointer to fastboot response buffer
+ *
+ * Implement a board-specific hook for partitions that require specific
+ * treatment, such as dependency updates, flags setting, etc.
+ *
+ * This call is triggered first, before any other fastboot erase helpers.
+ *
+ * board_fastboot_erase() will also be called via flashing_wipe_userdata().
+ * To make sure that userdata/metadata are erased if you need this in your
+ * flow, either by adding this to board hook or returning -ENOTSUPP on success
+ * in your board specific handler.
+ *
+ * Return: 0 on success, or a negative errno on failure, which will trigger an
+ * abort of any fastboot erase events. Returning -ENOTSUPP will not trigger a
+ * stop of fastboot erase events.
+ */
+__weak __maybe_unused int board_fastboot_erase(const char *cmd_parameter,
+					       char *response)
+{
+	return -ENOTSUPP;
+}
+
 /**
  * image_size - final fastboot image size
  */
@@ -458,9 +509,21 @@ void fastboot_data_complete(char *response)
  */
 static void __maybe_unused flash(char *cmd_parameter, char *response)
 {
+	int ret;
+
 	if (flashing_refuse_if_locked(response))
 		return;
 
+	ret = board_fastboot_flash(cmd_parameter, fastboot_buf_addr,
+				   image_size, response);
+	if (!ret)
+		return;
+
+	if (ret && ret != -ENOTSUPP) {
+		pr_debug("board_fastboot_flash failed with %d", ret);
+		return;
+	}
+
 	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
 		fastboot_block_flash_write(cmd_parameter, fastboot_buf_addr,
 					   image_size, response);
@@ -489,6 +552,17 @@ static void __maybe_unused flash(char *cmd_parameter, char *response)
  */
 static void __maybe_unused erase_partition(const char *name, char *response)
 {
+	int ret;
+
+	ret = board_fastboot_erase(name, response);
+	if (!ret)
+		return;
+
+	if (ret && ret != -ENOTSUPP) {
+		pr_debug("board_fastboot_erase failed with %d", ret);
+		return;
+	}
+
 	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
 		fastboot_block_erase(name, response);
 
diff --git a/drivers/fastboot/fb_getvar.c b/drivers/fastboot/fb_getvar.c
index a85e1b0915a..d4537c37f8a 100644
--- a/drivers/fastboot/fb_getvar.c
+++ b/drivers/fastboot/fb_getvar.c
@@ -32,6 +32,31 @@ static void getvar_is_userspace(char *var_parameter, char *response);
 static void getvar_unlocked(char *var_parameter, char *response);
 #endif
 
+/**
+ * board_fastboot_get_part_info() - board-specific hook to get partition size
+ *
+ * @part_name: Info for which partition name to look for
+ * @response: Pointer to fastboot response buffer
+ * @size: If not NULL, will contain partition size
+ *
+ * Implement a board-specific size check hook for partitions that require
+ * specific treatment, such as composed or hidden partitions etc.
+ *
+ * This call is triggered first, before any other fastboot get_part_info
+ * helpers.
+ *
+ * Return: the partition number on match (starting on 0), -1 on no match, or
+ * a negative errno on failure, which will trigger an abort of any fastboot
+ * get_part_info events. Returning -ENOTSUPP will not trigger a stop of
+ * fastboot get_part_info events.
+ */
+__weak __maybe_unused int board_fastboot_get_part_info(const char *part_name,
+						       char *response,
+						       size_t *size)
+{
+	return -ENOTSUPP;
+}
+
 static const struct {
 	const char *variable;
 	bool list;
@@ -125,6 +150,10 @@ static int getvar_get_part_info(const char *part_name, char *response,
 	struct disk_partition disk_part;
 	struct part_info *part_info;
 
+	r = board_fastboot_get_part_info(part_name, response, size);
+	if (r != -ENOTSUPP)
+		return r;
+
 	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK)) {
 		r = fastboot_block_get_part_info(part_name, &dev_desc, &disk_part,
 						 response);
-- 
2.53.0

