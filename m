Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11B5606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MjLsQH+r;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SlN4/jRE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C2C7882329;
	Sat, 19 Dec 2026 14:11:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nybKuzHlrnWC; Sat, 19 Dec 2026 14:11:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EA48E8232E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689480;
	b=C7j6bNAN9HxQYA9oXoJtRcp4i7uUjOITsmdomMvohkXEX2+9K0VYV20sW4JJtaNZsxcL
	 Ii+xNeAnvCPczDjBey0/n6csgaLm7s5SWjDPeGOgdkMUvlqvIF75LqOrOdOcxGlCLrIci
	 O/kZtFyagHuL8Ma3fIYGyoyu82lcTPNRMt4PvI9yfavlsvJE9K3/rj0ozke3WdQrVSZx5
	 TuXsD4hA8Ccc++FxMgZvBt5x2YjgHlcj/75zdAb9UgVyAr/MkldEkugFpmyJiAkQkzFze
	 xb8FHd08VxHhxZjzN/HJi1d3WcHVBEH//z/eUb/nT4FzvF2deXs2LSrYQ6RQYQUwCIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689480;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=LsCo7RjUc6BilD07fdwjDikM7yNWdtd09asrHQ2gHco=;
	b=eZgSFxzhlMk7aRsuRJ0kmvyRDE0ATHVU+KgVIpuHZ2LDW8y6/DzVmiP7z4EZ+oGob0uj
	 nWGdKOKSAEP9sNK2Ibe58/iE1zceX08AHQM8+BHwqF+YpQl6SLrr2Kjl8RGrSK8D8bs7G
	 GFKkNGxotgUBpq5H13COOcRfPfyp7WM5k9oO3ElrLDMa+mqEK7BnLrny6Xh3+cURo7fTm
	 FCgwnoOGbkoYghJ0zEGM8ps3sWaJ2/D876SlujSY9QXVAD7droQwK0XJWpl3aFS142uT1
	 LYewPtUn0ezWsLkNVYCVQhTjaJ/mCRbRCbzvF3nHXtWz17hPLqzWFSWcWDY1Bk8/Jjw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689480;
	bh=LsCo7RjUc6BilD07fdwjDikM7yNWdtd09asrHQ2gHco=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=MjLsQH+rA7gZxldfFN1KqVOcvzbbmx1NEarYvogr8zuqLJvaFYHBkqJp3tH9s0DLE
	 1l1WbIRX9mSFwGv/GH+sol6tV5lexRm9Mdowc7uq2iYWy1O9hF5mlPhVS+c9QCVwVA
	 RhaDV+SOvlNiFHZCCRrb2ngQUiJ6sq4pOhA2DTu1PfUkLCFehF5NZmd+zEXFYzNr5i
	 OfwFM9KPUnw/ex93SyTbh8MgETupOXBjDsOSdn6LHRW4VWW4Uj+mDqbNGJMa2gZCBW
	 d4nXelmMSAKLLhS4tDG2P9FMuIPWuz3kolvw9kBOnphu5LkIL5yoIR/6PZJEu3IAAs
	 x3xrOcz2QLHDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EA48E8232E;
	Sat, 19 Dec 2026 14:11:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B745E4E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6D86240070
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sb0107XWxrfE for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 90C6D40063
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=SlN4/jRE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 90C6D40063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 01CF360D67;
 Sat, 19 Dec 2026 12:49:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id EA3031F000DC;
 Sat, 19 Dec 2026 12:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797684564;
 bh=LsCo7RjUc6BilD07fdwjDikM7yNWdtd09asrHQ2gHco=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=SlN4/jRExw9jJX6w7WVxQrrgDxsUsYTQf7vEI3l21eB3gSbghCdr35US4SbVWJZp0
 MmhhGsTvb8u5R06gHa0Po/TXZBmz+JDQUJKRpKkOnUumNEqSGCyGNnXyT9AO/4TeMs
 +3mmPQBJ8uwASzCyEVAr8Rpa3M/n5iCAxoEd8ihjwxX9jJDZpep2LTV72V4/OJiJYe
 nlwQZZ0uKDIQXxss/wuLKKIhPW5WmLsaTscEYSzBQiNjNTotxix5FmoaV15633bHiV
 8O2voLuhZ3WTsb72ptSLgQ43ywNLF0lWCeZYupb/QaLcxfSjMkvx2KqeLk157Ic/IN
 bclIitBcIJD9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 707B1558AC;
 Sat, 19 Dec 2026 12:49:23 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 13:49:07 +0100
Subject: [PATCH v2 3/4] test: dm: video: check the alpha byte of bitmaps
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-simplefb-a8r8g8b8-v2-3-6d209b8ae432@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797684561; l=4838;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=6YIuS4OwT4pa67bXcV/rg0OGtJ/nU8EG3dtRB0rRRYw=;
 b=EWiYrXjAGeDfQ2ZvBXERL5dmRWzLtGof5SlT3iURaOyk1q0kAyCcLrClU0gRlQNHcfkKwwf1X
 gXB6fJgzPGMDx9o5QOCxAFHnYV8wqvH9kWf7oA6MnerttVydcNpv3Wh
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

The existing bitmap tests only compare the size of the compressed
framebuffer and none of them draws a 32bpp bitmap.

Draw 8, 24 and 32bpp bitmaps on a 32bpp display and check the value of
each pixel, including the alpha byte.

Enable CONFIG_BMP_32BPP on sandbox so the 32bpp path is built.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 configs/sandbox_defconfig |   1 +
 test/dm/video.c           | 119 ++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 120 insertions(+)

diff --git a/configs/sandbox_defconfig b/configs/sandbox_defconfig
index 626daa3f624..ccd29077be5 100644
--- a/configs/sandbox_defconfig
+++ b/configs/sandbox_defconfig
@@ -387,6 +387,7 @@ CONFIG_OSD=y
 CONFIG_SANDBOX_OSD=y
 CONFIG_BMP_16BPP=y
 CONFIG_BMP_24BPP=y
+CONFIG_BMP_32BPP=y
 CONFIG_W1=y
 CONFIG_W1_GPIO=y
 CONFIG_W1_EEPROM=y
diff --git a/test/dm/video.c b/test/dm/video.c
index d657a661f23..50412425d08 100644
--- a/test/dm/video.c
+++ b/test/dm/video.c
@@ -580,6 +580,125 @@ static int dm_test_video_bmp32(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_video_bmp32, UTF_SCAN_PDATA | UTF_SCAN_FDT);
 
+#define ALPHA	((u32)CONFIG_VIDEO_ALPHA << 24)
+
+/* A 4x1 bitmap, where only an 8bpp one has a palette of one colour */
+#define BMP_COLOURS(bits)	((bits) == 8 ? 1 : 0)
+#define BMP_OFFSET(bits)	(54 + 4 * BMP_COLOURS(bits))
+#define BMP_DATA(bits)		(4 * (bits) / 8)
+#define BMP_SIZE(bits)		(BMP_OFFSET(bits) + BMP_DATA(bits))
+
+#define BMP_HEADER(bits)						\
+	'B', 'M',			/* signature */			\
+	BMP_SIZE(bits), 0, 0, 0,	/* file size */			\
+	0, 0, 0, 0,			/* reserved */			\
+	BMP_OFFSET(bits), 0, 0, 0,	/* data offset */		\
+	40, 0, 0, 0,			/* info header size */		\
+	4, 0, 0, 0,			/* width */			\
+	1, 0, 0, 0,			/* height */			\
+	1, 0,				/* planes */			\
+	(bits), 0,			/* bit count */			\
+	0, 0, 0, 0,			/* compression (BI_RGB) */	\
+	BMP_DATA(bits), 0, 0, 0,	/* image size */		\
+	0, 0, 0, 0,			/* x pixels per m */		\
+	0, 0, 0, 0,			/* y pixels per m */		\
+	BMP_COLOURS(bits), 0, 0, 0,	/* colours used */		\
+	0, 0, 0, 0			/* colours important */
+
+static const u8 alpha_bmp8[] = {
+	BMP_HEADER(8),
+	0x11, 0x22, 0x33, 0x00,		/* palette entry 0 */
+	0x00, 0x00, 0x00, 0x00,		/* pixel data */
+};
+
+static const u8 alpha_bmp24[] = {
+	BMP_HEADER(24),
+	0x11, 0x22, 0x33,		/* pixel 0 */
+	0x11, 0x22, 0x33,		/* pixel 1 */
+	0x11, 0x22, 0x33,		/* pixel 2 */
+	0x11, 0x22, 0x33,		/* pixel 3 */
+};
+
+static const u8 alpha_bmp32[] = {
+	BMP_HEADER(32),
+	0x11, 0x22, 0x33, 0x00,		/* pixel 0 */
+	0x11, 0x22, 0x33, 0x00,		/* pixel 1 */
+	0x11, 0x22, 0x33, 0x80,		/* pixel 2 */
+	0x11, 0x22, 0x33, 0x80,		/* pixel 3 */
+};
+
+/* Draw a bitmap on a 32bpp display and return the framebuffer */
+static int draw_bmp32(struct unit_test_state *uts, const u8 *bmp, int size,
+		      u32 **fbp)
+{
+	struct video_priv *priv;
+	struct udevice *dev;
+
+	ut_assertok(uclass_find_first_device(UCLASS_VIDEO, &dev));
+	ut_assertnonnull(dev);
+	ut_assertok(sandbox_sdl_set_bpp(dev, VIDEO_BPP32));
+	priv = dev_get_uclass_priv(dev);
+
+	memcpy(map_sysmem(0, size), bmp, size);
+	ut_assertok(video_bmp_display(dev, 0, 0, 0, false));
+	*fbp = priv->fb;
+
+	return 0;
+}
+
+/* Test the alpha byte when drawing an 8bpp bitmap */
+static int dm_test_video_bmp_alpha8(struct unit_test_state *uts)
+{
+	u32 *fb;
+	int x;
+
+	ut_assertok(draw_bmp32(uts, alpha_bmp8, sizeof(alpha_bmp8), &fb));
+	for (x = 0; x < 4; x++)
+		ut_asserteq(ALPHA | 0x332211, fb[x]);
+
+	return 0;
+}
+DM_TEST(dm_test_video_bmp_alpha8, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+/* Test the alpha byte when drawing a 24bpp bitmap */
+static int dm_test_video_bmp_alpha24(struct unit_test_state *uts)
+{
+	u32 *fb;
+	int x;
+
+	if (!IS_ENABLED(CONFIG_BMP_24BPP))
+		return -EAGAIN;
+
+	ut_assertok(draw_bmp32(uts, alpha_bmp24, sizeof(alpha_bmp24), &fb));
+	for (x = 0; x < 4; x++)
+		ut_asserteq(ALPHA | 0x332211, fb[x]);
+
+	return 0;
+}
+DM_TEST(dm_test_video_bmp_alpha24, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
+/* Test the alpha byte when drawing a 32bpp bitmap */
+static int dm_test_video_bmp_alpha32(struct unit_test_state *uts)
+{
+	u32 *fb, alpha;
+	int x;
+
+	if (!IS_ENABLED(CONFIG_BMP_32BPP))
+		return -EAGAIN;
+
+	ut_assertok(draw_bmp32(uts, alpha_bmp32, sizeof(alpha_bmp32), &fb));
+	for (x = 0; x < 4; x++) {
+		/* with 0, the alpha of the bitmap is kept */
+		alpha = ALPHA;
+		if (!CONFIG_VIDEO_ALPHA && x >= 2)
+			alpha = 0x80000000;
+		ut_asserteq(alpha | 0x332211, fb[x]);
+	}
+
+	return 0;
+}
+DM_TEST(dm_test_video_bmp_alpha32, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
 /* Test drawing a compressed bitmap file */
 static int dm_test_video_bmp_comp(struct unit_test_state *uts)
 {

-- 
2.56.1


