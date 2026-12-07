Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE7A606A31C
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 20:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zUBfF8sU;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NNYxoR2y
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 843EA605F1;
	Mon,  7 Dec 2026 20:00:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T0XnIIa9EAU5; Mon,  7 Dec 2026 20:00:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6290B60618
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796673614;
	b=eALoiSc8C3UcRlHAv26p7qO+7aoyalXw0Sg227BZbEgAwSfdBT5lGExPBVK5HyDuAaQV
	 qXTp+KbNBI1Ap1l6OUGlW/TcJyBNPlH03gtKCGpR8AlQhtVOpISqbYIXoo9AM/Ta4W+N3
	 2zi1QRN+FcEe6J9rX0nmeqM7jbmcY24Hf6eKhoflLa1twLh/nlOi/50cNvWiw0xLpG+sU
	 u0qb61W9vwRxD18gbLKjYa0jj8XAPdJaQ64eTdMN8qErAfIMb4do/Kspm9fXJbZxEO3CV
	 PkZqGlfOGB9YLLqUKuw2REGCfS2nvz4yZdFnKEuNoLS54CPmXnAbhuROAbFEBaKsC1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796673614;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Vdawi66C7VqwJL5jTrmSld+q6Dy5t7xo18VKG3qqBR0=;
	b=ZnRo9MnjMaa3mxgBX2aTnYfYtwkrGKB9WMobFntTYkPEsws+dXSgyzA1Lsc5Ta+nIRCD
	 x/gX5PBa0PxuyGZ4GTD88NPGiEh4UUvXRvd8qpy9sa2bLlKVYyw/1EY146MjioWbibma3
	 /gdKxmO13vXigtK7TN2MJF3yitqTe6Bv6YAt6a4rqxWDbroZj4voomMiMio3yWzNgkGWm
	 Bw1uEjZEUklWlBIM8UoKqBYRXocvQ+nFTCQgheQ3adF9P6BKsSlMPPJBeLzY0OjGKjpf0
	 9LNY7fQy1Ph6LgGWQnli+z7fpBRBYBPUEwDuthXlINg1AAVoGZ6wONrbgpHupyAtpRw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=NNYxoR2y;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796673614;
	bh=Vdawi66C7VqwJL5jTrmSld+q6Dy5t7xo18VKG3qqBR0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zUBfF8sU9A/FSQZqxkXD1/pt8xnmIKVPfQlLGHpasiwlqQDq9X9ipUCbY1wxLT/v1
	 9ehhoXNFztkZ39pDDi/LwXMgP0kgU5wcF2ZnaejBKk0evs6EKbu3dgpMd/o3PAuIA4
	 UIw7gkpboT8TB3Da8qD3jV+D+RcEBM6I8+M26IfhZve6JnlOVBzxZuoYOwzZvd675a
	 5Jj1PQr1ooT3s0Q/xGPT0kMYh7umF6t/kwoWYQjNyCkJcEFoS/yRAL48ri9ic/MHQZ
	 jwaGqAlcacS80GE1c3TwEMRuylOp95O7C178EB4I1gVbYVyRKsFMJLK+O9YmGEEH1a
	 Od9vNv+exbAfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6290B60618;
	Mon,  7 Dec 2026 20:00:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 361D1158
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CCC7560618
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7rzXMT5jZy9J for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 20:00:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9F514605F1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2a; helo=mail-oa1-x2a.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=NNYxoR2y
Received: from mail-oa1-x2a.google.com (mail-oa1-x2a.google.com
 [IPv6:2001:4860:4864:20::2a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9F514605F1
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 20:00:09 +0000 (UTC)
Received: by mail-oa1-x2a.google.com with SMTP id
 586e51a60fabf-483c607ccb4so1917569fac.0
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 12:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796673608; x=1797278408;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vdawi66C7VqwJL5jTrmSld+q6Dy5t7xo18VKG3qqBR0=;
 b=NNYxoR2yRdXKZ6Mp7mLYoUJalARSU9VBeZihesNePJChet7oQ+GSvhJvitFl1L0H5f
 uHLtxx6fF4yScMne0tVxcLCIeM8OyUXsaSw68B6HMgDdf5ywJKB7/6SN9UsGMjyKUB0W
 yGCG5iRw8kjKUPnR4tIE2KCzics3FHdxCSU23EBTJd1zOL05Bj0Aus83PXlXQbVj6Uo4
 vUNhY++iuuuvhJDDWke2nebnhsieeDhOt1w/EXWVrerllNCwDiX+vFyJhDQQYZWE8Shc
 9WY5+Wnah239JSPRP7Mz0xYOid5j/Xg4eeXm0mOX/moavgmCUlJz+7vlUPLGIomm1AN1
 0eSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796673608; x=1797278408;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Vdawi66C7VqwJL5jTrmSld+q6Dy5t7xo18VKG3qqBR0=;
 b=V5W00topgd0eotRgIKVGmEHWd4+gt28G+eEYbOzANgfXBJLo2oXPfOJiAL/kDe4GeT
 F8wI/o8A9qDd9qbd7DDzRpi627MXAG8vtRqCGMDnHxAfdDbsK0Ni11fyMbE5mKldg3eh
 SziCcUItFpqgqoT/0cB1naKgCbtpJvz3azgMV6YXmkhigOEQEC9cggJXFqfoy4MWE/5O
 q7Z2AoRpYJAOT6iQ8NNZZWBUl5+/a9QbglrTY7OZNS6ADC/hYzZ1nSzYukLs26TtcQKw
 DdK8faTbGwbV72SMHP4o+p/xw+ZDj7C0tf2uOk/45rkakBxTP7qq2AY/TZAbnynVKwDK
 Rplw==
X-Gm-Message-State: AB4q+uG5rZpg7UuLzIV2Id1GdYiGzGJvEbu61D/n/YEjc3uXKD2EBp47
 1T38fbDFgpyNH7LaTj2aaqkvgaPv/5A220PpbNTAY7Ymr3OXXXQ8nGqZGgZuH86xHbk=
X-Gm-Gg: AZFdTZetTlg0QmnD9TpKnsleyTGWk6EB9BJnjSLeGskirTZVo1vb8hHX1J2434bHJyR
 tZ22aTlptW6kYYog2Mll3xc9v0EeMMXWaq7huo3JwNT4XOg92EOhk52HEOiKq/21lgfSrEbuMJT
 6fHJ7su47A4gcXM9fyEJ69AxubA+yPMCS7gY7bUAD+ySOIS39Hxmt4MB6kyOMsU23eq2cBOdf+3
 U6RQwl4DS2IVYSLbGo1o/CgEnYHM5hVw1PoLZEtF44IVCZlmAPXTgTRqSctQgbG/G2sFUsnVKkf
 QidZbyTTFF+SKuGMAF3G1md+Rz2mh8PDJ2wdfow/+L4UKdzZTq3EYpjT25CACYApt3rwBnumEQR
 07XwHXfHmkSt/QR90/GHchzZxBXYg9ZF6499EE5EQNp97Xx9OO7fbXUEq9SEKqZNsAVwJsezcTF
 jU6pgFUM9gY4xA6oKRrdkViaUFJyz4G46S5dtMvQJHsPJZM1y+mVaNJl0yZOJ6stwkMsUGsKiAx
 antRKKfJrTSntrpok60JZGyEMbAO/boC0KJmvDiGvV0dSTpmF7WODIfe84TTMnGOWGCSB4A96qU
 bI/0s3CtBzWdRamzemLOD4f9vyMkkyqRUgjXurS0UzIQld0zdaiVmDQ=
X-Received: by 2002:a05:6870:f229:b0:493:7742:f0f7 with SMTP id
 586e51a60fabf-4e3d4e686c7mr9291957fac.11.1796673608181; 
 Mon, 07 Dec 2026 12:00:08 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:976e:cf51:d4bd:f446])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4e3bea3f11csm8838489fac.4.2026.12.07.12.00.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 12:00:07 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Mon, 07 Dec 2026 13:59:08 -0600
Subject: [PATCH 2/8] fastboot: send each partition to the flash backend
 that contains it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-fastboot-multiple-flash-backends-v1-2-611b03ff70e5@baylibre.com>
References: <20261207-fastboot-multiple-flash-backends-v1-0-611b03ff70e5@baylibre.com>
In-Reply-To: <20261207-fastboot-multiple-flash-backends-v1-0-611b03ff70e5@baylibre.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>
Cc: u-boot@lists.u-boot-project.org, Carlo Caione <ccaione@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=13001;
 i=dlechner@baylibre.com; h=from:subject:message-id;
 bh=OriuOgIk60ELlxTmTtlWl6uhuEYaYQNgZfok8hJKzVw=;
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrFxAhPbyvhiLThgUwsAZGlo9T+SGzJeST4RSUo
 au6meopMR+JAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxcQIRYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AxNEH/3luk7bOYwmC7ojRnnvlqE1czmdDj3muRs3SpkX
 yHquLO04FrAtJe66i14iiScSCsRzMi3ILzhcFZ6Rcf3BSm0ctIV+8TrcgPeLCVNU1xd+0gTii/N
 TM33H1wTuIKsaEvFdpdH/QeHy1Fap8eTqFqu7k0z/50gUTDQsVJXGYj840LZx2xDSuxZijmxYKj
 lFGby/dkZdsDXJ16ffdsYvkbu5vxsNKii6KJZ91DSL0Nt3Nm7pdePARXmmazua7ajJbDaEUPMl7
 s5jS0AwIK/eBHf7kz9tkN4IJHR8h1h6TULCps6BOY4sK5nUatjg30lnAAMPEHlgplrQJ5xB6XoZ
 aK7o=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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

Offer the partition name of the flash and erase commands, and of getvar
partition-size and has-slot, to each enabled flash backend in turn, until
one of them has a partition by that name. When none does, the host gets
the failure from the first one. The backends are asked in the order
getvar already used: block, MMC, NAND and then SPI flash.

Only one backend can be enabled so far, for which this behaves as
before. It prepares for allowing more: flash and erase would otherwise
run on every backend, with the last response winning, and getvar would
only ever ask one of them.

The flashing lock and unlock commands also looked up the frp and
metadata partitions on one fixed device, which would not match where
flash and erase find them. Look up frp on the block backend and then the
MMC one, and skip metadata when no backend contains it.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 drivers/fastboot/fb_command.c | 154 +++++++++++++++++++++++++++++-------------
 drivers/fastboot/fb_getvar.c  |  70 ++++++++++++++-----
 2 files changed, 159 insertions(+), 65 deletions(-)

diff --git a/drivers/fastboot/fb_command.c b/drivers/fastboot/fb_command.c
index 6685420fb56..d5c48aefb76 100644
--- a/drivers/fastboot/fb_command.c
+++ b/drivers/fastboot/fb_command.c
@@ -18,7 +18,10 @@
 #include <stdlib.h>
 #include <video_console.h>
 #include <vsprintf.h>
+#include <linux/errno.h>
+#include <linux/kernel.h>
 #include <linux/printk.h>
+#include <linux/string.h>
 #if CONFIG_IS_ENABLED(FASTBOOT_CMD_FLASHING)
 #include <avb_verify.h>
 #include <blk.h>
@@ -488,6 +491,63 @@ u32 fastboot_get_boot_image(void **buf)
 }
 #endif
 
+/* Flash backends, in the order in which they are offered a partition name */
+static const struct {
+	int (*write)(const char *name, void *buffer, u32 size, char *response);
+	int (*erase)(const char *name, char *response);
+} __maybe_unused flash_backends[] = {
+#if CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK)
+	{ fastboot_block_flash_write, fastboot_block_erase },
+#endif
+#if CONFIG_IS_ENABLED(FASTBOOT_FLASH_MMC)
+	{ fastboot_mmc_flash_write, fastboot_mmc_erase },
+#endif
+#if CONFIG_IS_ENABLED(FASTBOOT_FLASH_NAND)
+	{ fastboot_nand_flash_write, fastboot_nand_erase },
+#endif
+#if CONFIG_IS_ENABLED(FASTBOOT_FLASH_SPI)
+	{ fastboot_spi_flash_write, fastboot_spi_flash_erase },
+#endif
+};
+
+/**
+ * flash_dispatch() - write or erase a partition on the backend containing it
+ *
+ * @name: Partition name
+ * @erase: Erase the partition instead of writing the downloaded image to it
+ * @response: Pointer to fastboot response buffer
+ *
+ * Offers @name to each enabled flash backend in turn, until one of them has a
+ * partition by that name. If none does, the response is the failure reported
+ * by the first backend.
+ *
+ * Return: 0 if a backend handled @name (see @response for the outcome),
+ * -ENOENT if none contains it
+ */
+static int __maybe_unused flash_dispatch(const char *name, bool erase,
+					 char *response)
+{
+	char first[FASTBOOT_RESPONSE_LEN] = "";
+	int i, ret;
+
+	for (i = 0; i < ARRAY_SIZE(flash_backends); i++) {
+		if (erase)
+			ret = flash_backends[i].erase(name, response);
+		else
+			ret = flash_backends[i].write(name, fastboot_buf_addr,
+						      image_size, response);
+		if (ret != -ENOENT)
+			return 0;
+
+		if (!i)
+			strlcpy(first, response, sizeof(first));
+	}
+
+	strlcpy(response, first, FASTBOOT_RESPONSE_LEN);
+
+	return -ENOENT;
+}
+
 /**
  * flash() - write the downloaded image to the indicated partition.
  *
@@ -502,45 +562,24 @@ static void __maybe_unused flash(char *cmd_parameter, char *response)
 	if (flashing_refuse_if_locked(response))
 		return;
 
-	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
-		fastboot_block_flash_write(cmd_parameter, fastboot_buf_addr,
-					   image_size, response);
-
-	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_MMC))
-		fastboot_mmc_flash_write(cmd_parameter, fastboot_buf_addr,
-					 image_size, response);
-
-	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_NAND))
-		fastboot_nand_flash_write(cmd_parameter, fastboot_buf_addr,
-					  image_size, response);
-
-	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_SPI))
-		fastboot_spi_flash_write(cmd_parameter, fastboot_buf_addr,
-					 image_size, response);
+	flash_dispatch(cmd_parameter, false, response);
 }
 
 /**
- * erase() - erase the indicated partition.
+ * erase_partition() - erase the indicated partition
  *
- * @cmd_parameter: Pointer to partition name
+ * @name: Partition name
  * @response: Pointer to fastboot response buffer
  *
- * Erases the partition indicated by cmd_parameter (clear to 0x00s). Writes
- * to response.
+ * Erases the partition on the flash backend that contains it. Writes to
+ * response.
+ *
+ * Return: 0 if a backend handled @name (see @response for the outcome),
+ * -ENOENT if none contains it
  */
-static void __maybe_unused erase_partition(const char *name, char *response)
+static int __maybe_unused erase_partition(const char *name, char *response)
 {
-	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
-		fastboot_block_erase(name, response);
-
-	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_MMC))
-		fastboot_mmc_erase(name, response);
-
-	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_NAND))
-		fastboot_nand_erase(name, response);
-
-	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_SPI))
-		fastboot_spi_flash_erase(name, response);
+	return flash_dispatch(name, true, response);
 }
 
 static void __maybe_unused erase(char *cmd_parameter, char *response)
@@ -905,32 +944,25 @@ static int flashing_set_lock(bool locked, char *response)
  * AVB requires user data to be wiped on every change of the device state,
  * in either direction, so userdata (and metadata, which holds the file
  * based encryption keys) are erased before the state changes. The erase
- * goes through the configured flash back end, like the "erase" command,
- * but without the lock check, since this is how a locked device gets
- * unlocked.
+ * goes through the flash backends, like the "erase" command, but without
+ * the lock check, since this is how a locked device gets unlocked.
  *
  * @response: fastboot response buffer, filled on failure
  * Return: 0 on success, -1 when a partition could not be erased
  */
 static int flashing_wipe_userdata(char *response)
 {
-	struct disk_partition info;
-	struct blk_desc *desc;
-
 	erase_partition("userdata", response);
 	if (!strncmp(response, "FAIL", 4))
 		return -1;
 
 	/*
-	 * metadata is optional on older layouts: skip it when the flash
-	 * device has a partition table without it, otherwise its erase has
-	 * to succeed like the one of userdata.
+	 * metadata is optional on older layouts: skip it when no flash
+	 * backend contains it, otherwise its erase has to succeed like the
+	 * one of userdata.
 	 */
-	desc = flashing_flash_dev();
-	if (desc && part_get_info_by_name(desc, "metadata", &info) < 0)
+	if (erase_partition("metadata", response) == -ENOENT)
 		return 0;
-
-	erase_partition("metadata", response);
 	if (!strncmp(response, "FAIL", 4))
 		return -1;
 
@@ -940,6 +972,33 @@ static int flashing_wipe_userdata(char *response)
 /* blocks of the frp partition hashed per read */
 #define FLASHING_FRP_CHUNK	128
 
+/**
+ * flashing_find_part() - look up a partition on the flash back ends
+ *
+ * Offers @name to the block and mmc back ends, in the order in which they
+ * are offered partition names by flash and erase.
+ *
+ * @name: partition name
+ * @desc: returns the block device holding the partition
+ * @info: returns the partition
+ * Return: 0 if found, -ENOENT otherwise
+ */
+static int flashing_find_part(const char *name, struct blk_desc **desc,
+			      struct disk_partition *info)
+{
+	char response[FASTBOOT_RESPONSE_LEN];
+
+	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK) &&
+	    fastboot_block_get_part_info(name, desc, info, response) >= 0)
+		return 0;
+
+	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_MMC) &&
+	    fastboot_mmc_get_part_info(name, desc, info, response) >= 0)
+		return 0;
+
+	return -ENOENT;
+}
+
 /**
  * flashing_unlock_allowed() - evaluate Android's "OEM unlocking" setting
  *
@@ -949,8 +1008,8 @@ static int flashing_wipe_userdata(char *response)
  * and guards the partition with a SHA-256 digest in its first 32 bytes,
  * computed over the whole partition with those bytes taken as zero; on a
  * mismatch it formats the partition, which clears the option. Apply the
- * same rules: no frp partition (or no block device behind the flash back
- * end), a read error, a bad digest or a zero byte all refuse unlocking.
+ * same rules: no frp partition on a block or mmc flash back end, a read
+ * error, a bad digest or a zero byte all refuse unlocking.
  *
  * Return: true if "flashing unlock" may proceed
  */
@@ -965,8 +1024,7 @@ static bool flashing_unlock_allowed(void)
 	u8 last = 0;
 	u8 *buf;
 
-	desc = flashing_flash_dev();
-	if (!desc || part_get_info_by_name(desc, "frp", &info) < 0)
+	if (flashing_find_part("frp", &desc, &info))
 		return false;
 
 	buf = malloc_cache_aligned(FLASHING_FRP_CHUNK * info.blksz);
diff --git a/drivers/fastboot/fb_getvar.c b/drivers/fastboot/fb_getvar.c
index a85e1b0915a..2b26e7d05f5 100644
--- a/drivers/fastboot/fb_getvar.c
+++ b/drivers/fastboot/fb_getvar.c
@@ -14,7 +14,9 @@
 #include <part.h>
 #include <version.h>
 #include <vsprintf.h>
+#include <linux/errno.h>
 #include <linux/printk.h>
+#include <linux/string.h>
 
 static void getvar_version(char *var_parameter, char *response);
 static void getvar_version_bootloader(char *var_parameter, char *response);
@@ -104,13 +106,22 @@ static const struct {
 	}
 };
 
+/* Remember the failure response of the first backend that was asked */
+static void __maybe_unused keep_first_failure(char *first, const char *response)
+{
+	if (!first[0])
+		strlcpy(first, response, FASTBOOT_RESPONSE_LEN);
+}
+
 /**
  * Get partition number and size for any storage type.
  *
- * Can be used to check if partition with specified name exists.
+ * Can be used to check if partition with specified name exists. Each enabled
+ * flash backend is asked in turn, until one of them has the partition.
  *
  * If error occurs, this function guarantees to fill @p response with fail
- * string. @p response can be rewritten in caller, if needed.
+ * string, the one from the first backend asked. @p response can be rewritten
+ * in caller, if needed.
  *
  * @param[in] part_name Info for which partition name to look for
  * @param[in,out] response Pointer to fastboot response buffer
@@ -120,7 +131,8 @@ static const struct {
 static int getvar_get_part_info(const char *part_name, char *response,
 				size_t *size)
 {
-	int r;
+	char first[FASTBOOT_RESPONSE_LEN] = "";
+	int r = -ENODEV;
 	struct blk_desc *dev_desc;
 	struct disk_partition disk_part;
 	struct part_info *part_info;
@@ -128,27 +140,51 @@ static int getvar_get_part_info(const char *part_name, char *response,
 	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK)) {
 		r = fastboot_block_get_part_info(part_name, &dev_desc, &disk_part,
 						 response);
-		if (r >= 0 && size)
-			*size = disk_part.size * disk_part.blksz;
-	} else if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_MMC)) {
+		if (r >= 0) {
+			if (size)
+				*size = disk_part.size * disk_part.blksz;
+			return r;
+		}
+		keep_first_failure(first, response);
+	}
+
+	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_MMC)) {
 		r = fastboot_mmc_get_part_info(part_name, &dev_desc, &disk_part,
 					       response);
-		if (r >= 0 && size)
-			*size = disk_part.size * disk_part.blksz;
-	} else if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_NAND)) {
+		if (r >= 0) {
+			if (size)
+				*size = disk_part.size * disk_part.blksz;
+			return r;
+		}
+		keep_first_failure(first, response);
+	}
+
+	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_NAND)) {
 		r = fastboot_nand_get_part_info(part_name, &part_info, response);
-		if (r >= 0 && size)
-			*size = part_info->size;
-	} else if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_SPI)) {
+		if (r >= 0) {
+			if (size)
+				*size = part_info->size;
+			return r;
+		}
+		keep_first_failure(first, response);
+	}
+
+	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_SPI)) {
 		r = fastboot_spi_flash_get_part_info(part_name, &disk_part,
 						     response);
-		if (r >= 0 && size)
-			*size = disk_part.size * disk_part.blksz;
-	} else {
-		fastboot_fail("this storage is not supported in bootloader", response);
-		r = -ENODEV;
+		if (r >= 0) {
+			if (size)
+				*size = disk_part.size * disk_part.blksz;
+			return r;
+		}
+		keep_first_failure(first, response);
 	}
 
+	if (first[0])
+		strlcpy(response, first, FASTBOOT_RESPONSE_LEN);
+	else
+		fastboot_fail("this storage is not supported in bootloader", response);
+
 	return r;
 }
 

-- 
2.53.0

