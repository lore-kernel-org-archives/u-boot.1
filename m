Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2040D606A33A
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lxV2L8QM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haexs+Kw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F257240EC7;
	Sat, 19 Dec 2026 14:10:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id svHiS4aBJwI9; Sat, 19 Dec 2026 14:10:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 99F5840D5B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689453;
	b=rAxtZMC6S7u0EH52X0jOQsFC+PWRI4UJptvuATiXxqF9+czKp7IIw4i6AIsoHaTHoK5w
	 WHpONNIEgy4lD0wCS51bs1rgZuhpmdVD+wWkCXMYR8zO5s9Dq3sK6/qNkE6nJVhHcLyLn
	 6rDUAOBlzGgv7JaBEA9xfaj85djYCnpFNXaw6kUmCJT9f8EtXYpUVRxZcygi2yhAXZcXO
	 kyCxD2ITKam1HBFh00WFnDuHmQMYQCWMzc2jTsFFfW0FjstoC+/vwTOGhwmmUv3j7wcAC
	 phKvLz+/Ntox3sKZSxhLR2Y3RgpT9RoEq/0rqkNlUG+sd1TP8W4l5XyLLcFErVzBXgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689453;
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
	b=bfWEjbapKcfNjiebRMzW88kwJ3UrPAGtaclFZUQK1WX48ZmGFGLiAJ08ZTz985M7YWAz
	 1l0TNxP6JM5V/venl2USR7XP6KumAjphiEBtYvB6sCLIN5YHELRYOL7VTGpoJkzdP+fu8
	 wLH4t74W2T0JlxSy4sbdpoYpkjbEMkGHHioPF+8yVZb0Gyazw8D+9EzlTadhffZYUwX5I
	 hQbmJn3jxLIREJ8RyEtGfLBv4m5mTmjIfJU3eVGkhHvGEYMQ8t3o8Wl6Chx5RDAJ63vtG
	 grdoQZxcn6ATGgKD8q76gEXgJrLSPyJ1A9h9I9Yb/VAJ724wJZ1Q/NnvibNcsMqX4eg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689453;
	bh=D+qgfOFiqKqpptqwYw/sp/34RWovWw0JaNsVlRqi9pA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=lxV2L8QMSJt864+VpA9dfywDPH7s1pS/NwcvhmYoIpTQyGODqoJbP/ga1o6baPwnj
	 vvqHf3eh3UQ7CmoMvfdD/TxhRn2ucdbqvBJctMVau5a8ijSwtcQb0hsF79w/pCqoFU
	 euWwEt2WP2886ydr5XCFAZOhQE6/ufV7B2ZabJspTDP9uArSWDCIIUudDlhKUTDok8
	 /6ZyrMuuz8aeh3HoezxR9v5ou5/Olc1+qe16Toldk3blMiVZVO+diSQcNRWyKySgPk
	 tOY60oQQ5xGzqvqZMiApAsO7pu/jSKDENHdXSTpgx1IgLsFSK3/AJRizrlDvz45M4A
	 mvZJpknS8IcVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 99F5840D5B;
	Sat, 19 Dec 2026 14:10:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6BE683499
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5D33E60690
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S7pcn1vcYAn3 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8FC826067A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=haexs+Kw
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8FC826067A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A85BE618B2;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C7BA21F000DE;
 Sat, 19 Dec 2026 09:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674370;
 bh=D+qgfOFiqKqpptqwYw/sp/34RWovWw0JaNsVlRqi9pA=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=haexs+KwXd69rSFJGh9okQDAlhr6Eb4pRv3cdLRTxGKYvgJlyOEzdQ40O3eKwerY8
 SI10xzhyYV1jq2G5HnfjHMxYd/dZVdFoZhVqUq+OqraaPfsjVJXMCxI4ai7bIhFPhx
 IOZuSuuiWaDWevLRTbZHGffdvTtEzQR52yZm+9VhcC3A5wUMCqWv3JebIIA6sqdy3K
 66rNr7aUfUrnFRpT8m/fiOh7jYVUXjmZwkS3jGugA16XZGJ2risgVR2n4TgAp92+tj
 N/aEgZyhomrOhZAbKHiBGqMXZ2Jw8BheFV5pav/G1x2OS/697jjy8cmfAJ+n6WYXTU
 eM+aM7IfVdLhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 58120557D7;
 Sat, 19 Dec 2026 09:59:29 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:27 +0100
Subject: [PATCH v3 09/19] test: expo: Test a text object with an RGB colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-9-c48543035f45@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=2917;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=5OfAYfU90bcTAGZQccdeDT90mvJS8kWbel/2tjceSEw=;
 b=xdWOmQmTl6wi1FBx/NjrXa55uGWhtH3tiyNZ3N7U5SGdozW5TdCibUmSjq60SX7ccJvFe/e+x
 WtPaEzabnJhC1+zBDxcn4EMCdXEsQTOgGdTrsnmvfcIDkpgAQPv79IA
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


