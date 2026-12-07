Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6EA606A32F
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 18:14:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ea6wIqwK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yl9rchx/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1779E810D0;
	Mon,  7 Dec 2026 18:14:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cZ9SNQ_ej8Iu; Mon,  7 Dec 2026 18:14:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D9B4180F92
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796667291;
	b=hwqTCcc0Qd7vQ5NCuSFFIOzxhQzYzSxDk7kz1RAPLaQ4rmgmWiuZvDys0J6Pev2B0YEr
	 SYS8Jo/pbCMQY2cz/2v3ogMnz3zbmL2nHIGd48gUOsKSeHOVphVFUo5U/vEN0twJSvAZe
	 TsPSNKAJDq6yMZCZUISIXeQfY+6rf4ifCb8XAUFPIm3opb+TRtkr4TqKtjHT7B/XZzORR
	 q6xBny2SOJwGfnQ033Az1Jd5j1KKgAFEl2KUDoBHXk0mAI3BW9kr0dBeiazVrveBuKnSE
	 pCd/WYWFw9zgcLfVAI88AU7+ys40w/futKvPZLCivyl3hD7HmlmbYfuUtwxEcJfjQjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796667291;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=CslSRMvqwCP6UvTJiMpEylo3meN3HTTMzLnI2LQ9rSE=;
	b=jTKSSsk00+vbQTnQDEypX/WlYubweFWQvxccclhHKUqcbNyKVzhXhH9gFxJSfzNvAglE
	 yeZprT4FeFHR1gyxFV3aLrQxo3IlYp/QcUoyMLR7lcH5pk3IokEzumNeeuYpY71nT8Us6
	 ltOuTFzuIbRMmVOkWDTKjJvTLkCDZN0LQOXdz1SzV5waywVvtEvsozMrkxKuZzUM2DOBy
	 5qebD9UqFc7AiXwBb1JnXFlcxJx+X2rSwZUUfhgYYuIOQd4zbEgqjmkvTLrKnTqsH+ru7
	 X4nPiQjHQAwbA5A4YT4kL18z++uJ1F39O5iQiP2TMt6M1Mlg5BUGzNYKIj3iz01SkBQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796667291;
	bh=CslSRMvqwCP6UvTJiMpEylo3meN3HTTMzLnI2LQ9rSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ea6wIqwKrL25PfHe1ASrGdra0309JovmDSjXBnYbfOFg54xhRLDTzfqkhvpZSvvoP
	 AwAs+h9l8PQH05LETM1u77w+QUQTNZa/v/Syj+ysg9KAekpt36/40wyx9jkh36Wc4u
	 qR2U8gbHimDpl3qc4FUXUl4ZcHtPByRksRBoh9MBHTHqlpkMQGi1ld7UvkNvI6XSYw
	 s516ah/1KRBenquX+86ym3WVLwO6lNmACXF0TJy0bcI7v+vp1kDq9w5iBmITjpCzAj
	 k7g5DtHIAY4XZ5BPvmI8uuwZ860CXj55WWCtYnrEyFxZaPOtgxiKsVJhFSfqm0tJ91
	 686Y42iktMseA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D9B4180F92;
	Mon,  7 Dec 2026 18:14:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CE8D5B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BB99440778
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GOLW9HU5DMxA for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 18:14:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8ABF740741
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32a; helo=mail-ot1-x32a.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Yl9rchx/
Received: from mail-ot1-x32a.google.com (mail-ot1-x32a.google.com
 [IPv6:2607:f8b0:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8ABF740741
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 18:14:43 +0000 (UTC)
Received: by mail-ot1-x32a.google.com with SMTP id
 46e09a7af769-85a5455bd3cso1914796a34.3
 for <u-boot@lists.u-boot-project.org>; Mon, 07 Dec 2026 10:14:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796667283; x=1797272083;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CslSRMvqwCP6UvTJiMpEylo3meN3HTTMzLnI2LQ9rSE=;
 b=Yl9rchx/8Hlj7H95bCLIcb87bORxr2VTSvCb16AXVQ4x4sq/ecZmdl8A8eOGgckfXJ
 ceAQ6Hm/pTixzOotAvD78EylkmaV7z+raPGUcRz5UaXE6M6m/da1quDQvqxbEaZK3JA+
 9joSXwSqyzHPgt0YXt8l59OGR9TeBb29XPQqNTfRJBU5PH28pzmwefrcN+EgMxkOfqQ8
 kml1ofZGYBr1SmE6sSzM6KtfQXkfW2LCmApMS6qfLc8nVUkco45wc1mOfaBRwetHL+Bc
 krmQ2kW0Sc1nL2kk/rkdjl0k2klsTuijH41c4MdcV6D/jJjaZYDp+8/niSSa/LEQyEHc
 bW0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796667283; x=1797272083;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CslSRMvqwCP6UvTJiMpEylo3meN3HTTMzLnI2LQ9rSE=;
 b=z3o7sSigh8/VV9BE3TnYg1IYc1eNku+wNaDhSUzydMBlhmBadd8P1bVPDWYrkjoRTA
 25GJvZxNlzMk1WDPxxWhVjOT9Rr2cFK254INAiHOjI7zSsPS9pvDNthYZsbZRofnw/Wr
 RAw/zVDgPF747tLfJgyi9IStkfm2w01qLnOb+Y/rY7MzDxmrfjaoIJnlPm2naWgPXMWU
 BKan2O3hmAJNgVuQZo+JCMTnJAp/fIMNzcqfnd26O3MJM2V3gqQCbAYYAIuSHIkpmsrn
 IZRrDJHXPa/FEw4Fd+BAz6b9xC794KZJrlX9rpUWOrgz7FBhcEJ6yFPwEy9achh6BJVe
 ebUQ==
X-Gm-Message-State: APuU4Z9gADTb6Y6Y9IDuJYfJewrUbjz66O+RqeFG7sQb2dR5vd+34UJ/
 6dA2ePjnyttFtYiy4dDr4v7OpPNs8yOJAyZhGw0DJ1XrnCKw+JL4B7BK
X-Gm-Gg: AZFdTZfjziia6c21lu1DaSZG9zZoOODo/zPAK9QsWK5dcEkcJYBTnAfmVt1Bg3+bLoS
 a/Sy7+3TAd6TU3KuJzaKqkvRbnhzuFFlKby75wtXxTCryumeTkb6Lq2SVV9ucE2JPACIvJEnIWR
 D2W1eYUsuGxgVxuS47GqlXvseLdN4sqAZVD2QIsCK4SLE3DpRfkh9IwpAGgscXLqYtAHWt6wp6m
 xPMWDZnAz/Ww2NrZRMxM9y/ptTWfA/cY2RljHPPRpH56i2EI1GFo8hBE4YjLA/Y6BgVSh1cqoyP
 WC9RV0Anq3f4V/CIG9wk39+Bl8Brj1W64/ZG1iLXinz7hSUWILjSivphoV2CNcjZxBdOsIjcZab
 BVaJCWmwPbtQwYDLP/S8FgNcPSK6C4LbHRQy1G9jS/7DOFXR4+BrE/wfgdOYldq+6OEoGzk2NR+
 ybY46Un/47R9QyM8JBY7xvbhuQHzS8tTkhenq3NOSD/xNbo4XH204b+qbuwZpeCtnxsrXwNFqEy
 +AlpeORs4YqV0bvPoaaNOH7u53MasBzxVXjuQDKB9gXos7L9cnfpXRBpOnF31mZIAQUkEa29Ing
 yYF8kjfiKD9zgAGcMtqD14aiCmNs172bTsqLuRyy82LKpNNEc3v6g550B7ijV0SzAiRgf4KaV45
 +NQyX7kxzQUx3LBHhxWbTQHrYH8QZ8GUUAIsTaLO7fjskttcOozsj4GdobZhC/18bwTEhmTLIy6
 oqyHoGyXJBu5jEn9QPA25kb12YZRuRSWQuB3I/JoWu8fI0eGYt9zeUj4ruLhdWVNneCv64Ha49J
 ivV
X-Received: by 2002:a05:6830:2e13:b0:806:9a8d:4b9b with SMTP id
 46e09a7af769-863f89ae9eemr12257873a34.15.1796667282943; 
 Mon, 07 Dec 2026 10:14:42 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm11798774a34.2.2026.12.07.10.14.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 10:14:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 07 Dec 2026 11:14:10 -0700
Subject: [PATCH v4 04/11] fastboot: refuse boot and flash without a
 complete image
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-submit-lwip-fastboot-v1-v4-4-32df5fe57584@gmail.com>
References: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
In-Reply-To: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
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
earlier image when a new download begins. Share the completed-image
check with SPL boot and keep its existing failure response.

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/fastboot/fb_command.c | 61 +++++++++++++++++++++-----------------
 test/dm/fastboot.c            | 68 +++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 103 insertions(+), 26 deletions(-)

diff --git a/drivers/fastboot/fb_command.c b/drivers/fastboot/fb_command.c
index 6685420fb56..ddafe751eaa 100644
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
+	if (image_size && !fastboot_bytes_expected)
+		return true;
+
+	fastboot_fail("No complete image downloaded", response);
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
@@ -469,9 +480,7 @@ void fastboot_data_complete(char *response)
 
 static void __maybe_unused boot(char *cmd_parameter, char *response)
 {
-	if (!image_size || fastboot_bytes_expected)
-		fastboot_fail("No complete image downloaded", response);
-	else
+	if (require_download(response))
 		fastboot_okay(NULL, response);
 }
 
@@ -499,7 +508,7 @@ u32 fastboot_get_boot_image(void **buf)
  */
 static void __maybe_unused flash(char *cmd_parameter, char *response)
 {
-	if (flashing_refuse_if_locked(response))
+	if (flashing_refuse_if_locked(response) || !require_download(response))
 		return;
 
 	if (CONFIG_IS_ENABLED(FASTBOOT_FLASH_BLOCK))
diff --git a/test/dm/fastboot.c b/test/dm/fastboot.c
index 5b51b6bf9dd..a63ac6927bc 100644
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
+	ut_assertok(check_command(uts, "boot", "FAILNo complete image downloaded"));
+	ut_assertok(check_command(uts, "download:00000004", "DATA00000004"));
+	fastboot_data_download("1234", 4, response);
+	ut_asserteq_str("", response);
+	fastboot_data_complete(response);
+	ut_asserteq_str("OKAY", response);
+
+	/* A rejected replacement also invalidates the old image. */
+	ut_assertok(check_command(uts, "download:00000005", "FAIL00000005"));
+	ut_assertok(check_command(uts, "boot", "FAILNo complete image downloaded"));
+	ut_asserteq_mem("1234", buf, sizeof(buf));
+
+	/* A board boot command need not use the download buffer. */
+	fastboot_init(buf, sizeof(buf));
+	ut_assertok(env_set("fastboot_bootcmd", "setenv fastboot_boot_test ran"));
+	ut_assertok(check_command(uts, "boot", "OKAY"));
+	fastboot_handle_boot(FASTBOOT_COMMAND_BOOT, true);
+	ut_asserteq_str("ran", env_get("fastboot_boot_test"));
+	ut_assertok(env_set("fastboot_boot_test", NULL));
+	ut_assertok(check_command(uts, "flash:unused", "FAILNo complete image downloaded"));
+
+	ut_assertok(check_command(uts, "download:00000004", "DATA00000004"));
+	fastboot_data_download("ab", 2, response);
+	ut_asserteq_str("", response);
+	fastboot_data_complete(response);
+	ut_asserteq_str("FAILIncomplete download", response);
+	ut_assertok(check_command(uts, "flash:unused", "FAILNo complete image downloaded"));
+	ut_assertok(check_command(uts, "boot", "FAILNo complete image downloaded"));
+
+	/* Reopening the transport does not restore the overwritten bytes. */
+	fastboot_init(buf, sizeof(buf));
+	ut_assertok(check_command(uts, "boot", "FAILNo complete image downloaded"));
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
+	ut_assertok(check_command(uts, "boot", "FAILNo complete image downloaded"));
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

