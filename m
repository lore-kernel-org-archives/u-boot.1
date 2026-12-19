Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4A9606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KGktp7rw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LI4R9kmN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A4D5740EE6;
	Sat, 19 Dec 2026 14:11:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v1ay15Xk_G3o; Sat, 19 Dec 2026 14:11:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E50AE410FA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689477;
	b=JGORGPh77Xyd00zihbGY3EIcsJO02WUD9awTVyBQTIk6To8s+USSFdz0jpr0tFaTJK9z
	 mvVkujZ/J01i7Th7SMWhCejoGbVpG4lxspXU1YnjDWypcfSO2yoLqt/smcjlTxHH85Yz+
	 xwAhZVr1xu7xLRy4xKeOHQ34auUrWxhbFY71RPw3MQ21zWCzsKBJVXaD2PcnGqj+TtOFj
	 9UBJTr87GYgjDZIxRWFstEGEfzZaCBoahg1cuXqqFO0LfESJoi2KEBJZk45xU922z2p9/
	 uMiMh+54EJ/BV/OPl5uH8nA3XeG+etk4s8nBaDYPnFvCXVyzCUfrpmHN7lDKO0206YQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689477;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Fg5yeoYthUFWmgO+9Sz8TA69hpcbubCL6hel7qifUMg=;
	b=jfIKea2kuQCvzOFOy5T2FOzVb8AAxTJ1GMQA/lr8I6EYJhRu9QVRFR0Hf/7Pdm3ukj7O
	 ++vQjUXCExmKPdDkhbhil4YNPSOWeXL70KsejVN5IUeOD3AaQVoLEk/kws9f2S3ObZmOL
	 pEnBSv2Ljm67a1nJVaqbAG+7CKQTk5focYdMdIB7tSTosjvx79caIvZi549l61tZWw+Cy
	 HEvlUfgPVxB2tRc2geBjkgI9P9fJunsdtGp1UNziDDQaNvcRVO41grCTE3XJyR9QQs3Vl
	 a0kxOYcoVb51cbNtWqW2upkYbCln9sFI0/VRFaRCU2BiwIpnyJQxPL6DAw24PYcNSaQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689477;
	bh=Fg5yeoYthUFWmgO+9Sz8TA69hpcbubCL6hel7qifUMg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=KGktp7rw8AcRhuK3klz0l0GbVllYOxw6QMK+Oz2iN8vnIRLCnPlZif6B6JzpLkoaF
	 yn90TOOOCy2TIux8UY9oUjnLst0D3YVL7IGWZYkLOGdjkOpFLNlXHED4COhPm7b+Pt
	 0MfxRvh/I2N/p9f/o8K4M2vyr+GJ9Wa0sgW5JNuz6XHIw100/kL24g8oqv9ssRTkGo
	 D+h0QL3Z+UylVs2ATX21IOlqhDKnv/vIu/YSNCFkU5oMM4ZI+Ko0S5I6zBR92b27Fa
	 ryiaMsCCOyPR1YNnVIuTU4Jl/V/PMLtSjnkwQxhjHv9kXR3iMAArsLGk3wxSmPDD90
	 nENQnjdaPmy+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E50AE410FA;
	Sat, 19 Dec 2026 14:11:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CA961364
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BBBD840068
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rt8C2gyga1g6 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1828E40070
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=LI4R9kmN
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1828E40070
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 301A345056;
 Sat, 19 Dec 2026 12:49:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 743ED1F000DA;
 Sat, 19 Dec 2026 12:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797684564;
 bh=Fg5yeoYthUFWmgO+9Sz8TA69hpcbubCL6hel7qifUMg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=LI4R9kmN8l7wackNwGjv/ZZhDmSo84MI3K3JW+S+dHA+3jZ9ZEzU6kTasrwvkHCrE
 qaElUMCFVgZ5elOmt6r5Lpj9K2MSZ5FpxFq2Sg07IjJBqZeNInQ6bgO13jfTsF+KCc
 ob+uFaxIiL5tFaYFYv5VOtwi7rl2lgZzpsQ92v35RDMPkprdujsRtRay/H00rR5ZUB
 NfP44ilgIVLhelxkrnWtFHHFgjx1lXM2yknAuK6q5KV9/UsBse3dfA+InTrDU6GEl+
 PLNLDYYJTeGNZP6C2iIqShG2LfHPXo8M7QZHy+8gC9N2aXHz7LhI/s9fAcIkRhh5km
 7o/uDhELM4HCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 014085589D;
 Sat, 19 Dec 2026 12:49:23 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 13:49:05 +0100
Subject: [PATCH v2 1/4] video: truetype: ignore the alpha byte of 32-bit
 colours
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-simplefb-a8r8g8b8-v2-1-6d209b8ae432@protonmail.com>
References: <20261219-b4-simplefb-a8r8g8b8-v2-0-6d209b8ae432@protonmail.com>
In-Reply-To: <20261219-b4-simplefb-a8r8g8b8-v2-0-6d209b8ae432@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Tom Rini <trini@konsulko.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Aelin Reidel <aelin@mainlining.org>, Luca Weiss <luca.weiss@fairphone.com>, 
 Simon Glass <sjg@chromium.org>, Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>, 
 Petr Pavlata <petr@acrux.cz>, Petr Hodina <petr.hodina@protonmail.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Daniel Golle <daniel@makrotopia.org>, 
 Casey Connolly <casey.connolly@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797684561; l=3141;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=2S9bSr3bC9DUay5+wO7/0XTOEr50xbKHRoK4IUSheMw=;
 b=FhZ6/sG+Q/p8LjYNeTEIxFxAvxYOSBYt4gEe2WPYfGKiE0MAGIaE1haaep/Rrfw43onryQyXp
 XPu4ZQvQXD2BhcysoxsL51WFd0ZtNmkrX00q5B4/hllXx2ZRy+v7C3b
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 19 Dec 2026 14:10:38 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

The TrueType console treats any non-zero colour as not black.

Ignore the alpha byte when checking the colour and keep it when drawing
dark text.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 drivers/video/console_truetype.c | 32 ++++++++++++++++++++++++++------
 1 file changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/video/console_truetype.c b/drivers/video/console_truetype.c
index b9b6f394fbc..9614a373844 100644
--- a/drivers/video/console_truetype.c
+++ b/drivers/video/console_truetype.c
@@ -270,6 +270,24 @@ static int console_truetype_move_rows(struct udevice *dev, uint rowdst,
 	return 0;
 }
 
+/* Get the alpha byte of a 32-bit pixel or 0 if the format has none */
+static u32 alpha_mask(struct video_priv *priv)
+{
+	if (priv->format == VIDEO_RGBA8888 || priv->format == VIDEO_X2R10G10B10)
+		return 0;
+
+	return 0xff000000;
+}
+
+/* Check for a colour other than black ignoring any alpha byte */
+static bool colour_is_set(struct video_priv *priv, u32 colour)
+{
+	if (priv->bpix == VIDEO_BPP32)
+		colour &= ~alpha_mask(priv);
+
+	return colour;
+}
+
 static int console_truetype_putc_xy(struct udevice *dev, uint x, uint y,
 				    int cp)
 {
@@ -397,6 +415,7 @@ static int console_truetype_putc_xy(struct udevice *dev, uint x, uint y,
 		}
 		case VIDEO_BPP32: {
 			u32 *dst = (u32 *)line + xoff;
+			u32 alpha = alpha_mask(vid_priv);
 			int i;
 
 			if (IS_ENABLED(CONFIG_VIDEO_BPP32)) {
@@ -404,16 +423,16 @@ static int console_truetype_putc_xy(struct udevice *dev, uint x, uint y,
 					int val = *bits;
 					int out;
 
-					if (vid_priv->colour_bg)
+					if (colour_is_set(vid_priv, vid_priv->colour_bg))
 						val = 255 - val;
 					if (vid_priv->format == VIDEO_X2R10G10B10)
 						out = val << 2 | val << 12 | val << 22;
 					else
 						out = val | val << 8 | val << 16;
-					if (vid_priv->colour_fg)
+					if (colour_is_set(vid_priv, vid_priv->colour_fg))
 						*dst++ |= out;
 					else
-						*dst++ &= out;
+						*dst++ &= out | alpha;
 					bits++;
 				}
 				end = dst;
@@ -953,7 +972,7 @@ static int truetype_set_cursor_visible(struct udevice *dev, bool visible,
 	height = met->font_size;
 	xoff = 0;
 
-	val = vid_priv->colour_bg ? 0 : 255;
+	val = colour_is_set(vid_priv, vid_priv->colour_bg) ? 0 : 255;
 	width = VIDCONSOLE_CURSOR_WIDTH;
 
 	/* Figure out where to write the cursor in the frame buffer */
@@ -997,6 +1016,7 @@ static int truetype_set_cursor_visible(struct udevice *dev, bool visible,
 		}
 		case VIDEO_BPP32: {
 			u32 *dst = (u32 *)line + xoff;
+			u32 alpha = alpha_mask(vid_priv);
 			int i;
 
 			if (IS_ENABLED(CONFIG_VIDEO_BPP32)) {
@@ -1007,10 +1027,10 @@ static int truetype_set_cursor_visible(struct udevice *dev, bool visible,
 						out = val << 2 | val << 12 | val << 22;
 					else
 						out = val | val << 8 | val << 16;
-					if (vid_priv->colour_fg)
+					if (colour_is_set(vid_priv, vid_priv->colour_fg))
 						*dst++ |= out;
 					else
-						*dst++ &= out;
+						*dst++ &= out | alpha;
 				}
 			}
 			break;

-- 
2.56.1


