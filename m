Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00D59606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0eGSoBWM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+ma0xlz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CFE858228E;
	Sat, 19 Dec 2026 14:10:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TeBzQIKXUol8; Sat, 19 Dec 2026 14:10:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CD299822CE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797689457;
	b=BFKVszf9yqm0j5pz1aUagarm4zxZgGVTGqsa6pX1XDYsRCj02Ay0cKS2/dHDbrGaZlfS
	 1oAHc8VxaqnJwhfnXdCZf3vZ98PvJMOK8iCwroXlwcVH8QNX3jzVnFaQSXPR230GJPQYY
	 jq2IlpemV+jtTqENXhVg0MKu/jQjO729yYY49cn4KGgyVUW3DT3mlu6Ax0bUWlq5DtSJ8
	 njoVRygCnyBz3GPiZhcj18UHAeilqyGqGi/htCVSi+p5EesIKK7NzwNDgnbdI1g3wNv1O
	 vjLeY7ufNcPYpRb3mvS59npYXxdn2uAp5xn+QCdi5LhlyIBE/sN2eB2A2HKuVUuIoKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797689457;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=//6SsodTPEsWw+yhmkhlZy6AZRJnIQeldzk39D2yGDQ=;
	b=rAqaKAcdv58sh3lLZIW7Qzpu3P08BCwYpjLVmqqVLmQIIgnAXk66SywYWgCF0j20By/5
	 g/pNL8JxT7pikENiypOfIownvph/iXi6XN7z5RYyFsslM81C8ilyv5NZgRWLefVr8/9UP
	 AqM8vz42+q2Z2Vdj0p/jhet9xvSCNJjez8vHlYYKBjW2r5Zph9atYl0N6jSOuMZLM/rIG
	 rNI+RH6YqzwFnHkdo6bvpp1HAhKMyTIlLMC7CGKnZR/7IZUnjXJO5RxRCNJzv3JNXNptx
	 w4qwEKDQRl/38WM7p5AKpI4WaLfJkKbdKyc8Gnvy3UVWI9btNwCgFS3FZkhqEr1qw+w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797689457;
	bh=//6SsodTPEsWw+yhmkhlZy6AZRJnIQeldzk39D2yGDQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=0eGSoBWMLEaTuxYVwfpZCOdaBmEGseSYnUqE0jMpthNlbmDyf6d97zBmQDlu6iT4j
	 DqthPSnTzcMJcgcyPs4As3lAtkbzlqCPI9gPFL+zOotA4ZeDbQdJVTvL2SFoUx5HN2
	 NCGBYygo9WT71gj8zY+3gWmtHwlkoRZyJRXht3+nmY7vzMS7L75307yN118hys4uPF
	 P+h0tJKRzvnOmpft5i6smeTtXxKjN1CuEi+EjNj0PsmIwq2ATulw1V2v+z58tNiLXH
	 vDziOiq5qcsiFNiwJny+DQRWn0wYOSt5qq7XGvk9AsVamB0YYhgYW0i2/rI+BqFqkp
	 LIDvaUgwF3oDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD299822CE;
	Sat, 19 Dec 2026 14:10:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 926F4F3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 778796068F
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eD0v1pEIXT3g for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 09:59:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A26046068A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=l+ma0xlz
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A26046068A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 09:59:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9C7AD618A2;
 Sat, 19 Dec 2026 09:59:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 541C11F000DB;
 Sat, 19 Dec 2026 09:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797674370;
 bh=//6SsodTPEsWw+yhmkhlZy6AZRJnIQeldzk39D2yGDQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=l+ma0xlzqFmpbO/mp2f18irFAoE+jYknacX7FrNr+WwSd/Hb6GsoJjJ0vtehfIuGJ
 QwnFn91YO4B6dUNJ9os136eiMEAJ51IZKJcmTmqItvUapniv12VgSr1fQwiOzR1Vko
 vH3lZblfudkWSVxJa02r/jIXGrF7jN+MTqjt7DuEcn5Mue8yyfWbyUaAoHDIibZv6/
 tmNkeSTKsphfF9NgeVCP/GLEeNXUOJUaFmNLbl3MU9j2X98oOAdfZXO9WILHqy597A
 BPj5xPIKIPXIvzprF4BPUaySdz9FUIr7n8BNBcX6wMclNpZ/TjEwOwGx//iCG++0qp
 XK5+urPnkRMoQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D88A7557D1;
 Sat, 19 Dec 2026 09:59:28 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:59:25 +0100
Subject: [PATCH v3 07/19] test: expo: Test a text object with its own
 colour
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-b4-expo-colours-v3-7-c48543035f45@protonmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797674365; l=2877;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=tjyK/DB1z2uIN1lCm7A0VsnU+hjyheMN4nc05I/Oe5c=;
 b=lUh/9wwvVyDiAYsvxR8nsF+ksBNv1CP+b1emXwZJExTuSOttMBFWtuSnEwI7JIsGpPmvSbxY6
 OZ7p6xH+EUQAsR20muOuj5qZh2S8zdhY/Sxj4ZiGRErDDSYw4WFScUu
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

Add expo_txt_colour() to check that scene_txt_set_colour() records the
colour on a text object and that it changes what is rendered.

The TrueType console used by sandbox only supports black and white so check
that the text renders differently to the default.

Returns -ENOENT for a non-box object or an unknown ID.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
 test/boot/expo.c | 58 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/test/boot/expo.c b/test/boot/expo.c
index db79081a84e..7b7fff9958e 100644
--- a/test/boot/expo.c
+++ b/test/boot/expo.c
@@ -1026,3 +1026,61 @@ static int expo_menu_wrap(struct unit_test_state *uts)
 	return 0;
 }
 BOOTSTD_TEST(expo_menu_wrap, UTF_DM | UTF_SCAN_FDT);
+
+/* Test giving a text object its own colour */
+static int expo_txt_colour(struct unit_test_state *uts)
+{
+	struct video_priv *vid_priv;
+	struct scene_obj_txt *txt;
+	struct scene *scn;
+	struct udevice *dev;
+	struct expo *exp;
+	u32 old_fg;
+	int default_size, size;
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
+	/* render with the default colour */
+	ut_asserteq(SCENECOL_NONE, txt->gen.colour_type);
+	ut_assertok(expo_render(exp));
+	default_size = video_compress_fb(uts, dev, false);
+	ut_asserteq(652, default_size);
+
+	/*
+	 * The TrueType console used by sandbox only does black and white
+	 * so check that the text no longer renders as it did before.
+	 */
+	ut_assertok(scene_txt_set_colour(scn, OBJ_TEXT, VID_LIGHT_BLUE));
+	ut_asserteq(SCENECOL_INDEX, txt->gen.colour_type);
+	ut_asserteq(VID_LIGHT_BLUE, txt->gen.colour);
+	ut_assertok(expo_render(exp));
+	size = video_compress_fb(uts, dev, false);
+	ut_assert(size != default_size);
+
+	/* black is the default foreground, so the text is as it was */
+	ut_assertok(scene_txt_set_colour(scn, OBJ_TEXT, VID_BLACK));
+	ut_assertok(expo_render(exp));
+	ut_asserteq(default_size, video_compress_fb(uts, dev, false));
+
+	/* the video device's own colour is left as it was */
+	ut_asserteq(old_fg, vid_priv->colour_fg);
+
+	/* only text objects have a colour */
+	ut_asserteq(-ENOENT, scene_txt_set_colour(scn, 9999, VID_RED));
+	ut_asserteq(-ENOENT, scene_txt_set_colour(scn, OBJ_MENU, VID_RED));
+
+	expo_destroy(exp);
+	return 0;
+}
+BOOTSTD_TEST(expo_txt_colour, UTF_DM | UTF_SCAN_FDT | UTF_CONSOLE);

-- 
2.56.1


