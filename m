Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38459606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rkT/Z4DT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CsRbOtAo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E68B240F8A;
	Sat, 19 Dec 2026 14:10:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TDdO2h5D6Hkj; Sat, 19 Dec 2026 14:10:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6720B40D6C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689458;
	b=j8MiOn3EaqRMQR4djWdiBa7rSaytZklva2x8eOZgSFjP/zG3l5evdlN3zhy749i1sr9A
	 wVH4R2O83kZ++j8pll3O6uuVMAwlm3uJD4mbaOxCKVIrdIJED1gA5TvRYuJuJJyfQVmB0
	 zt1jSoXyY4hGAbEjEeY6RatraP5mU1KdwYuxy3NoBqbxdCEoS7rTrZBKR1NGfFZhDJql2
	 9DfIcKfRcaKdGVZx7G0kEPOY5H7PzN3Tc2QDqxF+q9CQZwPqWNlyY+59rJ9A6txCNdkAQ
	 VJGHruRjiAvg7XrgTdU/lVPmjYNZrzG5aQnUrRVmw7+NF+lo3J74UKkd3buW0PgXcjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689458;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=kdLjAWExHS6wW76qUj9OJ7aq59GYDtg9UlQyx/S2RY8=;
	b=DbgoIze0zJNY9Nud2t+9VG0gVOlzOSE9LZXmunSDyNGke6JKHWBUPCFQ5C5vbAkTyC7x
	 XHALnWZFYuy0G8sjhFEztqP3CIQo2AsVaXP4C4Q1wuuUu4ffp4TpuunPdF5AHCLaov2Dv
	 o6uRBhg2UoO9pGW4pJbjqj1KgPg6Al3gMAmHy1EaD8kEgqBppsUGClmOLEp/BAkl3DKAD
	 /w46HaB7Ic+ohA9Z34YOE4hTRE+oehuKK16x0a/w5vk6Xx2e10IpZ3NZ5ZntU/fwfCCuk
	 5SPe4AabIQNJovfKiby/xOmfaRKXgKvDwe4YSFXfZ9guwAKF6CdrB/C3C+yeu522shQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689458;
	bh=kdLjAWExHS6wW76qUj9OJ7aq59GYDtg9UlQyx/S2RY8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=rkT/Z4DTuKJds4vYJUBFhSQ8fTIOVs70nnPJizMhKejQx7h4IU1Xvi7KoDTxnE5uy
	 fghSnjVRadtDrrOuXh6tKE0CHuDK9WKQG90Zenh+F9YYU7DaSs+5k82oh3610T8QtQ
	 hFPVXZdCShXXO4VSLPQVOcO/aP11BPEM8XdoL6A0gVqVCsW5LV4K1Wcf6h0/hy07QS
	 /UmbNLo3U/15xYX+ihchKk1MC4j0QeXFQfdfGvggiJkJtLKGZp40Hsp3TNxvrzY167
	 jofDJlQoxUhj8sJMc3/HS7AXpTXvUDjkOZsv918yNGx1b6dX73bugQ5k/hsaoPjyed
	 RBhKhWQW6jI7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6720B40D6C;
	Sat, 19 Dec 2026 14:10:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AA5F0349B
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9B5ED6067A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MgX0kbWhDPaU for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E653960675
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=CsRbOtAo
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E653960675
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B9BD940923;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2B6B21F000DB;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674371;
 bh=kdLjAWExHS6wW76qUj9OJ7aq59GYDtg9UlQyx/S2RY8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=CsRbOtAoDR1hock5PS76R43d5gDHHXLLRZ3+jLPL4Y4U3EfxaJ06nyTdAcx5f2snu
 pkLznZ0Gx0VFsJf9xk+CEgpCVyzMis89NP7Jad9IEbIjVj3XKp/FijJos9+DoK+Rvn
 WLR5+twI4EvjEUc+qbULQ8EzCmIl3k20/Sfl21Y/Cb9AUptsvmdt3NCoAIH2wAZwBq
 6qVpr17+G7Hfp6cfDX0KQxl4vb3cCkFdFHwdw6x6JJgKNZsXAuojqJ77z5Qu6HMvux
 iVLThKAV/Pmevm+VU3LyXbEjrCzPN6a90Vk8hQ7ps7CqRJeyC4FhWF8iqoHpVRybwn
 eA6vi01l2yFGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B0DC3557E9;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:33 +0100
Subject: [PATCH v3 15/19] test: expo: Test setting the background colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-15-c48543035f45@protonmail.com>
References: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
In-Reply-To: <20261219-b4-expo-colours-v3-0-c48543035f45@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=2470;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=Qi/ud/PBgknfypCyHlhV1CIQpf8RFmq5ilJutq+y6sc=;
 b=sSsYJFuq5OrvpVms65sfhh0Kred/VBZgyX7k1DRjtH/IlOEER6IvVf/KMN876MUg9W0XXwIWT
 jmWPbBmkv35D/p75KWbD59CaRLhFcSYkP6KNY93/o5ezOmsb26JiAfm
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

Add expo_bg_rgb() to check that expo_set_bg_rgb() records the colour and
that rendering leaves the video device's own background colour as it was.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 test/boot/expo.c | 54 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/test/boot/expo.c b/test/boot/expo.c
index 48284742b08..faaae178970 100644
--- a/test/boot/expo.c
+++ b/test/boot/expo.c
@@ -1278,3 +1278,57 @@ static int expo_highlight_rgb(struct unit_test_state *uts)
 	return 0;
 }
 BOOTSTD_TEST(expo_highlight_rgb, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);
+
+/* Test setting the background colour */
+static int expo_bg_rgb(struct unit_test_state *uts)
+{
+	struct video_priv *vid_priv;
+	struct scene *scn;
+	struct udevice *dev;
+	struct expo *exp;
+	ulong start_mem;
+	u32 old_bg, def_bg;
+
+	ut_assertok(uclass_first_device_err(UCLASS_VIDEO, &dev));
+	vid_priv = dev_get_uclass_priv(dev);
+	old_bg = vid_priv->colour_bg;
+	start_mem = ut_check_free();
+
+	ut_assertok(expo_new(EXPO_NAME, NULL, &exp));
+	ut_assert(scene_new(exp, SCENE_NAME1, SCENE1, &scn) > 0);
+	ut_assertok(expo_set_display(exp, dev));
+	ut_assertok(expo_set_scene_id(exp, SCENE1));
+
+	/* a text object is drawn on the background as well */
+	ut_assert(scene_txt_str(scn, "text", OBJ_TEXT, STR_TEXT, "my string",
+				NULL) > 0);
+	ut_assertok(scene_obj_set_pos(scn, OBJ_TEXT, 50, 50));
+
+	/* by default the display is cleared to black or white */
+	ut_assert(!exp->has_bg_rgb);
+	ut_assertok(expo_render(exp));
+	def_bg = get_pixel(vid_priv, 0, 0);
+	ut_asserteq(old_bg, def_bg);
+	ut_asserteq(old_bg, vid_priv->colour_bg);
+
+	/* with a colour set the whole display is cleared to it */
+	expo_set_bg_rgb(exp, 0x0d1117);
+	ut_assert(exp->has_bg_rgb);
+	ut_asserteq(0x0d1117, exp->bg_rgb);
+	ut_assertok(expo_render(exp));
+	ut_assert(def_bg != get_pixel(vid_priv, 0, 0));
+	ut_asserteq(video_rgb_to_colour(vid_priv, 0x0d1117),
+		    get_pixel(vid_priv, 0, 0));
+	ut_asserteq(get_pixel(vid_priv, 0, 0),
+		    get_pixel(vid_priv, vid_priv->xsize - 1,
+			      vid_priv->ysize - 1));
+
+	/* rendering leaves the video device's own colour as it was */
+	ut_asserteq(old_bg, vid_priv->colour_bg);
+
+	expo_destroy(exp);
+	ut_assertok(ut_check_delta(start_mem));
+
+	return 0;
+}
+BOOTSTD_TEST(expo_bg_rgb, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);

-- 
2.56.1


