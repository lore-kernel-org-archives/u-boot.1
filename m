Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE43C606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 13:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=FkeuFPU2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ehudtx/9
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AB9D160BE7;
	Tue, 15 Dec 2026 13:19:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M7E3hgD7AUGr; Tue, 15 Dec 2026 13:19:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E650D60BAA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340793;
	b=gIATc+IdEcvlX4yaFuUfm8mbjCnejw6mRI6nhNqba/iFAFwjjHAyxbVDSnRrECLZP/0f
	 UqK6sCo5qLwl0lOASVfqheRAK+CcGgr4hfht1/kM7IbPopicBq4iRzfbXo/i/v5faIx+R
	 NsVK8J23Tw9D/D0u6I3JvLiQP5Kicn93TeEC1l8cvgcFx0keq28JpkUaHtslUKAfWAgVH
	 PYWSDCzHDNrQPISJ5+qXey6v7gQmhb0fVheBCzDSH4FJWmLeKoli+WEovSYehkPxoXX7w
	 WmDMnmWhMc0+PX7x8INV2U+KtL6z5wL+xsX8C9i1CmOElK4AGDUKoymcoALplti0xgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340793;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=D+qgfOFiqKqpptqwYw/sp/34RWovWw0JaNsVlRqi9pA=;
	b=WA0wxAOdTToG8xux8v9jVnmt/sKm6+rx4tqRjETMdN0pIUpNn0kNzGwFZmKcPTqpu7Z1
	 NSSissLNgE630VzLfbUMTiuc8HUs8ijfMddwpNwAmSKs2FdgJEa2QxG54slDcn9iuXpck
	 q4idijOYqlFSrh44yy4Z+h8F0sxFns181YhKxDprM+9FAO/FrOb7UPJb7wGUVgynm9Ocn
	 vOMUVItR8IdD5BrhEJydkz++YGhWFYS7PN2pTClYf/LI9ez97yMlm+wOmpCzRN0vIV1j9
	 FJkCeC9GHnD5SRCMjGBmzWw92WH+KaHB/NIcTW0NT4T2x4cJdzNfj6tEiV86OrfqRzQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797340793;
	bh=D+qgfOFiqKqpptqwYw/sp/34RWovWw0JaNsVlRqi9pA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=FkeuFPU27CO/6W4Hy0M/oQV1Y6in9bC+LfOR1is3FYIxhGklXUFEyVqein7IaI+kM
	 0aPs4Py06YS0u0BVVZIFwNdBjVJfXsdM/kY2Q2d717+x73shsefXvniX/zluWCXsth
	 ZSAjppDjkykjVA+/6rfSnjHM3je1FLA9IumEVQc3/vzX4PgYiY93JDq+d5jGy9awD8
	 GRXE76qBbqQsbsjsgyEZdW6zb+DXz6VC0+Is98uJ45iI+3tguawKFlijwf4TVKQpFr
	 B5RZmpEWJJuFvbQKoLJzSWNG+yBs+p65JXLA23FKzG8r1lxQPtmlTYva55pNuEVFko
	 R+cL+MZSyzu6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E650D60BAA;
	Tue, 15 Dec 2026 13:19:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0BB584AB
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0603640AD0
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8NRC9k4EcemC for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3BE1C40AC1
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=Ehudtx/9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3BE1C40AC1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7DACA40427;
 Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E38EA1F01569;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797340624;
 bh=D+qgfOFiqKqpptqwYw/sp/34RWovWw0JaNsVlRqi9pA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Ehudtx/9Z72h1Kzy8UeCBpIpEG7g9sgxNzJ5y9B0kzVNKimyZAN2swNRK1QLSnDZh
 JqkRaL7RnEKE2DVcE4jxXRe9LNThXF3yqE3LdaEcqXC2rq4rCRXymmetUt3RJv+S3m
 qQ98O78WOzwbf7Pmjq5YL6ppQCV7F4lCQGDAjW07VlTNGG5kWHt5/aDabIxvRbJhCJ
 E1VxLR33V7knkVAEliezvGANGoURdOG2v0tURxI9Cp7FNLHzMtvZ5zMf1ACwOD2oJV
 iE4/4QkYmI3mL1w1eLeEq8nC5LJ4nBKDMLDnDwcOzguJW4oNFIP40zcEOj7krFhy/J
 M9Ogkx3pYpq2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4028854186;
 Tue, 15 Dec 2026 13:17:02 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 14:16:32 +0100
Subject: [PATCH v2 09/18] test: expo: Test a text object with an RGB colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-b4-expo-colours-v2-9-1e92e78a87d6@protonmail.com>
References: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
In-Reply-To: <20261215-b4-expo-colours-v2-0-1e92e78a87d6@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Simon Glass <sjg@chromium.org>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 Alexander Martinz <amartinz@shiftphones.com>, 
 =?utf-8?q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 Petr Pavlata <petr@acrux.cz>, David Heidelberg <david@ixit.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797340619; l=2917;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=5OfAYfU90bcTAGZQccdeDT90mvJS8kWbel/2tjceSEw=;
 b=pL9ipnz2Qqu4em9oc9ZREvvD24ISs3pt1vT4rioeIlTe+dI7/isfm2TAorNAAyKohIT+zh204
 I7H7GDOEHMqB0alvJ6E0CmlrSHLBFw02SXuiHKPVRcjNsyWM2ccATB6
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Tue, 15 Dec 2026 13:19:13 +0000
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Petr Hodina <petr.hodina@protonmail.com>

Add expo_txt_rgb() to check that scene_txt_set_rgb() records the colour on
a text object.

Check it returns -ENOENT for an unknown ID and that rendering leaves the
video device's own foreground colour as it was.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 test/boot/expo.c | 61 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/test/boot/expo.c b/test/boot/expo.c
index 7b7fff9958e..a895a22b97f 100644
--- a/test/boot/expo.c
+++ b/test/boot/expo.c
@@ -1084,3 +1084,64 @@ static int expo_txt_colour(struct unit_test_state *uts)
 	return 0;
 }
 BOOTSTD_TEST(expo_txt_colour, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);
+
+/* Test giving a text object an RGB colour */
+static int expo_txt_rgb(struct unit_test_state *uts)
+{
+	struct video_priv *vid_priv;
+	struct scene_obj_txt *txt;
+	struct scene *scn;
+	struct udevice *dev;
+	struct expo *exp;
+	int default_size;
+	u32 old_fg;
+
+	ut_assertok(uclass_first_device_err(UCLASS_VIDEO, &dev));
+	vid_priv = dev_get_uclass_priv(dev);
+	old_fg = vid_priv->colour_fg;
+
+	ut_assertok(expo_new(EXPO_NAME, NULL, &exp));
+	ut_assert(scene_new(exp, SCENE_NAME1, SCENE1, &scn) > 0);
+	ut_assertok(expo_set_display(exp, dev));
+
+	ut_assert(scene_txt_str(scn, "text", OBJ_TEXT, STR_TEXT, "my string",
+				&txt) > 0);
+	ut_assertok(scene_obj_set_pos(scn, OBJ_TEXT, 50, 50));
+	ut_assertok(expo_set_scene_id(exp, SCENE1));
+
+	ut_assertok(expo_render(exp));
+	default_size = video_compress_fb(uts, dev, false);
+
+	/*
+	 * The TrueType console used by sandbox only does black and white
+	 * so check that the text no longer renders as it did before.
+	 */
+	ut_assertok(scene_txt_set_rgb(scn, OBJ_TEXT, 0xc9d1d9));
+	ut_asserteq(SCENECOL_RGB, txt->gen.colour_type);
+	ut_asserteq(0xc9d1d9, txt->gen.colour);
+	ut_assertok(expo_render(exp));
+	ut_assert(default_size != video_compress_fb(uts, dev, false));
+
+	/* the video device's own colour is left as it was */
+	ut_asserteq(old_fg, vid_priv->colour_fg);
+
+	/* setting a console colour replaces it and vice versa */
+	ut_assertok(scene_txt_set_colour(scn, OBJ_TEXT, VID_BLACK));
+	ut_asserteq(SCENECOL_INDEX, txt->gen.colour_type);
+	ut_assertok(expo_render(exp));
+	ut_asserteq(default_size, video_compress_fb(uts, dev, false));
+	ut_assertok(scene_txt_set_rgb(scn, OBJ_TEXT, 0x000000));
+	ut_asserteq(SCENECOL_RGB, txt->gen.colour_type);
+	ut_assertok(expo_render(exp));
+	ut_asserteq(default_size, video_compress_fb(uts, dev, false));
+
+	/* only text objects have a colour */
+	ut_assert(scene_menu(scn, "main", OBJ_MENU, NULL) > 0);
+	ut_asserteq(-ENOENT, scene_txt_set_rgb(scn, 9999, 0));
+	ut_asserteq(-ENOENT, scene_txt_set_rgb(scn, OBJ_MENU, 0));
+
+	expo_destroy(exp);
+
+	return 0;
+}
+BOOTSTD_TEST(expo_txt_rgb, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);

-- 
2.56.1


