Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F5F606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 06:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rLy1F9x/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/sEXnHy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF24880D50;
	Sun, 29 Nov 2026 06:55:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f4jpnxEGAYzB; Sun, 29 Nov 2026 06:55:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0C8C180D7A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795935298;
	b=sAO46UDHsWWVgOulNdnwiiQonYvlo27nUF5ZKxzgVFi/Uh4q7fuT2bDCLCysGZ3VF8pn
	 hDV1ppkszkSZciVMJ7to8WStytCASaT0TpIV1R6wh+CIwn1+ykA0i+n0zsjQZTSIdIyEz
	 QoYDljANgg7JFJUFDUuAuyUKyZXAqvjxQNshUwt+SkKiLofEwd6ULqP+47NyaNaW+nJmw
	 GRp+8axDlXgWqd5FFbNDSIDYSkJCf3eXYllihh6oXX0eM3ch4CeF58NMVTJWFE7xLZhP+
	 /N233A+3JW//DvfjcmpM7EX3VWJZ2wi0dsfbNzZ45vBCMP9RSyU4T6bhOBoEqgZOI1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795935298;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=7MMfGyGZxS9d3KVFtnwC7aMFruzK4+5Yh0P3SZMwCfs=;
	b=hAxSwQFZQ2K5fp+/FvAxuVft8IbyAwZefzbiNAUALfcfKR5aYBP/AViSn7JmT++lX1iK
	 GQVUGqN5qblgjzgPihf9UJH0oJ/pu88oTSurXF5Krx82JK6FR1/UaINYsSFDey4AvNElU
	 99XC11l4ccKmWHeUc+6QvklKNkssvCU+nb+Ak9XlNCmTXmZhMlaaXkeNQzaBdJK6xDiD4
	 WMmqQ4dLXi5dodL7ljIAO0AfzeNTIBW6RlyLwqILeI90rkzLetKdlTzDA4dJG1mU97HAe
	 jIhKNF/sCfWQKdSvwnNqxl4WTi/8JIH4Q7HMwCLJR642HbSHbsRuyQULcboeV0s+3sA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795935298;
	bh=7MMfGyGZxS9d3KVFtnwC7aMFruzK4+5Yh0P3SZMwCfs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rLy1F9x/D7KjmtFCEMBzVX5QOIBtfHE9BYPLl/1spjudLSAhwftXHV18aZ4voj32S
	 wKvQ4rFgqfSG+WA1b5zSGm85zOE0tr8mqdEDWM8OOd1p9qMIW1bTLGvntLgjmPxc38
	 IGJsKk8+iv8KzX421rJQtR5MaTY8uh8A2Kj/u+8NHTwZifJ00zmLLAdzsbS9pRXIaG
	 CngQ4QlSnvgvEgjJhO0QDmfIBf3izgXtAByRRet9zDB8LrXK6jeEnLAm4HxYmfuJRo
	 KQIyrmfKHxl3j+XbKgVfoBy2AeUKI5nGZ27KHHJwQV1cJH6sICmt8x394If6xle8p3
	 MpxWL6/+2Isng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0C8C180D7A;
	Sun, 29 Nov 2026 06:54:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 45B9949D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2BDB060612
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n28Ez6CSG9LY for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 06:54:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2207C6061D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32f; helo=mail-ot1-x32f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=l/sEXnHy
Received: from mail-ot1-x32f.google.com (mail-ot1-x32f.google.com
 [IPv6:2607:f8b0:4864:20::32f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2207C6061D
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 06:54:48 +0000 (UTC)
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-843b6f8e2c7so8834623a34.1
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 22:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795935287; x=1796540087;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7MMfGyGZxS9d3KVFtnwC7aMFruzK4+5Yh0P3SZMwCfs=;
 b=l/sEXnHyyV6CRVHYZhtLtWOZukbZ70SZaVlD0mM9bIzV3jCr5YooDluzIFKOjeoP6g
 QWlOQkvdR4rl20YXxGCX/Q/c3pgZ7gAecM1tnaHPh04JeKQfCcke5/hzDXYFWplObBIW
 kkPAbdqsAtkxCNxjL9d1tmroNLB4xFfgiPVfbveKTR7S2/6I55rjXlF9Yybr9vmOJF7p
 u38sprmGT40Q9nrCcoFPE012vhdMFqrxlXLYx/vH6FE40AFgWaLXc8eBOsylsJBCQg/g
 XVjjNz2JoYCN3iXwr+yZwPMVKt6oYLoKH3o4y+TyrXhGnWso0dxm6ijSgXMUW4RQQoes
 CfpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795935287; x=1796540087;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7MMfGyGZxS9d3KVFtnwC7aMFruzK4+5Yh0P3SZMwCfs=;
 b=Oh3liYk65yeDIc61qrCT7lDk/V1Yay48h0Q1Fz9lPMzvWXpoyv5EZnceRgyGAUgrD2
 CFTFIwgtF+Ivk+3yhG5fGtJsmq4OM2lnTBNT7eas/90hW9FOto5Ubvoxsc4KZ045+dnu
 IVove3X4Z7B3yaDYnISMeKfNoD4aNtq6OWn/tX/nmLqbgQHM9aofN6vP5b92hYe/eqyS
 MP73dq2eaPYcQNCEzwIXTlpV04DvhGLxPWOSZe/g8m3dkMB9JOMNzEg8bi36jWDZIPq+
 yh2FRPaUDGJbp+YrvP2eX+pr1cOjYUy54KAlfBcJh3Hby9gooUe4SGBWEfW8zC3f3p6P
 WQmw==
X-Gm-Message-State: APuU4Z8lveUbwzaisI/J3uxYmtEnafnyNo69IDIqHIkVUWHLRpddRMtz
 Wbm/77VaU/d7ZmywAT9xCttUljnvryCdZwHaHKeP287MOnmceUiaNc17
X-Gm-Gg: AZFdTZdW5r0gnqwG+lQDeTMMUF2k/HMTVl0ZABq5wMbIqwzSCxhliyCKc8ts5r9Mf8j
 pIRN8jtLmS8+i6u5Wn3SW8Dzx+zIlw2U0oQsG4nB0nuoyx9tLjOAjHWywgM81gzx/4qm4iHI0Os
 D4IYvfFPAnAuat4TkxqEc2HVUdOgdZLPCShN0JIIg7Xo1vzbEWq5UOXrM9IBLhzgGw4D+uGzPdi
 DQqDH2OPLJ+NYUxzD/FtRy62lnsY3Z4wHf1Mb4+2nGfeFpntXLZ++MJCcc3zZNwHCugdfPfSq7f
 W+4mX+LyVcL0ES43gb2C3HYfSAG4k/f7qzkgcb88cj5G7xkGf+sG7g3w6PxuJMVE9HjoY/TGgac
 zRts/eqZhKYfINBAjR9JmCbeP2t/S0TfF8biBFkAKUGfiVXu56UziayOT0uXKaUGvBn69S4vOui
 ECPIhvMqIXMvLAt8UITbCW/UpnXguinpul7oBLRCCtXfvaZ2P9F3cFKBvLzr3QgOTdqBpz3jznA
 KgEa4G80Ruu+yYFKaii9a/PJj8YlYQK2mP9n0vvkPXEQ3tAF2OMPyWWLbvnwVD62dhaR9kKLJJe
 nte8u1tC+R8N4NiNfcnp9hxAVlcYQAnv/e+JyFWRHU9XKyGwGxqdjGSc+J2/Badexrisj97GIKg
 kMfy/Z8tnwbiuRQOypgD+KSUMUhXxGyn6DAxZ2qlnhmYBNEBW5fYwi3I+TlkrFLD+GJ9qqeqWvG
 HlGmUE006L9oR79NgiY0OYhOQCYFLhQAlUp6ZDpCTG4I76wgH8xJ0Tx5o=
X-Received: by 2002:a05:6808:4f29:b0:503:8f9d:f11b with SMTP id
 5614622812f47-57a0b449e3fmr34034112b6e.43.1795935287546; 
 Sat, 28 Nov 2026 22:54:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-57a3485a164sm21001063b6e.10.2026.11.28.22.54.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 22:54:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 28 Nov 2026 23:54:35 -0700
Subject: [PATCH v2 04/11] fastboot: reject boot and flash after an
 interrupted download
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-submit-lwip-fastboot-v1-v2-4-2cac7858b38f@gmail.com>
References: <20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com>
In-Reply-To: <20261128-submit-lwip-fastboot-v1-v2-0-2cac7858b38f@gmail.com>
To: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: u-boot@lists.u-boot-project.org, 
 Guillaume La Roque <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 Simon Glass <sjg@chromium.org>, Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>, 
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Starting a replacement download overwrites the previous image in place.
If the peer disconnects before finishing, a later boot or flash can
otherwise use the old image length with the partially replaced contents.

Invalidate the image when accepting a download and mark it usable only
on completion. A board's fastboot_bootcmd can boot without a download,
but must not be handed a partially overwritten buffer, even if the
transport is reopened.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/fastboot/fb_command.c | 72 ++++++++++++++++++++++++++++---------------
 drivers/fastboot/fb_common.c  |  1 +
 include/fastboot.h            |  5 +++
 test/dm/fastboot.c            | 68 ++++++++++++++++++++++++++++++++++++++++
 4 files changed, 121 insertions(+), 25 deletions(-)

diff --git a/drivers/fastboot/fb_command.c b/drivers/fastboot/fb_command.c
index 63b0f5705fe..7905ba9eb9b 100644
--- a/drivers/fastboot/fb_command.c
+++ b/drivers/fastboot/fb_command.c
@@ -28,9 +28,11 @@
 #define FASTBOOT_DOT_LINE_WIDTH_DEFAULT	74
 
 /**
- * image_size - final fastboot image size
+ * image_size - size of the completed download, or zero if there is none
  */
 static u32 image_size;
+/* Discarding a transfer does not undo writes to the download buffer. */
+static bool download_incomplete;
 
 /**
  * fastboot_bytes_received - number of bytes received in the current download
@@ -294,6 +296,15 @@ static void okay(char *cmd_parameter, char *response)
 	fastboot_okay(NULL, response);
 }
 
+static bool require_download(char *response)
+{
+	if (image_size)
+		return true;
+
+	fastboot_fail("No image downloaded", response);
+	return false;
+}
+
 /**
  * boot_image() - accept "boot"; the downloaded image is started afterwards
  *
@@ -303,6 +314,9 @@ static void __maybe_unused boot_image(char *cmd_parameter, char *response)
 {
 	if (flashing_refuse_if_locked(response))
 		return;
+	if ((download_incomplete || !env_get("fastboot_bootcmd")) &&
+	    !require_download(response))
+		return;
 
 	fastboot_okay(NULL, response);
 }
@@ -318,6 +332,13 @@ static void getvar(char *cmd_parameter, char *response)
 	fastboot_getvar(cmd_parameter, response);
 }
 
+void fastboot_data_reset(void)
+{
+	image_size = 0;
+	fastboot_bytes_expected = 0;
+	fastboot_bytes_received = 0;
+}
+
 /**
  * fastboot_download() - Start a download transfer from the client
  *
@@ -326,31 +347,32 @@ static void getvar(char *cmd_parameter, char *response)
  */
 static void download(char *cmd_parameter, char *response)
 {
-	char *tmp;
+	char *end;
+	ulong size;
 
 	if (!cmd_parameter) {
 		fastboot_fail("Expected command parameter", response);
 		return;
 	}
-	fastboot_bytes_received = 0;
-	fastboot_bytes_expected = hextoul(cmd_parameter, &tmp);
-	if (fastboot_bytes_expected == 0) {
+	size = hextoul(cmd_parameter, &end);
+	if (*end || end - cmd_parameter > 8) {
+		fastboot_fail("Invalid download size", response);
+		return;
+	}
+	if (!size) {
 		fastboot_fail("Expected nonzero image size", response);
 		return;
 	}
-	/*
-	 * Nothing to download yet. Response is of the form:
-	 * [DATA|FAIL]$cmd_parameter
-	 *
-	 * where cmd_parameter is an 8 digit hexadecimal number
-	 */
-	if (fastboot_bytes_expected > fastboot_buf_size) {
+	if (size > fastboot_buf_size) {
 		fastboot_fail(cmd_parameter, response);
-	} else {
-		printf("Starting download of %d bytes\n",
-		       fastboot_bytes_expected);
-		fastboot_response("DATA", response, "%s", cmd_parameter);
+		return;
 	}
+
+	fastboot_data_reset();
+	download_incomplete = true;
+	fastboot_bytes_expected = size;
+	printf("Starting download of %u bytes\n", fastboot_bytes_expected);
+	fastboot_response("DATA", response, "%08x", fastboot_bytes_expected);
 }
 
 /**
@@ -393,9 +415,6 @@ static int fastboot_dot_line_width(void)
  * Copies image data from fastboot_data to fastboot_buf_addr. Writes to
  * response. fastboot_bytes_received is updated to indicate the number
  * of bytes that have been transferred.
- *
- * On completion sets image_size and ${filesize} to the total size of the
- * downloaded image.
  */
 void fastboot_data_download(const void *fastboot_data,
 			    unsigned int fastboot_data_len,
@@ -404,9 +423,7 @@ void fastboot_data_download(const void *fastboot_data,
 #define BYTES_PER_DOT	0x20000
 	u32 pre_dot_num, now_dot_num;
 
-	if (fastboot_data_len == 0 ||
-	    (fastboot_bytes_received + fastboot_data_len) >
-	    fastboot_bytes_expected) {
+	if (!fastboot_data_len || fastboot_data_len > fastboot_data_remaining()) {
 		fastboot_fail("Received invalid data length",
 			      response);
 		return;
@@ -436,10 +453,15 @@ void fastboot_data_download(const void *fastboot_data,
  */
 void fastboot_data_complete(char *response)
 {
-	/* Download complete. Respond with "OKAY" */
+	if (!fastboot_bytes_expected || fastboot_data_remaining()) {
+		fastboot_fail("Incomplete download", response);
+		return;
+	}
+
 	fastboot_okay(NULL, response);
-	printf("\ndownloading of %d bytes finished\n", fastboot_bytes_received);
+	printf("\ndownloading of %u bytes finished\n", fastboot_bytes_received);
 	image_size = fastboot_bytes_received;
+	download_incomplete = false;
 #if CONFIG_IS_ENABLED(ENV_SUPPORT)
 	env_set_hex("filesize", image_size);
 #endif
@@ -458,7 +480,7 @@ void fastboot_data_complete(char *response)
  */
 static void __maybe_unused flash(char *cmd_parameter, char *response)
 {
-	if (flashing_refuse_if_locked(response))
+	if (flashing_refuse_if_locked(response) || !require_download(response))
 		return;
 
 	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
diff --git a/drivers/fastboot/fb_common.c b/drivers/fastboot/fb_common.c
index 9184bc6346d..52a6aed76b9 100644
--- a/drivers/fastboot/fb_common.c
+++ b/drivers/fastboot/fb_common.c
@@ -260,6 +260,7 @@ void fastboot_init(void *buf_addr, u32 buf_size)
 	fastboot_buf_addr = buf_addr ? buf_addr :
 				       (void *)CONFIG_FASTBOOT_BUF_ADDR;
 	fastboot_buf_size = buf_size ? buf_size : CONFIG_FASTBOOT_BUF_SIZE;
+	fastboot_data_reset();
 	fastboot_set_progress_callback(NULL);
 
 }
diff --git a/include/fastboot.h b/include/fastboot.h
index f3aa6fcc229..ab1dd785bf3 100644
--- a/include/fastboot.h
+++ b/include/fastboot.h
@@ -180,6 +180,11 @@ void fastboot_handle_boot(int command, bool success);
  */
 int fastboot_handle_command(char *cmd_string, char *response);
 
+/**
+ * fastboot_data_reset() - Discard any staged image and reset download progress
+ */
+void fastboot_data_reset(void);
+
 /**
  * fastboot_data_remaining() - return bytes remaining in current transfer
  *
diff --git a/test/dm/fastboot.c b/test/dm/fastboot.c
index 5b51b6bf9dd..d3af02970a3 100644
--- a/test/dm/fastboot.c
+++ b/test/dm/fastboot.c
@@ -16,6 +16,74 @@
 
 #define FB_ALIAS_PREFIX "fastboot_partition_alias_"
 
+static int check_command(struct unit_test_state *uts, const char *cmd,
+			 const char *expected)
+{
+	char command[FASTBOOT_COMMAND_LEN], response[FASTBOOT_RESPONSE_LEN];
+
+	strlcpy(command, cmd, sizeof(command));
+	fastboot_handle_command(command, response);
+	ut_asserteq_str(expected, response);
+
+	return 0;
+}
+
+static int dm_test_fastboot_download_image(struct unit_test_state *uts)
+{
+	char response[FASTBOOT_RESPONSE_LEN];
+	u8 buf[4];
+
+	fastboot_init(buf, sizeof(buf));
+	ut_assertok(check_command(uts, "boot", "FAILNo image downloaded"));
+	ut_assertok(check_command(uts, "download:00000004", "DATA00000004"));
+	fastboot_data_download("1234", 4, response);
+	ut_asserteq_str("", response);
+	fastboot_data_complete(response);
+	ut_asserteq_str("OKAY", response);
+
+	/* A refused replacement leaves the completed image usable. */
+	ut_assertok(check_command(uts, "download:00000005", "FAIL00000005"));
+	ut_assertok(check_command(uts, "boot", "OKAY"));
+	ut_asserteq_mem("1234", buf, sizeof(buf));
+
+	/* A board boot command need not use the download buffer. */
+	fastboot_init(buf, sizeof(buf));
+	ut_assertok(env_set("fastboot_bootcmd", "setenv fastboot_boot_test ran"));
+	ut_assertok(check_command(uts, "boot", "OKAY"));
+	fastboot_handle_boot(FASTBOOT_COMMAND_BOOT, true);
+	ut_asserteq_str("ran", env_get("fastboot_boot_test"));
+	ut_assertok(env_set("fastboot_boot_test", NULL));
+	ut_assertok(check_command(uts, "flash:unused", "FAILNo image downloaded"));
+
+	ut_assertok(check_command(uts, "download:00000004", "DATA00000004"));
+	fastboot_data_download("ab", 2, response);
+	ut_asserteq_str("", response);
+	fastboot_data_complete(response);
+	ut_asserteq_str("FAILIncomplete download", response);
+	ut_assertok(check_command(uts, "flash:unused", "FAILNo image downloaded"));
+	ut_assertok(check_command(uts, "boot", "FAILNo image downloaded"));
+
+	/* Reopening the transport does not restore the overwritten bytes. */
+	fastboot_init(buf, sizeof(buf));
+	ut_assertok(check_command(uts, "boot", "FAILNo image downloaded"));
+	ut_assertok(check_command(uts, "download:00000004", "DATA00000004"));
+	fastboot_data_download("ab", 2, response);
+	fastboot_data_download("cd", 2, response);
+	ut_asserteq_str("", response);
+	fastboot_data_complete(response);
+	ut_asserteq_str("OKAY", response);
+	ut_assertok(check_command(uts, "boot", "OKAY"));
+	ut_asserteq_mem("abcd", buf, sizeof(buf));
+
+	ut_assertok(env_set("fastboot_bootcmd", NULL));
+	fastboot_init(NULL, 0);
+	ut_assertok(check_command(uts, "boot", "FAILNo image downloaded"));
+
+	return 0;
+}
+
+DM_TEST(dm_test_fastboot_download_image, UTF_SCAN_FDT);
+
 static int dm_test_fastboot_mmc_part(struct unit_test_state *uts)
 {
 	char response[FASTBOOT_RESPONSE_LEN] = {0};

-- 
2.53.0

