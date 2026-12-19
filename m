Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6F2E606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AVKNJZBi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QJ/qGbum
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9522260663;
	Sat, 19 Dec 2026 14:11:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DNL9vHFz6rTV; Sat, 19 Dec 2026 14:11:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D5AB8606A5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689474;
	b=MhDu9kc637uFi+cRp6Tuxcasmu+P2gv7/KCcwGkclcfuY1IoKDAk0UDOGDndMJ4WAi9P
	 ThPAHRFO8QCNci7d/pd7ZypfcFJOIGv13twAl75T2PWeXg/klY+Z7h3aHF1RuJ04QoezG
	 r3SAC4vvj6v//D/3A2rV95z3wHr8klYU1EcyP+HtYxbXn6BdF+dzsY6b+3C0UhC5KTlad
	 LuvGplAaCEEXBw4o97xoUXXjURHbqSr8Z742RhTIeGJBTnp3ktPscj3vbVeePKkOYjiQY
	 HYL76DW8uDsFOHUSnaSA+Vo+aNq/X4UZ+1prhMXOVFY3UGglFf6ZxOsRlOnuiUZ050g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689474;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=lvzqKjK9sRxr2LU70eX0Yx7R1oBkN7cLdMO06Dcv8MQ=;
	b=rAdjgmUrbOBLyn/YRxGvzwYpR5MIq3oVRb59I8HO0DKi9JNQ2UhvWxlkGX3RQuGhEM7H
	 kZ/nJqia2wm1oN2V5u1iW+DIsXqQ9U/dTMOtYqqC8tAo5y7qFR6Fv2X3amS/jPygQJql/
	 ss51xG5Edo9SWJ7jnZteXhjZVdZNQ8F10zQDt4bqZTUynXE2UWSVKJGwO/XOxAFUbX9Xg
	 sz/Mb0Uk+I9n0IkMZ/PH9juf55LH0fs+0AcDOIrysTcTgho3MjFkOyoAzGvndNzIfE50e
	 M4hFUBMEg4KBIPF/ZsZdZQt5wGqEgtYpPUhSwiJ/zqwRFsY/V84qpri9HVPFSXsUgjA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689474;
	bh=lvzqKjK9sRxr2LU70eX0Yx7R1oBkN7cLdMO06Dcv8MQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=AVKNJZBiaCqtP1S8pv/abxhJ+0B+DeepudUQF7Y8bQ4X24F80jgIvMCAjqRsaxaqK
	 8oqd5ThYndpscX5wpXGTj/3LXEX9pv/BakpydkkCQ6fnmqfRGVe5eOVMRhNcLv2skm
	 9aSsbjqZL2sZ39I6cy0d7pX7NpwV/t1ehMHIp8QIvpvAmw7yt+ELZ8TS+3vdoRpifp
	 O8RiTmdJHmVAANgSTL1l9dvfEcXWuYTYC842WgvDRyqXDqvKnBkunxrH7otUnqMwH5
	 tdw6M4E9/8B7tYCbku23jONJJkR8ls0WXd3wAQ+jBXzBZqfxO223ITWdCBUiFOV3e2
	 1ykva+K5OB49A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5AB8606A5;
	Sat, 19 Dec 2026 14:11:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 95EFDD3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 874754009C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xstCwztEwzAI for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 12:49:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CA02A40063
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=QJ/qGbum
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CA02A40063
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 12:49:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3788443E2B;
 Sat, 19 Dec 2026 12:49:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2E0701F000D9;
 Sat, 19 Dec 2026 12:49:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797684565;
 bh=lvzqKjK9sRxr2LU70eX0Yx7R1oBkN7cLdMO06Dcv8MQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=QJ/qGbumj6tmidYCNV5LZDVUQbFPgrJg6nVAMFUsflt1SlImaBVj3O3jOABNPb/vs
 Ns6ARBVs4eNmyR1sdDCfzSZIX77PnqOYNjQ8uSnudOy9H1ugiMAk2VD/zFXvFt+8Pd
 eInNXP7hwO/Y83/hb76Kcu2pGOCV9mre3wHzHrWv5yH5hS7o7AsHtVnQFy3Y6YoUT5
 zDpa6qPPzZIIb1xwS2zTBhjp6flGxI9L4qiL/yrIu4/5iizjzS2eOQqBY3oSJfIb/E
 knmXplc/Va+FEamjPq+kp3gkazs9xIAsbZZ1m3LO8vdhNl041zD/B95eQ6fvbA/n/j
 7G2/6oa2UgqWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id A8979558B0;
 Sat, 19 Dec 2026 12:49:23 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 13:49:08 +0100
Subject: [PATCH v2 4/4] test: dm: video: check TrueType text on a 32bpp display
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-simplefb-a8r8g8b8-v2-4-6d209b8ae432@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797684561; l=1965;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=tPI4wggM3Ph6M3W3DZlwxsFFTEk3oeWtKeFwn2MGESY=;
 b=bEczurI5JHhux+i2vTnae/TF90MRSwwaOwy9sWL7QtVoF1iXOz1rJMF7DGnj7F7gnvL6al90d
 OT8qwAM97Y5ARDeqPFyP1f7jIvDuoerpM3SRmPIzhUSTDLBWxPvTTAb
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

Draw text in both polarities and check that it is visible and that every
pixel has the configured alpha byte.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 test/dm/video.c | 41 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/test/dm/video.c b/test/dm/video.c
index 50412425d08..7d09661c484 100644
--- a/test/dm/video.c
+++ b/test/dm/video.c
@@ -773,6 +773,47 @@ static int dm_test_video_truetype(struct unit_test_state *uts)
 }
 DM_TEST(dm_test_video_truetype, UTF_SCAN_PDATA | UTF_SCAN_FDT);
 
+/* Test TrueType text on a 32bpp display, both dark-on-light and the reverse */
+static int dm_test_video_truetype_32(struct unit_test_state *uts)
+{
+	struct udevice *dev, *con;
+	struct video_priv *priv;
+	u32 fg, bg, *fb;
+	int i, pass;
+
+	ut_assertok(uclass_find_first_device(UCLASS_VIDEO, &dev));
+	ut_assertnonnull(dev);
+	ut_assertok(sandbox_sdl_set_bpp(dev, VIDEO_BPP32));
+	ut_assertok(uclass_get_device(UCLASS_VIDEO_CONSOLE, 0, &con));
+	priv = dev_get_uclass_priv(dev);
+	fb = priv->fb;
+	fg = priv->colour_fg;
+	bg = priv->colour_bg;
+
+	for (pass = 0; pass < 2; pass++) {
+		int num_fg = 0, num_bg = 0, num_alpha = 0;
+		int count = priv->xsize * priv->ysize;
+
+		priv->colour_fg = pass ? bg : fg;
+		priv->colour_bg = pass ? fg : bg;
+		ut_assertok(video_clear(dev));
+		vidconsole_set_cursor_pos(con, 0, 0);
+		vidconsole_put_string(con, "Hello");
+
+		for (i = 0; i < count; i++) {
+			num_fg += fb[i] == priv->colour_fg;
+			num_bg += fb[i] == priv->colour_bg;
+			num_alpha += (fb[i] & 0xff000000) == ALPHA;
+		}
+		ut_assert(num_fg > 0);
+		ut_assert(num_bg > count * 9 / 10);
+		ut_asserteq(count, num_alpha);
+	}
+
+	return 0;
+}
+DM_TEST(dm_test_video_truetype_32, UTF_SCAN_PDATA | UTF_SCAN_FDT);
+
 /* Test scrolling TrueType console */
 static int dm_test_video_truetype_scroll(struct unit_test_state *uts)
 {

-- 
2.56.1


