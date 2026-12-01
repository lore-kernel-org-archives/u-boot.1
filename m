Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1841C606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 21:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gHPZU/8x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ThU+muXs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E833C81EDD;
	Tue,  1 Dec 2026 21:33:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2kfrkoaoTdpV; Tue,  1 Dec 2026 21:33:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 21E4780F81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796160809;
	b=dTHLIKp+w5TmIBe7ng2wTSZa76Yep5vIYR3FEverQa65DTlrQW+K9pRxX7IC5xZF8Pxv
	 P7yBDbWbpmYbLrPWGOJfK8AEqyxXl5mZl8Yr01bZsdmcYeuZOCIyZbe9W2IynIiqyi0L7
	 jrp+0O3YrM/zXDUWk8AuxK4/E3mBzsfHD5fBtZwmFNOWpMMC2MwIT3y6FZ3k5O7Xyg1jR
	 jCRaiMNNXnraepXK9RfNgzxt/1M+P+Xk7xCHFd33CTlPlL8PSmwjCS35rLwEpYlLV52Tr
	 c7yeiTcso/Li8pS+PDuFAO0n3D0LoelfCBBYtPcaEUQH+Kaf+Z3Yw+ypOEZeDPhAMJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796160809;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=nUidQi303kTxUP7jFu/EGD4cI7vdS9pYzzDHkc5laNo=;
	b=J+x7Bvj9PBzvpA1zz8vqeuQpZeuUSOsDKQjdTZIm88ZffgNeMlKn39lOsM5VgTAqTvhW
	 LcpZ1SO+C2MfCFrP3jVTC3P0lvJeLT/aUANViQXxccM+0vNUMbr5veukmy89EvyFIeWKM
	 rbRH4Uu0L7cK84jzbq4+R7LLfCJqFTp1Jft/E74UI3X81Wjw+yMtDUX2bj1gklquAvG8d
	 OTDZgzzSzvzvmQmjtDciTbYfAxJ2OIw9M0OUzgrWMdoFaqX3N+sUs8Cz5JDLFqZSmykZg
	 fWF1gKk69g/ODsmxlSPOljM6XkFlUs0i6+I/81t66XBocb+a+x1GghiVxGbvLEE0p1Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796160809;
	bh=nUidQi303kTxUP7jFu/EGD4cI7vdS9pYzzDHkc5laNo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gHPZU/8xcCb9/OJSjw7Refl16i/kTBH+Aj8RYZtYPTu8mgGyjjG8pYjZI5UiQnDLV
	 2CKrp/bktiul0frhvxeorO5mX9iGD9FKAM4VROhHqX2ys/gpmDE1ShltFGdSmSt0Lu
	 PIwJd1NQFLOyn+QbVoA3HMIYOTJ3x2f3jEbRBLMogwVPQTKlqq/PBWiVYH2Y7+TQTN
	 10BxdWZXMT9Yp3yh6ySWPjcCLOGdi3Tve/YRGHPy8IfnsHsrMlJgWDhQseyBKeGZbf
	 A+VHTzDEUz1FlYNyBGEGhN7LGUZLaji4fBnLQ7DZ/ldefYxhwSobRegUQ2vNZwvRWI
	 qQfqCvaH3+UEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 21E4780F81;
	Tue,  1 Dec 2026 21:33:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A327F472
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 94C4F4061F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id esx0UWQigjmV for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 21:33:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 443D540582
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ThU+muXs
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 443D540582
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 21:33:23 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-862b98b2e47so4981714a34.2
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 13:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796160803; x=1796765603;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nUidQi303kTxUP7jFu/EGD4cI7vdS9pYzzDHkc5laNo=;
 b=ThU+muXsc/jJFKrrO7BMOLw5Ca/WTHgy7T0KMxScdaPr41vOAv35BEeTSVzaJup8Kw
 z7+dsDpVHVgbTRUGIsQFIGO83HvsU6NhE17V2dEpzphk3EGLIXF8pV9hyjRA6C7uN3y/
 +YST03dZK3e1KASYo2DwtNXgJa36ZXeiWhxWCmE525v+t7i6YIldTi0WFjmD3+pJ3/uz
 V50qOIaRnG8809BMoSt1wmiR6thGsJQP0Rq6YsL9mtePELCQ19yCuIN1OQTqjRX/yisA
 QRiDfm3g4JIo/HHiUJTdSsKcgjXLOfVstOakUqYufA+riEf0Cwrn3AnBoIp6hcrN1BcF
 bJ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796160803; x=1796765603;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nUidQi303kTxUP7jFu/EGD4cI7vdS9pYzzDHkc5laNo=;
 b=c2hzHJRr8g9b4ranvLCE9fcbndx0Uidcwx0m1tGiXhmhHZVjkBd9TkPCAZRDu+3v+K
 sLYABRzi3snj41IiUXJblmi8GiHHOU73JOky6qFZfvcsIldCSA7XmmwQuSVkFIIDUQ8a
 K/G/3lkTt10Xpc74F2QVC2JcwUm4VYVxI31jinBDZPGQt3qN1IASiYgQVBhJkXGptfgV
 2E9oXfcY3oJdn2L+MeKrp2m2wd3UWMfTM6HnLy2KuLoxilC8zVWsOy4dI1mJyMHQEdmO
 OvobTeAaDkiApafdGqQMKqbeviVZHlaR/8zeBKex7hlGc24AacvYPugrQsRIxwelg0Nr
 N4Mg==
X-Gm-Message-State: APuU4Z8cb+PzLtGDNtffOYSLJzxePfkTlWBQEeC8/P2Q7pEoDX0BC7B+
 IBRtRqTMBePaLDKaT4492yYZZtDH7rzkfvHWpaBpYZzJoiRub4KB6UMj
X-Gm-Gg: AZFdTZej8fwV1XBZtr0F0VR0d/lbCqDbI6K7d/UKqMwa3Xd/w5ZbG1P0pgV3I9B2cfj
 encxBOc4tJZ2R+4Tb8ex13QTHAsmU5MX+PBvqPzk01cICwRlH4m9ThjUbI2fsOYXsphiHGD3E4d
 v/BV4CdcGOYRhXMi080CyzUIum4rJbxe2f4dcOtLJkblWuharuX6O7AH42bmRLFi9FMO1iUL1sg
 CylFIBQNidGM1UUjlcJcFD3qwAXRb0jDOcX2MyNpre08Msa3HT2YNZ3AWk+VORlNhT0pQSsIORY
 DCekdVefbbTyj+iRcsUkNn58oCqo6/487Kzw/48b89OhqgbhvHEqiQKa3PNJ4u9EuMiYveFP8+t
 HXM55HNVTTdvUaWAqQ5KLAdl73T7xETCPC5xUg4lJ2+wC6Q2awzI/UHDv9/PmjjDXxM75X1rJUd
 OzArEtXof9+IlFDlCdkW4FclAoNCUVM6U2GiaUvfaSy0Pusg6wAm6o/9hngmy/4/aHlSdtFyZeT
 XAypl6vfw3WWcxt4zUOmPx3/yzfn8E/dWn1Om2YCJk6iHy3hJ/m6cFbr5hdSnZGbhFN6H6QW6Uf
 zPvGppfmFjlgDKNWh/L+jv7y7Lusmp7CZ/P/1wmO143QD1KRscF6psAvXZh4M2n5YQw2PEwJ2md
 V/gVVeShhYgX+RSHcC2VJzVVlceqqomKVW53Ccv9eJYTY5QqIhq0PHJ7ofwbelEmGYSAGLOkIzZ
 Gs47si9iUXVqVgxl1IcEdnT4XjUQYzGRd/D8+pX51hT4LF/DKw3ZU1Mw==
X-Received: by 2002:a05:6830:640b:b0:862:e7cf:187b with SMTP id
 46e09a7af769-8631549114cmr38515196a34.7.1796160802814; 
 Tue, 01 Dec 2026 13:33:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8639242b7eesm11415237a34.24.2026.12.01.13.33.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 13:33:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 01 Dec 2026 14:32:45 -0700
Subject: [PATCH v3 04/11] fastboot: refuse boot and flash without a
 complete image
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-submit-lwip-fastboot-v1-v3-4-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a host sends boot or flash without completing a download, U-Boot
proper can acknowledge the boot or invoke a flash backend with no
complete image. A board boot command can also run after an interrupted
transfer has overwritten the shared download buffer.

Reject boot and flash without a complete image. Allow a board boot
command without a download only while no incomplete transfer could
have overwritten the buffer; retain that state when the transport
discards a transfer. Validate the requested size and incoming data
length before accepting bytes. The existing core reset invalidates the
earlier image when a new download begins.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/fastboot/fb_command.c | 57 +++++++++++++++++++++---------------
 test/dm/fastboot.c            | 68 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 102 insertions(+), 23 deletions(-)

diff --git a/drivers/fastboot/fb_command.c b/drivers/fastboot/fb_command.c
index 6685420fb56..a9d3df55442 100644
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
@@ -301,6 +303,15 @@ static void okay(char *cmd_parameter, char *response)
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
@@ -310,6 +321,9 @@ static void __maybe_unused boot_image(char *cmd_parameter, char *response)
 {
 	if (flashing_refuse_if_locked(response))
 		return;
+	if ((download_incomplete || !env_get("fastboot_bootcmd")) &&
+	    !require_download(response))
+		return;
 
 	fastboot_okay(NULL, response);
 }
@@ -341,31 +355,32 @@ void fastboot_download_reset(void)
  */
 static void download(char *cmd_parameter, char *response)
 {
-	char *tmp;
+	char *end;
+	ulong size;
 
 	fastboot_download_reset();
 	if (!cmd_parameter) {
 		fastboot_fail("Expected command parameter", response);
 		return;
 	}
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
+	download_incomplete = true;
+	fastboot_bytes_expected = size;
+	printf("Starting download of %u bytes\n", fastboot_bytes_expected);
+	fastboot_response("DATA", response, "%08x", fastboot_bytes_expected);
 }
 
 /**
@@ -408,9 +423,6 @@ static int fastboot_dot_line_width(void)
  * Copies image data from fastboot_data to fastboot_buf_addr. Writes to
  * response. fastboot_bytes_received is updated to indicate the number
  * of bytes that have been transferred.
- *
- * On completion sets image_size and ${filesize} to the total size of the
- * downloaded image.
  */
 void fastboot_data_download(const void *fastboot_data,
 			    unsigned int fastboot_data_len,
@@ -419,9 +431,7 @@ void fastboot_data_download(const void *fastboot_data,
 #define BYTES_PER_DOT	0x20000
 	u32 pre_dot_num, now_dot_num;
 
-	if (fastboot_data_len == 0 ||
-	    (fastboot_bytes_received + fastboot_data_len) >
-	    fastboot_bytes_expected) {
+	if (!fastboot_data_len || fastboot_data_len > fastboot_data_remaining()) {
 		fastboot_fail("Received invalid data length",
 			      response);
 		return;
@@ -458,8 +468,9 @@ void fastboot_data_complete(char *response)
 
 	/* Download complete. Respond with "OKAY" */
 	fastboot_okay(NULL, response);
-	printf("\ndownloading of %d bytes finished\n", fastboot_bytes_received);
+	printf("\ndownloading of %u bytes finished\n", fastboot_bytes_received);
 	image_size = fastboot_bytes_received;
+	download_incomplete = false;
 #if CONFIG_IS_ENABLED(ENV_SUPPORT)
 	env_set_hex("filesize", image_size);
 #endif
@@ -499,7 +510,7 @@ u32 fastboot_get_boot_image(void **buf)
  */
 static void __maybe_unused flash(char *cmd_parameter, char *response)
 {
-	if (flashing_refuse_if_locked(response))
+	if (flashing_refuse_if_locked(response) || !require_download(response))
 		return;
 
 	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
diff --git a/test/dm/fastboot.c b/test/dm/fastboot.c
index 5b51b6bf9dd..5978ad7a88a 100644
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
+	/* A rejected replacement also invalidates the old image. */
+	ut_assertok(check_command(uts, "download:00000005", "FAIL00000005"));
+	ut_assertok(check_command(uts, "boot", "FAILNo image downloaded"));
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

